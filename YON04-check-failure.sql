begin;
create function public.yon_check_failure(p_id uuid,p_actor uuid,p_base uuid,p_step text) returns void language plpgsql security definer set search_path='' as $$
begin
 if not exists(select 1 from public.admin_users where enabled and user_id=p_actor) then raise insufficient_privilege; end if;
 if p_step not in ('Adres','İndirme','Belge','Simge','Karşılaştırma','Kayıt') or p_step is null then raise exception 'Invalid phase'; end if;
 insert into public.legislation_update_history(legislation_id,old_version_id,change_status,initiated_by,initiation_source,update_method,approval_status,error_details)
 values(p_id,p_base,'failed',p_actor,'admin','Kaynak kontrolü','rejected',p_step||' aşamasında doğrulama başarısız oldu.');
end $$;
revoke all on function public.yon_check_failure(uuid,uuid,uuid,text) from public, anon, authenticated;
grant execute on function public.yon_check_failure(uuid,uuid,uuid,text) to service_role;
commit;
