-- VER-001: test fixtures are rolled back within the function, including auth records.
create or replace function pg_temp.ver001_test() returns jsonb language plpgsql as $$
declare l uuid:=gen_random_uuid(); d uuid:=gen_random_uuid(); v uuid:=gen_random_uuid(); w uuid:=gen_random_uuid(); a uuid:=gen_random_uuid(); u uuid:=gen_random_uuid(); n integer; r jsonb:='{}';
begin
 begin
  insert into auth.users(id,aud,role,email) values(u,'authenticated','authenticated','ver001-'||u||'@example.invalid');
  insert into public.legislation(id,title,legislation_type,source_url,source_identifier,is_active) values(l,'VER001 TEST','test','https://example.invalid',l::text,true),(d,'VER001 DRAFT','test','https://example.invalid',d::text,true);
  insert into public.legislation_versions(id,legislation_id,version_number,full_html,sha256_hex,imported_from_url,publication_status,verified_at,published_at) values(v,l,1,'<p>test</p>',repeat('a',64),'https://example.invalid','published',now(),now()),(w,d,1,'<p>draft</p>',repeat('b',64),'https://example.invalid','draft',null,null);
  update public.legislation set current_version_id=case when id=l then v else w end where id in(l,d);
  insert into public.legislation_articles(legislation_id,version_id,article_number,article_order,article_html,article_anchor) values(l,v,'1',1,'<p>test</p>','test'),(d,w,'1',1,'<p>draft</p>','draft');
  perform set_config('request.jwt.claim.sub','',true); perform set_config('request.jwt.claims','{}',true);
  set local role anon;
  select count(*) into n from public.legislation where id in(l,d); r:=r||jsonb_build_object('anon_main_only_published',n=1);
  select count(*) into n from public.legislation_versions where id in(v,w); r:=r||jsonb_build_object('anon_version_only_published',n=1);
  select count(*) into n from public.legislation_articles where version_id in(v,w); r:=r||jsonb_build_object('anon_article_only_published',n=1);
  begin insert into public.legislation(title,legislation_type,source_url,source_identifier) values('TEST','test','https://example.invalid',gen_random_uuid()::text); r:=r||jsonb_build_object('anon_insert_denied',false); exception when insufficient_privilege then r:=r||jsonb_build_object('anon_insert_denied',true); end;
  begin update public.legislation set title='TEST changed' where id=l; r:=r||jsonb_build_object('anon_update_denied',false); exception when insufficient_privilege then r:=r||jsonb_build_object('anon_update_denied',true); end;
  begin delete from public.legislation where id=l; r:=r||jsonb_build_object('anon_delete_denied',false); exception when insufficient_privilege then r:=r||jsonb_build_object('anon_delete_denied',true); end;
  reset role;
  perform set_config('request.jwt.claim.sub',u::text,true); perform set_config('request.jwt.claims',jsonb_build_object('sub',u,'role','authenticated','user_metadata',jsonb_build_object('role','admin'))::text,true);
  set local role authenticated;
  r:=r||jsonb_build_object('non_admin_metadata_ignored',not public.is_mevzuat_admin());
  select count(*) into n from public.legislation where id in(l,d); r:=r||jsonb_build_object('non_admin_read_only_published',n=1);
  begin insert into public.legislation(title,legislation_type,source_url,source_identifier) values('TEST','test','https://example.invalid',gen_random_uuid()::text); r:=r||jsonb_build_object('non_admin_insert_denied',false); exception when insufficient_privilege then r:=r||jsonb_build_object('non_admin_insert_denied',true); end;
  update public.legislation set title='TEST changed' where id=l; get diagnostics n=row_count; r:=r||jsonb_build_object('non_admin_update_denied',n=0);
  delete from public.legislation where id=l; get diagnostics n=row_count; r:=r||jsonb_build_object('non_admin_delete_denied',n=0);
  begin insert into public.admin_users(user_id) values(u); r:=r||jsonb_build_object('self_promotion_denied',false); exception when insufficient_privilege then r:=r||jsonb_build_object('self_promotion_denied',true); end;
  reset role; insert into public.admin_users(user_id) values(u); set local role authenticated;
  r:=r||jsonb_build_object('appointed_admin_recognized',public.is_mevzuat_admin());
  select count(*) into n from public.legislation where id in(l,d); r:=r||jsonb_build_object('admin_reads_draft',n=2);
  insert into public.legislation(id,title,legislation_type,source_url,source_identifier) values(a,'TEST admin','test','https://example.invalid',a::text); r:=r||jsonb_build_object('admin_insert',true);
  update public.legislation set title='TEST admin changed' where id=a; get diagnostics n=row_count; r:=r||jsonb_build_object('admin_update',n=1);
  delete from public.legislation where id=a; get diagnostics n=row_count; r:=r||jsonb_build_object('admin_delete',n=1);
  reset role; raise exception using errcode='ZX001',message='ROLLBACK_TEST_FIXTURES';
 exception when sqlstate 'ZX001' then null;
 end;
 return r || jsonb_build_object('fixtures_rolled_back',not exists(select 1 from public.legislation where id in(l,d,a)) and not exists(select 1 from auth.users where id=u));
end $$;
select key as test, value as passed from jsonb_each(pg_temp.ver001_test()) order by key;