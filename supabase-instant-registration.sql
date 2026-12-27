-- NSWRP Staff Portal: instant registration (no approval wait)
-- Run once in Supabase Dashboard -> SQL Editor.
-- New accounts become Active immediately with the Viewer role.
-- The very first account still becomes Admin. Existing Pending
-- accounts are activated. Admins assign roles/sections afterwards.
-- To restore approval later, an admin can turn on
-- Settings > Require account approval in the portal AND re-run
-- supabase-setup.sql's handle_new_portal_user (Pending version).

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
    'Active')
  on conflict (id) do nothing;
  return new;
end;
$$;
drop trigger if exists on_auth_user_created_portal on auth.users;
create trigger on_auth_user_created_portal
  after insert on auth.users
  for each row execute function public.handle_new_portal_user();

update public.profiles set status='Active' where status='Pending';

select email, role, roles, status from public.profiles order by created_at;
