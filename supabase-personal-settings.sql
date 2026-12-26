-- Optional: run this once in the Supabase SQL editor to also save each
-- person's display name and personal preferences across devices.
-- Without it, personal settings still save on the device being used.
-- Portal-wide data (pages, settings, staff directory, announcements,
-- areas, roles, custom pages, text edits) already saves to portal_state,
-- and accounts/roles/access already save to profiles.

alter table public.profiles
  add column if not exists display_name text,
  add column if not exists preferences jsonb not null default '{}'::jsonb;
