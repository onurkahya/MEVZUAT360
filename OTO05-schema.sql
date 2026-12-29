-- MEVZUAT360 OTO-001/002 development candidate. Do not apply before staging tests.
-- Safe defaults: scheduler OFF, pilot limit 1, no automatic publishing.
begin;
set local lock_timeout='3s';
create table public.oto_settings (
  singleton boolean primary key default true check(singleton),
  enabled boolean not null default false,
  deployment_ready boolean not null default false,
  day_of_month int not null default 1 check(day_of_month between 1 and 28),
  hour_of_day int not null default 3 check(hour_of_day between 0 and 23),
  minute_of_hour int not null default 15 check(minute_of_hour between 0 and 59),
  max_active int not null default 1 check(max_active between 1 and 1000),
  next_at timestamptz,
  last_attempt_at timestamptz,
  last_note text
);
insert into public.oto_settings(singleton) values(true);
create table public.oto_runs (
  id uuid primary key default gen_random_uuid(),
  due_at timestamptz not null unique,
  created_at timestamptz not null default clock_timestamp(),
  completed_at timestamptz,
  state text not null default 'queued' check(state in ('queued','running','completed','failed')),
  note text
);
create table public.oto_tasks (
  id uuid primary key default gen_random_uuid(),
  run_id uuid not null references public.oto_runs(id),
  legislation_id uuid not null references public.legislation(id),
  state text not null default 'queued' check(state in ('queued','dispatched','running','unchanged','changed','source_error','integrity_error','incomplete','skipped')),
  created_at timestamptz not null default clock_timestamp(),
  started_at timestamptz,
  finished_at timestamptz,
  next_attempt_at timestamptz not null default clock_timestamp(),
  attempt int not null default 0 check(attempt between 0 and 2),
  nonce_hash text,
  candidate_id uuid references public.legislation_versions(id),
  error_code text,
  unique(run_id,legislation_id)
);
create index oto_tasks_dispatch_idx on public.oto_tasks(state,next_attempt_at,created_at);
create table public.oto_locks (
  legislation_id uuid primary key references public.legislation(id),
  lease uuid not null,
  expires_at timestamptz not null
);
create table public.oto_notifications (
  candidate_id uuid primary key references public.legislation_versions(id),
  legislation_id uuid not null references public.legislation(id),
  created_at timestamptz not null default clock_timestamp(),
  gazette text not null,
  old_version_id uuid references public.legislation_versions(id)
);
alter table public.oto_settings enable row level security;
alter table public.oto_runs enable row level security;
alter table public.oto_tasks enable row level security;
alter table public.oto_locks enable row level security;
alter table public.oto_notifications enable row level security;
revoke all on public.oto_settings,public.oto_runs,public.oto_tasks,public.oto_locks,public.oto_notifications from public,anon,authenticated;
-- No direct table privileges for API clients. Only RPCs below.

create function public.oto_next(p_day int,p_hour int,p_min int,p_from timestamptz)
returns timestamptz language sql stable set search_path='' as $$
  with m as (select date_trunc('month',p_from at time zone 'Europe/Istanbul') as m),
  t as (select m + make_interval(days=>p_day-1,hours=>p_hour,mins=>p_min) as t from m)
  select case when t at time zone 'Europe/Istanbul'>p_from then t at time zone 'Europe/Istanbul'
              else (t+interval '1 month') at time zone 'Europe/Istanbul' end from t
$$;
create function public.oto_config(p_day int,p_hour int,p_min int,p_enabled boolean)
returns void language plpgsql security definer set search_path='' as $$
begin
  if public.is_mevzuat_admin() is not true then raise insufficient_privilege; end if;
  if p_enabled and not (select deployment_ready from public.oto_settings where singleton) then
    raise exception 'Deployment not ready';
  end if;
  update public.oto_settings set day_of_month=p_day,hour_of_day=p_hour,minute_of_hour=p_min,
    enabled=p_enabled,next_at=public.oto_next(p_day,p_hour,p_min,clock_timestamp()) where singleton;
end $$;
create function public.oto_take_lock(p_id uuid,p_lease uuid)
returns boolean language plpgsql security definer set search_path='' as $$
begin
  insert into public.oto_locks(legislation_id,lease,expires_at)
  values(p_id,p_lease,clock_timestamp()+interval '4 minutes')
  on conflict (legislation_id) do update set lease=excluded.lease,expires_at=excluded.expires_at
    where public.oto_locks.expires_at<=clock_timestamp();
  return found;
