-- MEVZUAT360 / VER-001 | PostgreSQL / Supabase
-- Run in Supabase SQL Editor as project owner. No seed data; no public write grants.
begin;
create extension if not exists pgcrypto with schema extensions;

-- An admin is appointed by a trusted database operator, never by user_metadata or user-editable profiles.
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  enabled boolean not null default true,
  appointed_at timestamptz not null default now(),
  appointed_by uuid references auth.users(id),
  notes text
);

create or replace function public.is_mevzuat_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
 select exists(select 1 from public.admin_users a where a.user_id = (select auth.uid()) and a.enabled);
$$;
revoke all on function public.is_mevzuat_admin() from public,anon,authenticated;
grant execute on function public.is_mevzuat_admin() to authenticated;

create table if not exists public.legislation (
  id uuid primary key default gen_random_uuid(),
  title text not null check (btrim(title) <> ''),
  legislation_number text,
  legislation_type text not null check (btrim(legislation_type) <> ''),
  category text,
  source_url text not null check (source_url ~* '^https://'),
  official_pdf_url text check (official_pdf_url is null or official_pdf_url ~* '^https://'),
  publication_date date,
  entry_into_force text,
  is_active boolean not null default false,
  current_version_id uuid,
  registered_at timestamptz not null default now(),
  last_successful_check_at timestamptz,
  last_text_change_at timestamptz,
  source_identifier text not null unique,
  created_by uuid references auth.users(id),
  updated_at timestamptz not null default now()
);

create table if not exists public.legislation_versions (
  id uuid primary key default gen_random_uuid(),
  legislation_id uuid not null references public.legislation(id) on delete restrict,
  version_number integer not null check(version_number > 0),
  full_html text not null check(length(full_html)>0),
  source_text text,
  verification_details jsonb not null default '{}'::jsonb,
  sha256_hex text not null check(sha256_hex ~ '^[0-9a-f]{64}$'),
  imported_from_url text not null check(imported_from_url ~* '^https://'),
  imported_at timestamptz not null default now(),
  publication_status text not null default 'draft' check(publication_status in ('draft','verified','published','archived')),
  verified_at timestamptz,
  published_at timestamptz,
  unique(legislation_id,version_number),
  unique(legislation_id,id),
  constraint version_published_requires_verification check(publication_status <> 'published' or (verified_at is not null and published_at is not null))
);

alter table public.legislation
 add constraint legislation_current_version_fk
 foreign key (id,current_version_id) references public.legislation_versions(legislation_id,id)
 deferrable initially deferred;

create table if not exists public.legislation_articles (
  id uuid primary key default gen_random_uuid(),
  legislation_id uuid not null,
  version_id uuid not null,
  article_number text not null,
  article_title text,
  article_order integer not null check(article_order > 0),
  article_kind text not null default 'article' check(article_kind in ('article','temporary_article','annex','footnote','preamble','other')),
  article_html text not null,
  article_anchor text not null check(article_anchor ~ '^[a-zA-Z][a-zA-Z0-9_-]*$'),
  structure_data jsonb not null default '{}'::jsonb,
  unique(version_id,article_order),
  unique(version_id,article_anchor),
  foreign key (legislation_id,version_id) references public.legislation_versions(legislation_id,id) on delete cascade
);

create table if not exists public.legislation_update_history (
  id uuid primary key default gen_random_uuid(),
  legislation_id uuid not null references public.legislation(id) on delete restrict,
  old_version_id uuid,
  new_version_id uuid,
  checked_at timestamptz not null default now(),
  change_status text not null check(change_status in ('unchanged','changed','failed','incomplete','first_import')),
  initiated_by uuid references auth.users(id),
  initiation_source text not null check(initiation_source in ('admin','scheduled','system')),
  update_method text not null,
  approval_status text not null default 'pending' check(approval_status in ('pending','approved','rejected','not_required')),
  approved_by uuid references auth.users(id),
  approved_at timestamptz,
  error_details text,
  foreign key (legislation_id,old_version_id) references public.legislation_versions(legislation_id,id),
  foreign key (legislation_id,new_version_id) references public.legislation_versions(legislation_id,id)
);
create index if not exists legislation_filter_idx on public.legislation(is_active,legislation_type,category);
create index if not exists legislation_versions_list_idx on public.legislation_versions(legislation_id,publication_status,version_number desc);
create index if not exists legislation_articles_nav_idx on public.legislation_articles(version_id,article_order);
create index if not exists legislation_history_recent_idx on public.legislation_update_history(legislation_id,checked_at desc);

