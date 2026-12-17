-- =====================================================================
-- UNTSF-COMM: Intelligence.
--   The Intelligence page keeps every report in `sitreps`, which until
--   now any signed-in member could write. Reports are Command
--   Authority's, so writing them now takes Command Authority or a role
--   that can use an Operations page: the same people who can post to
--   Discord (can_post_discord(), …_roles.sql). Everyone signed in can
--   still read them (the app shows each character only what their
--   clearance and the campaign clock allow).
--   The page's own settings (Discord channel, holding future-dated
--   reports) live in `settings`, which is already Command Authority only.
-- Builds on …_live_combat_feed.sql; this repeats may_write() with one
-- line added.
-- =====================================================================
create or replace function public.may_write(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'dossier_secrets' then public.is_gm()
                when c = any (array['consoles', 'combatfeed']) then public.has_use(array['console'])
                when c = 'sitreps' then public.can_post_discord()
                when c = any (array['rules', 'vocab', 'factions', 'zones', 'fronts']) then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['models', 'variants', 'equipment', 'manufacturers']) then public.has_use(public.role_pages('catalogue'))
                when c = any (array['units', 'slots']) then public.has_use(public.role_pages('personnel'))
                when public.gm_only_collection(c) then public.is_gm()
                else public.is_member() end
$$;