end $$;
create function public.oto_manual_start(p_id uuid,p_actor uuid)
returns uuid language plpgsql security definer set search_path='' as $$
declare l uuid:=gen_random_uuid();
begin
  if not exists(select 1 from public.admin_users where user_id=p_actor and enabled) then raise insufficient_privilege; end if;
  if not public.oto_take_lock(p_id,l) then return null; end if;
  return l;
end $$;
create function public.oto_manual_end(p_id uuid,p_lease uuid)
returns void language sql security definer set search_path='' as $$
 delete from public.oto_locks where legislation_id=p_id and lease=p_lease
$$;
create function public.oto_manual_stage(p_id uuid,p_lease uuid,p_base uuid,p_actor uuid,p_url text,p_html text,p_text text,p_parts jsonb,p_rg text,p_sha text)
returns jsonb language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  perform 1 from public.oto_locks where legislation_id=p_id and lease=p_lease and expires_at>clock_timestamp() for update;
  if not found then raise exception 'Stale lease'; end if;
  result:=public.yon_stage(p_id,p_base,p_actor,p_url,p_html,p_text,p_parts,p_rg,p_sha);
  perform public.oto_manual_end(p_id,p_lease);
  return result;
end $$;

-- One-time dispatch token. Only hash is stored in application tables.
-- HTTP request body contains a short-lived token, not a service-role or admin key.
create function public.oto_claim(p_task uuid,p_nonce text)
returns jsonb language plpgsql security definer set search_path='' as $$
declare t public.oto_tasks%rowtype; l public.legislation%rowtype;
begin
  select * into t from public.oto_tasks where id=p_task for update;
  if not found or t.state<>'dispatched' or t.nonce_hash is distinct from encode(sha256(convert_to(p_nonce,'UTF8')),'hex') then raise insufficient_privilege; end if;
  perform 1 from public.oto_locks where legislation_id=t.legislation_id and lease=t.id and expires_at>clock_timestamp() for update;
  if not found then raise insufficient_privilege; end if;
  select * into strict l from public.legislation where id=t.legislation_id;
  if not l.is_active or l.current_version_id is null then
    update public.oto_tasks set state='skipped',finished_at=clock_timestamp(),nonce_hash=null where id=p_task;
    perform public.oto_manual_end(l.id,t.id);
    return null;
  end if;
  update public.oto_tasks set state='running',started_at=clock_timestamp() where id=p_task;
  return jsonb_build_object('id',l.id,'title',l.title,'legislation_number',l.legislation_number,'current_version_id',l.current_version_id,'source_url',l.source_url);
end $$;
create function public.oto_guard(p_task uuid,p_nonce text)
returns public.oto_tasks language plpgsql security definer set search_path='' as $$
declare t public.oto_tasks%rowtype;
begin
  select * into t from public.oto_tasks where id=p_task for update;
  if not found or t.state<>'running' or t.nonce_hash is distinct from encode(sha256(convert_to(p_nonce,'UTF8')),'hex') then raise insufficient_privilege; end if;
  perform 1 from public.oto_locks where legislation_id=t.legislation_id and lease=t.id and expires_at>clock_timestamp() for update;
  if not found then raise insufficient_privilege; end if;
  return t;
end $$;
create function public.oto_fail(p_task uuid,p_nonce text,p_kind text,p_code text,p_retry boolean)
returns void language plpgsql security definer set search_path='' as $$
declare t public.oto_tasks%rowtype;
begin
  t:=public.oto_guard(p_task,p_nonce);
  if p_kind not in ('source_error','integrity_error','incomplete') or p_code not in ('address','download','http','rate_limit','integrity','stage','symbol','comparison') then raise exception 'Invalid status'; end if;
  insert into public.legislation_update_history(legislation_id,old_version_id,change_status,initiation_source,update_method,approval_status,error_details)
  select id,current_version_id,'failed','scheduled','Otomatik kaynak kontrolü','rejected',p_kind||':'||p_code from public.legislation where id=t.legislation_id;
  update public.oto_tasks set state=case when p_retry and t.attempt<2 then 'queued' else p_kind end,
    next_attempt_at=clock_timestamp()+interval '10 minutes',nonce_hash=null,error_code=p_code,
    finished_at=case when p_retry and t.attempt<2 then null else clock_timestamp() end where id=t.id;
  perform public.oto_manual_end(t.legislation_id,t.id);
end $$;

