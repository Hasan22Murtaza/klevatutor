-- Klevatutor SaaS baseline schema + RLS
-- Roles: admin, tutor, client (parent/student)

create extension if not exists pgcrypto;

do $$
begin
  if not exists (select 1 from pg_type where typname = 'app_role') then
    create type public.app_role as enum ('admin', 'tutor', 'client');
  end if;
end $$;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  timezone text not null default 'UTC',
  owner_user_id uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.organization_members (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.app_role not null,
  status text not null default 'active' check (status in ('invited', 'active', 'inactive')),
  created_at timestamptz not null default now(),
  unique (organization_id, user_id)
);

create table if not exists public.tutor_profiles (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  bio text,
  subjects text[] not null default '{}',
  hourly_rate_cents integer not null default 0 check (hourly_rate_cents >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (organization_id, user_id)
);

create table if not exists public.students (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  full_name text not null,
  grade_level text,
  client_user_id uuid references auth.users(id) on delete set null,
  notes text,
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.sessions (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  tutor_user_id uuid not null references auth.users(id) on delete restrict,
  student_id uuid not null references public.students(id) on delete restrict,
  created_by uuid not null references auth.users(id) on delete restrict,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  status text not null default 'scheduled' check (status in ('scheduled', 'completed', 'cancelled', 'no_show')),
  meeting_provider text not null default 'manual' check (meeting_provider in ('google_meet', 'zoom', 'manual')),
  meeting_join_url text,
  price_cents integer not null default 0 check (price_cents >= 0),
  paid boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint sessions_time_range_valid check (ends_at > starts_at)
);

create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  session_id uuid references public.sessions(id) on delete set null,
  payer_user_id uuid not null references auth.users(id) on delete restrict,
  stripe_payment_intent_id text unique,
  amount_cents integer not null check (amount_cents > 0),
  status text not null default 'pending' check (status in ('pending', 'succeeded', 'failed', 'refunded')),
  created_at timestamptz not null default now()
);

drop trigger if exists trg_profiles_updated_at on public.profiles;
create trigger trg_profiles_updated_at
before update on public.profiles
for each row execute function public.set_updated_at();

drop trigger if exists trg_organizations_updated_at on public.organizations;
create trigger trg_organizations_updated_at
before update on public.organizations
for each row execute function public.set_updated_at();

drop trigger if exists trg_tutor_profiles_updated_at on public.tutor_profiles;
create trigger trg_tutor_profiles_updated_at
before update on public.tutor_profiles
for each row execute function public.set_updated_at();

drop trigger if exists trg_students_updated_at on public.students;
create trigger trg_students_updated_at
before update on public.students
for each row execute function public.set_updated_at();

drop trigger if exists trg_sessions_updated_at on public.sessions;
create trigger trg_sessions_updated_at
before update on public.sessions
for each row execute function public.set_updated_at();

create or replace function public.is_org_member(org_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.organization_members om
    where om.organization_id = org_id
      and om.user_id = auth.uid()
      and om.status = 'active'
  );
$$;

create or replace function public.has_org_role(org_id uuid, roles public.app_role[])
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.organization_members om
    where om.organization_id = org_id
      and om.user_id = auth.uid()
      and om.status = 'active'
      and om.role = any(roles)
  );
$$;

revoke all on function public.is_org_member(uuid) from public;
revoke all on function public.has_org_role(uuid, public.app_role[]) from public;
grant execute on function public.is_org_member(uuid) to authenticated;
grant execute on function public.has_org_role(uuid, public.app_role[]) to authenticated;

alter table public.profiles enable row level security;
alter table public.organizations enable row level security;
alter table public.organization_members enable row level security;
alter table public.tutor_profiles enable row level security;
alter table public.students enable row level security;
alter table public.sessions enable row level security;
alter table public.payments enable row level security;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own"
on public.profiles
for select
to authenticated
using (id = auth.uid());

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own"
on public.profiles
for insert
to authenticated
with check (id = auth.uid());

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own"
on public.profiles
for update
to authenticated
using (id = auth.uid())
with check (id = auth.uid());

drop policy if exists "organizations_select_for_members" on public.organizations;
create policy "organizations_select_for_members"
on public.organizations
for select
to authenticated
using (public.is_org_member(id) or owner_user_id = auth.uid());

drop policy if exists "organizations_insert_by_owner" on public.organizations;
create policy "organizations_insert_by_owner"
on public.organizations
for insert
to authenticated
with check (owner_user_id = auth.uid());

drop policy if exists "organizations_update_admin_only" on public.organizations;
create policy "organizations_update_admin_only"
on public.organizations
for update
to authenticated
using (
  public.has_org_role(id, array['admin']::public.app_role[])
  or owner_user_id = auth.uid()
)
with check (
  public.has_org_role(id, array['admin']::public.app_role[])
  or owner_user_id = auth.uid()
);

drop policy if exists "organization_members_select_for_members" on public.organization_members;
create policy "organization_members_select_for_members"
on public.organization_members
for select
to authenticated
using (public.is_org_member(organization_id));

