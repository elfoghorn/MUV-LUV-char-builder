-- =====================================================================
-- UNTSF-COMM: Combat Console sessions.
--   * `consoles` holds Command Authority's roll sessions (training and
--     operations): who is rolling, the situation and every round.
--   * Only Command Authority reads them, so planned rolls stay out of
--     players' sight; only the Administrator, or a Moderator with the
--     "Running sessions" tools, writes them.
-- Builds on the rules from …_dossier_secrets.sql; everything else is unchanged.
-- =====================================================================

create or replace function public.may_read(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = any (array['gm_notes', 'dossier_secrets', 'consoles']) then public.is_gm()
                else public.is_member() end
$$;

create or replace function public.may_write(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'dossier_secrets' then public.is_gm()
                when c = 'consoles' then public.has_tool('sessions')
                when c = any (array['rules', 'vocab', 'factions', 'zones', 'fronts']) then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['models', 'variants', 'equipment', 'manufacturers']) then public.has_tool('catalogue')
                when c = any (array['units', 'slots']) then public.has_tool('personnel')
                when public.gm_only_collection(c) then public.is_gm()
                else public.is_member() end
$$;