-- Same source validation and candidate deduplication as YON04; never publishes.
create function public.oto_stage(p_task uuid,p_nonce text,p_id uuid,p_base uuid,p_url text,p_html text,p_text text,p_parts jsonb,p_rg text,p_sha text)
returns jsonb language plpgsql security definer set search_path='' as $$
declare l public.legislation%rowtype; old public.legislation_versions%rowtype;
 candidate uuid; seq integer; outcome text; t public.oto_tasks%rowtype; method text:='Otomatik kaynak kontrolü';
begin
 t:=public.oto_guard(p_task,p_nonce);
 if t.legislation_id is distinct from p_id then raise insufficient_privilege; end if;
 select * into strict l from public.legislation where id=p_id for update;
 if not l.is_active or p_base is null or l.current_version_id is distinct from p_base or l.source_url is distinct from p_url then raise exception 'Stale source'; end if;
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
 values(p_id,p_base,candidate,clock_timestamp(),outcome,null,'scheduled',method,case when candidate is null then 'not_required' else 'pending' end);
 if candidate is not null then
  insert into public.oto_notifications(candidate_id,legislation_id,gazette,old_version_id) values(candidate,p_id,p_rg,p_base) on conflict(candidate_id) do nothing;
 end if;
 update public.oto_tasks set state=case when candidate is null then 'unchanged' else 'changed' end,candidate_id=candidate,nonce_hash=null,finished_at=clock_timestamp(),error_code=null where id=t.id;
 perform public.oto_manual_end(p_id,t.id);
 return jsonb_build_object('id',candidate,'unchanged',candidate is null,'gazette',p_rg);
end $$;


-- Called by one database-owned cron job, once a minute. No external call when disabled.
create function public.oto_tick()
returns void language plpgsql security definer set search_path='' as $$
declare s public.oto_settings%rowtype; r uuid; t public.oto_tasks%rowtype; count_active int; nonce text;
begin
  if not pg_try_advisory_xact_lock(570036005) then return; end if;
  select * into strict s from public.oto_settings where singleton for update;
  -- Mark abandoned executions as incomplete and release only the matching expired lease.
  for t in select q.* from public.oto_tasks q where q.state in ('dispatched','running')
      and not exists(select 1 from public.oto_locks k where k.legislation_id=q.legislation_id and k.lease=q.id and k.expires_at>clock_timestamp()) for update
  loop
    insert into public.legislation_update_history(legislation_id,old_version_id,change_status,initiation_source,update_method,approval_status,error_details)
    select id,current_version_id,'failed','scheduled','Otomatik kaynak kontrolü','rejected','İşlem zaman aşımı' from public.legislation where id=t.legislation_id;
    update public.oto_tasks set state='incomplete',nonce_hash=null,error_code='timeout',finished_at=clock_timestamp() where id=t.id;
    perform public.oto_manual_end(t.legislation_id,t.id);
  end loop;
  update public.oto_runs a set state='completed',completed_at=clock_timestamp()
    where a.state in ('queued','running') and not exists(select 1 from public.oto_tasks q where q.run_id=a.id and q.state in ('queued','dispatched','running'));
  if not s.enabled or not s.deployment_ready then return; end if;
  if s.next_at is null then
    update public.oto_settings set next_at=public.oto_next(s.day_of_month,s.hour_of_day,s.minute_of_hour,clock_timestamp()) where singleton;
    return;
  end if;
  if s.next_at<=clock_timestamp() and not exists(select 1 from public.oto_runs where state in ('queued','running')) then
    select count(*) into count_active from public.legislation where is_active and current_version_id is not null;
    insert into public.oto_runs(due_at,state,note)
      values(s.next_at,case when count_active>s.max_active then 'failed' else 'queued' end,
      case when count_active>s.max_active then 'Pilot kapasite sınırı aşıldı; hiçbir kaynak çağrılmadı.' else null end)
      on conflict(due_at) do nothing returning id into r;
    update public.oto_settings set last_attempt_at=clock_timestamp(),
      next_at=public.oto_next(s.day_of_month,s.hour_of_day,s.minute_of_hour,clock_timestamp()),
      last_note=case when count_active>s.max_active then 'Kapasite sınırı aşıldı' else null end where singleton;
    if r is not null then
      if count_active<=s.max_active then
        insert into public.oto_tasks(run_id,legislation_id)
          select r,id from public.legislation where is_active and current_version_id is not null order by id;
      else update public.oto_runs set completed_at=clock_timestamp() where id=r; end if;
    end if;
  end if;
  -- Only one outstanding source request; this is intentionally slow and bounded.
  if exists(select 1 from public.oto_tasks where state in ('dispatched','running')) then return; end if;
  update public.oto_tasks q set state='skipped',finished_at=clock_timestamp() where q.state='queued'
    and not exists(select 1 from public.legislation l where l.id=q.legislation_id and l.is_active and l.current_version_id is not null);
  select q.* into t from public.oto_tasks q
   where q.state='queued' and q.next_attempt_at<=clock_timestamp() and q.attempt<2
    and not exists(select 1 from public.oto_locks k where k.legislation_id=q.legislation_id and k.expires_at>clock_timestamp())
   order by q.created_at,q.id limit 1 for update skip locked;
  if not found or not public.oto_take_lock(t.legislation_id,t.id) then return; end if;
  nonce:=replace(gen_random_uuid()::text,'-','')||replace(gen_random_uuid()::text,'-','');
  update public.oto_tasks set state='dispatched',nonce_hash=encode(sha256(convert_to(nonce,'UTF8')),'hex'),attempt=attempt+1,started_at=null where id=t.id;
  update public.oto_runs set state='running' where id=t.run_id;
  perform net.http_post(
    url:='https://vshpqrhwpfyslgxammca.supabase.co/functions/v1/oto-check',
    headers:='{"Content-Type":"application/json"}'::jsonb,
    body:=jsonb_build_object('task',t.id,'nonce',nonce),
    timeout_milliseconds:=90000
  );
