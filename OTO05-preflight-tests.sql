-- Staging-only checks. Not yet executed. Run after schema install with scheduler disabled.
begin;
do $$
declare actual timestamptz; pilot uuid; first_lease uuid:=gen_random_uuid(); second_lease uuid:=gen_random_uuid();
begin
 if (select enabled or deployment_ready or max_active<>1 from public.oto_settings where singleton) then raise exception 'Unsafe initial config'; end if;
 if has_function_privilege('anon','public.oto_dashboard()','execute')
 or has_function_privilege('anon','public.oto_config(int,int,int,boolean)','execute')
 or has_function_privilege('authenticated','public.oto_claim(uuid,text)','execute')
 or has_function_privilege('authenticated','public.oto_stage(uuid,text,uuid,uuid,text,text,text,jsonb,text,text)','execute')
 or has_function_privilege('authenticated','public.oto_manual_stage(uuid,uuid,uuid,uuid,text,text,text,jsonb,text,text)','execute')
 then raise exception 'Exposed worker RPC'; end if;
 if exists(select 1 from information_schema.table_privileges where table_schema='public' and table_name in ('oto_settings','oto_runs','oto_tasks','oto_locks','oto_notifications') and grantee in ('anon','authenticated')) then raise exception 'Direct table privilege'; end if;
 actual:=public.oto_next(1,3,15,'2026-12-30T00:00:00Z');
 if actual is distinct from '2027-01-01T00:15:00Z'::timestamptz then raise exception 'Wrong timezone or month'; end if;
 actual:=public.oto_next(1,3,15,'2027-01-01T00:15:00Z');
 if actual is distinct from '2027-02-01T00:15:00Z'::timestamptz then raise exception 'Duplicate month'; end if;
 select id into strict pilot from public.legislation where is_active and legislation_number='19819';
 if exists(select 1 from public.oto_locks where legislation_id=pilot) then raise exception 'Pilot currently has a lock; postpone test'; end if;
 if not public.oto_take_lock(pilot,first_lease) then raise exception 'Could not acquire pilot lock'; end if;
 if public.oto_take_lock(pilot,second_lease) then raise exception 'Duplicate lease acquired'; end if;
 perform public.oto_manual_end(pilot,second_lease);
 if not exists(select 1 from public.oto_locks where legislation_id=pilot and lease=first_lease) then raise exception 'Wrong lease deleted'; end if;
 perform public.oto_manual_end(pilot,first_lease);
 if exists(select 1 from public.oto_locks where legislation_id=pilot) then raise exception 'Correct lease not released'; end if;
 raise notice 'Static DB checks and sequential lock test passed';
end $$;
rollback;
