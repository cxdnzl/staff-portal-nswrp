-- NSWRP Staff Portal: save diagnostics / repair (run in Supabase SQL Editor
-- only if Settings > Advanced > Save diagnostics shows a policy error).
-- Safe to re-run. Does not delete any data.

-- 1. Who can edit? Your admin row must be Admin/Editor and Active/Approved.
select email, role, roles, status from public.profiles order by created_at;

-- 2. Shared row exists? (exactly one row, id = true)
select id, pg_column_size(data) as data_bytes, data->>'_rev' as revision
from public.portal_state;

-- 3. Re-assert edit functions + policies (same as supabase-setup.sql).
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

insert into public.portal_state (id, data) values (true, '{}'::jsonb)
on conflict (id) do nothing;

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