-- Publish predicate is identical across parent, version and article policies.
create or replace function public.is_public_legislation_version(p_legislation_id uuid,p_version_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$
 select exists(
   select 1 from public.legislation l
   join public.legislation_versions v on v.legislation_id=l.id and v.id=l.current_version_id
   where l.id=p_legislation_id and v.id=p_version_id and l.is_active and v.publication_status='published'
   and v.verified_at is not null and v.published_at is not null
 );
$$;
revoke all on function public.is_public_legislation_version(uuid,uuid) from public,anon,authenticated;
grant execute on function public.is_public_legislation_version(uuid,uuid) to anon,authenticated;

alter table public.admin_users enable row level security;
alter table public.legislation enable row level security;
alter table public.legislation_versions enable row level security;
alter table public.legislation_articles enable row level security;
alter table public.legislation_update_history enable row level security;

-- Defense in depth: explicitly remove API table grants before granting minimal reads.
revoke all on table public.admin_users,public.legislation,public.legislation_versions,public.legislation_articles,public.legislation_update_history from anon,authenticated;
grant select on public.legislation,public.legislation_versions,public.legislation_articles to anon,authenticated;
grant select,insert,update,delete on public.legislation,public.legislation_versions,public.legislation_articles,public.legislation_update_history to authenticated;
-- admin_users is intentionally not exposed via Data API; only trusted SQL operators appoint administrators.

create policy legislation_public_read on public.legislation for select to anon,authenticated
 using (is_active and current_version_id is not null
   and public.is_public_legislation_version(id,current_version_id));
create policy legislation_admin_read on public.legislation for select to authenticated using (public.is_mevzuat_admin());
create policy legislation_admin_insert on public.legislation for insert to authenticated with check (public.is_mevzuat_admin());
create policy legislation_admin_update on public.legislation for update to authenticated using(public.is_mevzuat_admin()) with check(public.is_mevzuat_admin());
create policy legislation_admin_delete on public.legislation for delete to authenticated using(public.is_mevzuat_admin());

create policy versions_public_read on public.legislation_versions for select to anon,authenticated
 using(public.is_public_legislation_version(legislation_id,id));
create policy versions_admin_read on public.legislation_versions for select to authenticated using(public.is_mevzuat_admin());
create policy versions_admin_insert on public.legislation_versions for insert to authenticated with check(public.is_mevzuat_admin());
create policy versions_admin_update on public.legislation_versions for update to authenticated using(public.is_mevzuat_admin()) with check(public.is_mevzuat_admin());
create policy versions_admin_delete on public.legislation_versions for delete to authenticated using(public.is_mevzuat_admin());

create policy articles_public_read on public.legislation_articles for select to anon,authenticated
 using(public.is_public_legislation_version(legislation_id,version_id));
create policy articles_admin_read on public.legislation_articles for select to authenticated using(public.is_mevzuat_admin());
create policy articles_admin_insert on public.legislation_articles for insert to authenticated with check(public.is_mevzuat_admin());
create policy articles_admin_update on public.legislation_articles for update to authenticated using(public.is_mevzuat_admin()) with check(public.is_mevzuat_admin());
create policy articles_admin_delete on public.legislation_articles for delete to authenticated using(public.is_mevzuat_admin());

create policy history_admin_read on public.legislation_update_history for select to authenticated using(public.is_mevzuat_admin());
create policy history_admin_insert on public.legislation_update_history for insert to authenticated with check(public.is_mevzuat_admin());
create policy history_admin_update on public.legislation_update_history for update to authenticated using(public.is_mevzuat_admin()) with check(public.is_mevzuat_admin());
create policy history_admin_delete on public.legislation_update_history for delete to authenticated using(public.is_mevzuat_admin());

-- Future admin role cannot be self-created via authenticated API. SQL Editor only:
-- insert into public.admin_users(user_id,enabled) values ('<UUID-from-Auth-Users>',true)
-- on conflict(user_id) do update set enabled=excluded.enabled;
commit;