drop policy if exists "organization_members_insert_admin_only" on public.organization_members;
create policy "organization_members_insert_admin_only"
on public.organization_members
for insert
to authenticated
with check (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or (
    user_id = auth.uid()
    and role = 'admin'
    and exists (
      select 1
      from public.organizations o
      where o.id = organization_id
        and o.owner_user_id = auth.uid()
    )
  )
);

drop policy if exists "organization_members_update_admin_only" on public.organization_members;
create policy "organization_members_update_admin_only"
on public.organization_members
for update
to authenticated
using (public.has_org_role(organization_id, array['admin']::public.app_role[]))
with check (public.has_org_role(organization_id, array['admin']::public.app_role[]));

drop policy if exists "organization_members_delete_admin_only" on public.organization_members;
create policy "organization_members_delete_admin_only"
on public.organization_members
for delete
to authenticated
using (public.has_org_role(organization_id, array['admin']::public.app_role[]));

drop policy if exists "tutor_profiles_select_members" on public.tutor_profiles;
create policy "tutor_profiles_select_members"
on public.tutor_profiles
for select
to authenticated
using (public.is_org_member(organization_id));

drop policy if exists "tutor_profiles_insert_admin_only" on public.tutor_profiles;
create policy "tutor_profiles_insert_admin_only"
on public.tutor_profiles
for insert
to authenticated
with check (public.has_org_role(organization_id, array['admin']::public.app_role[]));

drop policy if exists "tutor_profiles_update_admin_or_self" on public.tutor_profiles;
create policy "tutor_profiles_update_admin_or_self"
on public.tutor_profiles
for update
to authenticated
using (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or (user_id = auth.uid() and public.has_org_role(organization_id, array['tutor']::public.app_role[]))
)
with check (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or (user_id = auth.uid() and public.has_org_role(organization_id, array['tutor']::public.app_role[]))
);

drop policy if exists "students_select_admin_tutor_or_owner_client" on public.students;
create policy "students_select_admin_tutor_or_owner_client"
on public.students
for select
to authenticated
using (
  public.has_org_role(organization_id, array['admin', 'tutor']::public.app_role[])
  or client_user_id = auth.uid()
);

drop policy if exists "students_insert_admin_tutor_or_client_self" on public.students;
create policy "students_insert_admin_tutor_or_client_self"
on public.students
for insert
to authenticated
with check (
  public.has_org_role(organization_id, array['admin', 'tutor']::public.app_role[])
  or (
    public.has_org_role(organization_id, array['client']::public.app_role[])
    and client_user_id = auth.uid()
    and created_by = auth.uid()
  )
);

drop policy if exists "students_update_admin_tutor_or_owner_client" on public.students;
create policy "students_update_admin_tutor_or_owner_client"
on public.students
for update
to authenticated
using (
  public.has_org_role(organization_id, array['admin', 'tutor']::public.app_role[])
  or client_user_id = auth.uid()
)
with check (
  public.has_org_role(organization_id, array['admin', 'tutor']::public.app_role[])
  or client_user_id = auth.uid()
);

drop policy if exists "sessions_select_admin_tutor_or_student_client" on public.sessions;
create policy "sessions_select_admin_tutor_or_student_client"
on public.sessions
for select
to authenticated
using (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or tutor_user_id = auth.uid()
  or exists (
    select 1
    from public.students s
    where s.id = student_id
      and s.client_user_id = auth.uid()
  )
);

drop policy if exists "sessions_insert_admin_tutor_or_client" on public.sessions;
create policy "sessions_insert_admin_tutor_or_client"
on public.sessions
for insert
to authenticated
with check (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or (
    public.has_org_role(organization_id, array['tutor']::public.app_role[])
    and tutor_user_id = auth.uid()
  )
  or (
    public.has_org_role(organization_id, array['client']::public.app_role[])
    and created_by = auth.uid()
    and exists (
      select 1
      from public.students s
      where s.id = student_id
        and s.client_user_id = auth.uid()
    )
  )
);

drop policy if exists "sessions_update_admin_or_assigned_tutor" on public.sessions;
create policy "sessions_update_admin_or_assigned_tutor"
on public.sessions
for update
to authenticated
using (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or tutor_user_id = auth.uid()
)
with check (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or tutor_user_id = auth.uid()
);

drop policy if exists "payments_select_admin_payer_or_session_tutor" on public.payments;
create policy "payments_select_admin_payer_or_session_tutor"
on public.payments
for select
to authenticated
using (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or payer_user_id = auth.uid()
  or exists (
    select 1
    from public.sessions s
    where s.id = session_id
      and s.tutor_user_id = auth.uid()
  )
);

drop policy if exists "payments_insert_admin_or_self_payer" on public.payments;
create policy "payments_insert_admin_or_self_payer"
on public.payments
for insert
to authenticated
with check (
  public.has_org_role(organization_id, array['admin']::public.app_role[])
  or payer_user_id = auth.uid()
);