end $$;

create function public.oto_dashboard()
returns jsonb language plpgsql stable security definer set search_path='' as $$
declare result jsonb;
begin
  if public.is_mevzuat_admin() is not true then raise insufficient_privilege; end if;
  select jsonb_build_object(
    'enabled',s.enabled,'ready',s.deployment_ready,'day',s.day_of_month,'hour',s.hour_of_day,'minute',s.minute_of_hour,
    'next_at',s.next_at,'last_attempt_at',s.last_attempt_at,'last_note',s.last_note,
    'active',(select count(*) from public.legislation where is_active),
    'last_run',(select to_jsonb(a) from (select id,due_at,created_at,completed_at,state,note from public.oto_runs order by created_at desc limit 1) a),
    'tasks',coalesce((select jsonb_agg(to_jsonb(a)) from (
      select q.id,q.legislation_id,l.title,q.state,q.attempt,q.started_at,q.finished_at,q.error_code
      from public.oto_tasks q join public.legislation l on l.id=q.legislation_id
      order by q.created_at desc limit 100) a),'[]'::jsonb),
    'pending',coalesce((select jsonb_agg(to_jsonb(n)) from (
      select x.candidate_id,x.legislation_id,l.title,x.gazette,x.created_at,v.version_number candidate_version,old.version_number current_version
      from public.oto_notifications x join public.legislation l on l.id=x.legislation_id
      join public.legislation_versions v on v.id=x.candidate_id
      left join public.legislation_versions old on old.id=l.current_version_id
      where l.is_active and v.publication_status='verified' and l.current_version_id is not distinct from x.old_version_id
      and not exists(select 1 from public.legislation_update_history h where h.legislation_id=l.id and h.checked_at>x.created_at
        and h.update_method in ('Kaynak kontrolü','Otomatik kaynak kontrolü') and h.change_status in ('unchanged','changed')
        and h.new_version_id is distinct from x.candidate_id)
      order by x.created_at desc) n),'[]'::jsonb)
  ) into result from public.oto_settings s where singleton;
  return result;
end $$;

-- Explicitly revoke default PUBLIC execution before granting narrow access.
revoke all on function public.oto_next(int,int,int,timestamptz),public.oto_config(int,int,int,boolean),public.oto_take_lock(uuid,uuid),
 public.oto_manual_start(uuid,uuid),public.oto_manual_end(uuid,uuid),public.oto_manual_stage(uuid,uuid,uuid,uuid,text,text,text,jsonb,text,text),
 public.oto_claim(uuid,text),public.oto_guard(uuid,text),public.oto_fail(uuid,text,text,text,boolean),
 public.oto_stage(uuid,text,uuid,uuid,text,text,text,jsonb,text,text),public.oto_tick(),public.oto_dashboard()
 from public,anon,authenticated;
grant execute on function public.oto_config(int,int,int,boolean),public.oto_dashboard() to authenticated;
grant execute on function public.oto_manual_start(uuid,uuid),public.oto_manual_end(uuid,uuid),public.oto_manual_stage(uuid,uuid,uuid,uuid,text,text,text,jsonb,text,text),
 public.oto_claim(uuid,text),public.oto_fail(uuid,text,text,text,boolean),public.oto_stage(uuid,text,uuid,uuid,text,text,text,jsonb,text,text)
 to service_role;
commit;
