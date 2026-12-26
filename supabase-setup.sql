-- NSWRP Staff Portal: full setup for a fresh Supabase project.
-- Run once in Supabase Dashboard -> SQL Editor.
-- First registered account becomes Admin/Active; later accounts are
-- Viewer/Pending until an admin approves them in the portal.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  role text not null default 'Viewer',
  roles jsonb not null default '["Viewer"]'::jsonb,
  areas jsonb not null default '["General Staff"]'::jsonb,
  status text not null default 'Pending',
  display_name text,
  preferences jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.portal_state (
  id boolean primary key default true check (id),
  data jsonb not null default '{}'::jsonb
);
insert into public.portal_state (id, data)
values (true, '{}'::jsonb)
on conflict (id) do nothing;

create or replace function public.can_admin_portal()
returns boolean language sql security definer set search_path = public stable
as $$ select exists (select 1 from public.profiles p where p.id = auth.uid()
  and coalesce(p.status,'Active') in ('Active','Approved')
  and (p.role='Admin' or to_jsonb(p.roles) ? 'Admin')); $$;

create or replace function public.can_edit_portal()
returns boolean language sql security definer set search_path = public stable
as $$ select exists (select 1 from public.profiles p where p.id = auth.uid()
  and coalesce(p.status,'Active') in ('Active','Approved')
  and (p.role in ('Admin','Editor') or to_jsonb(p.roles) ?| array['Admin','Editor'])); $$;

grant execute on function public.can_admin_portal() to authenticated;
grant execute on function public.can_edit_portal() to authenticated;

create or replace function public.handle_new_portal_user()
returns trigger language plpgsql security definer set search_path = public
as $$
declare is_first boolean;
begin
  select count(*) = 0 into is_first from public.profiles;
  insert into public.profiles (id,email,role,roles,areas,status)
  values (new.id,new.email,
    case when is_first then 'Admin' else 'Viewer' end,
    case when is_first then '["Admin"]'::jsonb else '["Viewer"]'::jsonb end,
    '["General Staff"]'::jsonb,
    case when is_first then 'Active' else 'Pending' end)
  on conflict (id) do nothing;
  return new;
end;
$$;
drop trigger if exists on_auth_user_created_portal on auth.users;
create trigger on_auth_user_created_portal
  after insert on auth.users
  for each row execute function public.handle_new_portal_user();

create or replace function public.admin_delete_user(target_user_id uuid)
returns void language plpgsql security definer set search_path = public
as $$
begin
  if not public.can_admin_portal() then
    raise exception 'Administrator access required.';
  end if;
  if target_user_id = auth.uid() then
    raise exception 'You cannot delete your own account.';
  end if;
  delete from auth.users where id = target_user_id;
end;
$$;
grant execute on function public.admin_delete_user(uuid) to authenticated;

alter table public.portal_state enable row level security;
drop policy if exists "portal_state_select_authenticated" on public.portal_state;
drop policy if exists "portal_state_insert_editors" on public.portal_state;
drop policy if exists "portal_state_update_editors" on public.portal_state;
create policy "portal_state_select_authenticated"
  on public.portal_state for select to authenticated using (true);
create policy "portal_state_insert_editors"
  on public.portal_state for insert to authenticated
  with check (public.can_edit_portal());
create policy "portal_state_update_editors"
  on public.portal_state for update to authenticated
  using (public.can_edit_portal())
  with check (public.can_edit_portal());
grant select, insert, update on public.portal_state to authenticated;

alter table public.profiles enable row level security;
drop policy if exists "profiles_select_authenticated" on public.profiles;
drop policy if exists "profiles_update_own_or_admin" on public.profiles;
create policy "profiles_select_authenticated"
  on public.profiles for select to authenticated using (true);
create policy "profiles_update_own_or_admin"
  on public.profiles for update to authenticated
  using (id = auth.uid() or public.can_admin_portal())
  with check (id = auth.uid() or public.can_admin_portal());
grant select, update on public.profiles to authenticated;

create or replace function public.prevent_profile_privilege_escalation()
returns trigger language plpgsql security definer set search_path = public
as $$
begin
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
  for each row execute function public.prevent_profile_privilege_escalation();
