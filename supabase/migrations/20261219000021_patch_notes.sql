-- =====================================================================
-- UNTSF-COMM: Patch notes.
--   Notes on each update live in `patchnotes`. Everyone signed in can
--   read them (the Patch Notes page on the top bar); only the
--   Administrator writes them, from System Administration.
-- Builds on …_intelligence.sql; this repeats may_write() with one line
-- added.
-- =====================================================================
create or replace function public.may_write(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'dossier_secrets' then public.is_gm()
                when c = any (array['consoles', 'combatfeed']) then public.has_use(array['console'])
                when c = 'sitreps' then public.can_post_discord()
                when c = 'patchnotes' then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['rules', 'vocab', 'factions', 'zones', 'fronts']) then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['models', 'variants', 'equipment', 'manufacturers']) then public.has_use(public.role_pages('catalogue'))
                when c = any (array['units', 'slots']) then public.has_use(public.role_pages('personnel'))
                when public.gm_only_collection(c) then public.is_gm()
                else public.is_member() end
$$;
