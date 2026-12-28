-- MEVZUAT360 VER-001 / Read-only installation checks
-- Run after schema setup in Supabase SQL Editor.
select t.table_name, c.relrowsecurity as rls_enabled
from information_schema.tables t
join pg_class c on c.relname=t.table_name
join pg_namespace n on n.oid=c.relnamespace and n.nspname=t.table_schema
where t.table_schema='public' and t.table_name in
('admin_users','legislation','legislation_versions','legislation_articles','legislation_update_history')
order by table_name;

select tablename,policyname,roles,cmd from pg_policies
where schemaname='public' and tablename in
('admin_users','legislation','legislation_versions','legislation_articles','legislation_update_history')
order by tablename,policyname;

select table_name,privilege_type,grantee from information_schema.role_table_grants
where table_schema='public' and table_name in
('admin_users','legislation','legislation_versions','legislation_articles','legislation_update_history')
 and grantee in ('anon','authenticated')
order by table_name,grantee,privilege_type;

select 'legislation' as dataset,count(*) as records from public.legislation
union all select 'legislation_versions',count(*) from public.legislation_versions
union all select 'legislation_articles',count(*) from public.legislation_articles
union all select 'legislation_update_history',count(*) from public.legislation_update_history;
