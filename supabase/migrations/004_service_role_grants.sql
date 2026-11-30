-- Explicit grants for the Edge Functions' role. Run once in the Supabase SQL
-- editor on the live project. supabase/schema.sql already has these, so a
-- fresh project skips this.
--
-- Supabase can grant access to new tables automatically. That setting is
-- being turned off, so each table is granted here instead. The service role
-- bypasses Row Level Security but still needs table privileges.

grant select, insert, update, delete
  on public.drivers, public.parents, public.children, public.trips, public.events
  to service_role;
