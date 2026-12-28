create or replace function pg_temp.ver004_pilot() returns jsonb language plpgsql as $$
declare l uuid; v uuid; r jsonb; n integer; s text; a uuid:=gen_random_uuid();
begin
 select id,current_version_id into strict l,v from public.legislation where source_identifier='mevzuat:7:5:19819';
 select jsonb_build_object('title',title,'number',legislation_number,'active',is_active,'source',source_url,'pdf',official_pdf_url,'published',publication_date) into r from public.legislation where id=l;
 select r||jsonb_build_object('version',version_number,'status',publication_status,'html_sha256',sha256_hex,'hash_matches',sha256_hex=encode(extensions.digest(convert_to(full_html,'UTF8'),'sha256'),'hex'),'text_length',length(source_text),'html_length',length(full_html),'verification',verification_details) into r from public.legislation_versions where id=v;
 select r||jsonb_build_object('article_count',count(*) filter(where article_kind='article'),'ordered_articles',array_agg(article_number order by article_order) filter(where article_kind='article'),'extra_sections',count(*) filter(where article_kind<>'article')) into r from public.legislation_articles where version_id=v;
 select r||jsonb_build_object('history_count',count(*)) into r from public.legislation_update_history where legislation_id=l;
 set local role anon;
 select count(*) into n from public.legislation_versions where id=v and length(full_html)>0; r:=r||jsonb_build_object('anon_pilot_read',n=1);
 select count(*) into n from public.legislation_articles where version_id=v; r:=r||jsonb_build_object('anon_article_rows',n);
 reset role;
 begin
 insert into public.legislation(title,legislation_type,source_url,source_identifier) values('duplicate test','test','https://example.invalid','mevzuat:7:5:19819');
 r:=r||jsonb_build_object('duplicate_rejected',false); raise exception using errcode='ZX002',message='rollback';
 exception when unique_violation then r:=r||jsonb_build_object('duplicate_rejected',true); when sqlstate 'ZX002' then null; end;
 begin
 insert into public.legislation(id,title,legislation_type,source_url,source_identifier) values(a,'long test','test','https://example.invalid',a::text);
 s:=repeat('Türkçe & <> ıİşŞğĞüÜöÖçÇ ',20000);
 insert into public.legislation_versions(legislation_id,version_number,full_html,sha256_hex,imported_from_url) values(a,1,s,encode(extensions.digest(convert_to(s,'UTF8'),'sha256'),'hex'),'https://example.invalid');
 select count(*) into n from public.legislation_versions where legislation_id=a and full_html=s; r:=r||jsonb_build_object('long_text_exact',n=1,'long_text_characters',length(s));
 raise exception using errcode='ZX003',message='rollback'; exception when sqlstate 'ZX003' then null; end;
 return r||jsonb_build_object('fixtures_clean',not exists(select 1 from public.legislation where id=a));
end $$;
select key as test,value as result from jsonb_each(pg_temp.ver004_pilot()) order by key;