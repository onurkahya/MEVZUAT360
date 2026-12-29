-- 29.12.2026 / YON04.sql yerine ilk kurulumda kullanılır. Tek seferlik.
begin;
set local lock_timeout='3s';
create or replace function public.is_mevzuat_admin() returns boolean language sql stable security definer set search_path='' as $$
 select exists(select from public.admin_users a join auth.sessions s on s.user_id=a.user_id join auth.users u on u.id=a.user_id where a.enabled and u.email_confirmed_at is not null and u.deleted_at is null and (u.banned_until is null or u.banned_until<=now()) and a.user_id=auth.uid() and s.id::text=auth.jwt()->>'session_id' and s.created_at>now()-interval '30 minutes' and (s.not_after is null or s.not_after>now()));
$$;
revoke all on function public.is_mevzuat_admin() from public,anon;
grant execute on function public.is_mevzuat_admin() to authenticated;
revoke insert,update,delete on public.legislation,public.legislation_versions,
 public.legislation_articles,public.legislation_update_history from authenticated;

create function public.yon_save(p_id uuid,p_stamp timestamptz,p_fields jsonb)
returns uuid language plpgsql security definer set search_path='' as $$
declare
 l public.legislation%rowtype;
 url text:=p_fields->>'source_url';
 pdf text:=nullif(p_fields->>'official_pdf_url','');
 n text:=p_fields->>'legislation_number';
 active boolean:=coalesce((p_fields->>'is_active')::boolean,false);
 cat text:=p_fields->>'category';
begin
 if public.is_mevzuat_admin() is not true then raise insufficient_privilege; end if;
 if url is null or url !~ '^https://(www[.])?mevzuat[.]gov[.]tr/MevzuatMetin/([A-Za-z0-9_-]+/)*[0-9]+[.][0-9]+[.][0-9]+[.]htm$'
 or n is null or n !~ '^[0-9]+$' or split_part(url,'.',-2)<>n
 or (pdf is not null and pdf !~ '^https://(www[.])?mevzuat[.]gov[.]tr/(File/GeneratePdf[?][A-Za-z0-9=&_-]+|MevzuatMetin/[a-zA-Z0-9/._-]+[.]pdf)$')
 or cat is null or cat not in ('Tüketicinin Korunması','İç Ticaret','Kooperatif','Esnaf')
 then raise exception 'Invalid source or fields'; end if;
 if p_id is null then
  if active then raise exception 'No publication'; end if;
  insert into public.legislation(title,legislation_number,legislation_type,category,source_url,official_pdf_url,source_identifier,created_by)
  values(trim(p_fields->>'title'),n,trim(p_fields->>'legislation_type'),cat,url,pdf,
   'mevzuat:'||replace(substring(url from '([0-9]+[.][0-9]+[.][0-9]+)[.]htm$'),'.',':'),auth.uid()) returning * into l;
 else
  select * into strict l from public.legislation where id=p_id for update;
  if l.updated_at is distinct from p_stamp then raise exception 'Stale record'; end if;
  if l.current_version_id is not null and (l.source_url<>url or l.legislation_number is distinct from n) then
   raise exception 'Published identity requires source review'; end if;
  if active and not exists(select from public.legislation_versions where id=l.current_version_id and publication_status='published') then raise exception 'No publication'; end if;
  update public.legislation set title=trim(p_fields->>'title'),legislation_number=n,legislation_type=trim(p_fields->>'legislation_type'),
   category=cat,source_url=url,official_pdf_url=pdf,is_active=active,updated_at=clock_timestamp(),
   source_identifier=case when source_url=url then source_identifier else 'mevzuat:'||replace(substring(url from '([0-9]+[.][0-9]+[.][0-9]+)[.]htm$'),'.',':') end
   where id=p_id;
 end if;
 insert into public.legislation_update_history(legislation_id,old_version_id,new_version_id,change_status,initiated_by,initiation_source,update_method,approval_status)
 values(l.id,l.current_version_id,l.current_version_id,'unchanged',auth.uid(),'admin',case when p_id is null then 'Yeni kayıt' when active<>l.is_active then case when active then 'Aktif' else 'Pasif' end else 'Bilgi düzenleme' end,'not_required');
 return l.id;
end $$;

-- Only the trusted source worker can stage a version.
create function public.yon_stage(p_id uuid,p_base uuid,p_actor uuid,p_url text,p_html text,p_text text,p_parts jsonb,p_rg text,p_sha text)
returns jsonb language plpgsql security definer set search_path='' as $$
declare l public.legislation%rowtype; old public.legislation_versions%rowtype;
 candidate uuid; seq integer; outcome text; method text:='Kaynak kontrolü';
