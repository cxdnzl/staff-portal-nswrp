-- NSWRP Staff Portal: fix "Supabase did not update the shared portal row"
-- Run this ONCE in Supabase Dashboard -> SQL Editor -> New query -> Run.
-- It is safe to run more than once.

-- 1. Optional personal-settings columns (display name / preferences)
alter table public.profiles
  add column if not exists display_name text,
  add column if not exists preferences jsonb not null default '{}'::jsonb;

-- 2. Who is an admin / who can edit shared portal data?
--    Works whether profiles.roles is text[] or jsonb.
create or replace function public.can_admin_portal()
returns boolean
language sql
security definer
set search_path = public
stable
as $$
  select exists (
    select 1
    from public.profiles p
    where p.id = auth.uid()
      and coalesce(p.status, 'Active') in ('Active', 'Approved')
      and (
        p.role = 'Admin'
        or to_jsonb(p.roles) ? 'Admin'
      )
  );
$$;

create or replace function public.can_edit_portal()
returns boolean
language sql
security definer
set search_path = public
stable
as $$
  select exists (
    select 1
    from public.profiles p
    where p.id = auth.uid()
      and coalesce(p.status, 'Active') in ('Active', 'Approved')
      and (
        p.role in ('Admin', 'Editor')
        or to_jsonb(p.roles) ?| array['Admin', 'Editor']
      )
  );
$$;

grant execute on function public.can_admin_portal() to authenticated;
grant execute on function public.can_edit_portal() to authenticated;

-- 3. Make sure the single shared row exists
insert into public.portal_state (id, data)
values (true, '{}'::jsonb)
on conflict (id) do nothing;

-- 4. portal_state permissions: signed-in staff can read,
--    only Admins/Editors can save changes for everyone.
alter table public.portal_state enable row level security;

drop policy if exists "portal_state_select_authenticated" on public.portal_state;
drop policy if exists "portal_state_insert_editors" on public.portal_state;
drop policy if exists "portal_state_update_editors" on public.portal_state;
-- Older policy names that may be blocking updates:
drop policy if exists "Allow authenticated read" on public.portal_state;
drop policy if exists "Allow editors update" on public.portal_state;
drop policy if exists "Enable read access for all users" on public.portal_state;

create policy "portal_state_select_authenticated"
  on public.portal_state
  for select
  to authenticated
  using (true);

create policy "portal_state_insert_editors"
  on public.portal_state
  for insert
  to authenticated
  with check (public.can_edit_portal());

create policy "portal_state_update_editors"
  on public.portal_state
  for update
  to authenticated
  using (public.can_edit_portal())
  with check (public.can_edit_portal());

grant select, insert, update on public.portal_state to authenticated;

-- 5. profiles permissions: signed-in staff can read the staff list,
--    admins can manage accounts, and each person can update their own
--    display name/preferences (but not their own role/status/access).
alter table public.profiles enable row level security;

drop policy if exists "profiles_select_authenticated" on public.profiles;
drop policy if exists "profiles_update_own_or_admin" on public.profiles;

create policy "profiles_select_authenticated"
  on public.profiles
  for select
  to authenticated
  using (true);

create policy "profiles_update_own_or_admin"
  on public.profiles
  for update
  to authenticated
  using (id = auth.uid() or public.can_admin_portal())
  with check (id = auth.uid() or public.can_admin_portal());

grant select, update on public.profiles to authenticated;

create or replace function public.prevent_profile_privilege_escalation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  -- SQL editor / service role (no signed-in user) and admins may change anything.
  if auth.uid() is null or public.can_admin_portal() then
    return new;
  end if;

  if new.id is distinct from old.id
     or new.email is distinct from old.email
     or new.role is distinct from old.role
     or to_jsonb(new.roles) is distinct from to_jsonb(old.roles)
     or to_jsonb(new.areas) is distinct from to_jsonb(old.areas)
     or new.status is distinct from old.status then
    raise exception 'Only an administrator can change role, status or department access.';
  end if;

  return new;
end;
$$;

drop trigger if exists prevent_profile_privilege_escalation on public.profiles;
create trigger prevent_profile_privilege_escalation
  before update on public.profiles
  for each row
  execute function public.prevent_profile_privilege_escalation();

-- 6. Check yourself: this should show your account, role and status.
--    If your role is not Admin/Editor, shared saving will still be blocked
--    on purpose. Fix it in Table Editor -> profiles -> your row -> role = Admin.
select email, role, roles, status
from public.profiles
order by created_at;