begin
 if not exists(select from public.admin_users where user_id=p_actor and enabled) then raise insufficient_privilege; end if;
 select * into strict l from public.legislation where id=p_id for update;
 if l.current_version_id is distinct from p_base or l.source_url is distinct from p_url then raise exception 'Stale source'; end if;
 select * into old from public.legislation_versions where id=p_base;
 if p_html is null or p_html ~* '<[[:space:]]*(script|iframe|style|object|svg|embed|form|img|link)([[:space:]>]|/)' or p_html ~* '<[^>]*[[:space:]](on[a-z]+|href|src|style)[[:space:]]*=' or not exists(select from jsonb_array_elements(p_parts) x where x->>'kind'='article') or not exists(select from jsonb_array_elements(p_parts) x where x->>'number'='Değişiklik tablosu') or p_text is null or p_sha is distinct from encode(sha256(convert_to(p_html,'UTF8')),'hex')
 or coalesce(jsonb_array_length(p_parts),0)<3 or length(p_text)<500
 or length(p_text)<coalesce(length(old.source_text),0)*0.90
 or p_rg is null or p_rg !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2} / [0-9]{4,6}$'
 then raise exception 'Incomplete'; end if;
 if exists(select from jsonb_array_elements(p_parts) x where coalesce(length(x->>'html'),0)=0 or strpos(x->>'html','id="'||(x->>'anchor')||'"')=0) or not (select right(p_html,length(s))=s from (select string_agg(x->>'html','' order by ord) s from jsonb_array_elements(p_parts) with ordinality as a(x,ord)) agg) then raise exception 'Article mismatch'; end if;
 if old.id is not null and old.sha256_hex<>encode(sha256(convert_to(old.full_html,'UTF8')),'hex') then raise exception 'Damaged base'; end if;
 if old.sha256_hex=p_sha or regexp_replace(old.source_text,'[[:space:] ]+',' ','g')=regexp_replace(p_text,'[[:space:] ]+',' ','g') then
  outcome:='unchanged';
 else
  select max(version_number)+1 into seq from public.legislation_versions where legislation_id=p_id;
  select id into candidate from public.legislation_versions where legislation_id=p_id and publication_status='verified'
   and sha256_hex=p_sha and imported_from_url=p_url and (verification_details->>'base')::uuid is not distinct from p_base;
  if candidate is null then
   insert into public.legislation_versions(legislation_id,version_number,full_html,source_text,verification_details,sha256_hex,imported_from_url,publication_status,verified_at)
    values(p_id,coalesce(seq,1),p_html,p_text,jsonb_build_object('base',p_base,'gazette',p_rg,'count',jsonb_array_length(p_parts)),p_sha,p_url,'verified',now()) returning id into candidate;
   insert into public.legislation_articles(legislation_id,version_id,article_number,article_order,article_kind,article_html,article_anchor)
    select p_id,candidate,x->>'number',ord,x->>'kind',x->>'html',x->>'anchor' from jsonb_array_elements(p_parts) with ordinality as a(x,ord);
  end if;
  outcome:=case when p_base is null then 'first_import' else 'changed' end;
 end if;
 update public.legislation set last_successful_check_at=clock_timestamp(),updated_at=clock_timestamp() where id=p_id;
 insert into public.legislation_update_history(legislation_id,old_version_id,new_version_id,checked_at,change_status,initiated_by,initiation_source,update_method,approval_status)
 values(p_id,p_base,candidate,clock_timestamp(),outcome,p_actor,'admin',method,case when candidate is null then 'not_required' else 'pending' end);
 return jsonb_build_object('id',candidate,'unchanged',candidate is null,'gazette',p_rg);
end $$;

create function public.yon_publish(p_id uuid,p_candidate uuid,p_base uuid,p_hash text)
returns uuid language plpgsql security definer set search_path='' as $$
declare l public.legislation%rowtype; v public.legislation_versions%rowtype; h public.legislation_update_history%rowtype;
begin
 if public.is_mevzuat_admin() is not true then raise insufficient_privilege; end if;
 select * into strict l from public.legislation where id=p_id for update;
 select * into strict v from public.legislation_versions where id=p_candidate and legislation_id=p_id and publication_status='verified' for update;
 select * into strict h from public.legislation_update_history where legislation_id=p_id and update_method='Kaynak kontrolü' order by checked_at desc,id desc limit 1;
 if h.new_version_id is distinct from v.id or h.approval_status<>'pending' or h.checked_at<now()-interval '30 minutes'
 or p_base is distinct from l.current_version_id or (v.verification_details->>'base')::uuid is distinct from p_base
 or v.imported_from_url<>l.source_url or p_hash is distinct from v.sha256_hex
 or v.sha256_hex<>encode(sha256(convert_to(v.full_html,'UTF8')),'hex')
 or (v.verification_details->>'count')::int is distinct from
 (select count(*) from public.legislation_articles where version_id=v.id and length(article_html)>0 and strpos(v.full_html,'id="'||article_anchor||'"')>0)
 then raise exception 'Stale or incomplete candidate'; end if;
 update public.legislation_versions set publication_status='archived' where id=p_base and publication_status='published';
 if p_base is not null and not found then raise exception 'Missing base'; end if;
 update public.legislation_versions set publication_status='published',published_at=now() where id=v.id;
 update public.legislation set current_version_id=v.id,last_text_change_at=now(),updated_at=clock_timestamp() where id=p_id;
 update public.legislation_update_history set approval_status='approved',approved_by=auth.uid(),approved_at=now() where id=h.id;
 return v.id;
end $$;
revoke all on function public.yon_stage(uuid,uuid,uuid,text,text,text,jsonb,text,text) from public,anon,authenticated;
grant execute on function public.yon_stage(uuid,uuid,uuid,text,text,text,jsonb,text,text) to service_role;
revoke all on function public.yon_save(uuid,timestamptz,jsonb),public.yon_publish(uuid,uuid,uuid,text) from public,anon;
grant execute on function public.yon_save(uuid,timestamptz,jsonb),public.yon_publish(uuid,uuid,uuid,text) to authenticated;
select (select count(*) from pg_policies where schemaname='public') policies,(select count(*) from information_schema.table_privileges where table_schema='public' and grantee in ('anon','authenticated') and privilege_type in ('INSERT','UPDATE','DELETE') and table_name in ('legislation','legislation_versions','legislation_articles','legislation_update_history')) direct_writes,has_function_privilege('anon','public.yon_save(uuid,timestamptz,jsonb)','execute') anon_save,has_function_privilege('authenticated','public.yon_stage(uuid,uuid,uuid,text,text,text,jsonb,text,text)','execute') user_stage,public.is_mevzuat_admin() no_session_admin;
commit;
