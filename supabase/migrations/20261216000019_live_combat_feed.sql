-- =====================================================================
-- UNTSF-COMM: Live Combat for players.
--   The Combat Console keeps each session in `consoles` (Command
--   Authority only). Every change also writes a player-safe copy to
--   `combatfeed`, under the same id: the map without BETA held in
--   reserve, the turn, what each eishi rolls, condition, actions and
--   the last few rounds. Everyone signed in can read it (the default
--   in may_read). Only those who can use the console can write it.
-- Builds on …_roles.sql; this repeats may_write() with one line added.
-- =====================================================================
create or replace function public.may_write(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'dossier_secrets' then public.is_gm()
                when c = any (array['consoles', 'combatfeed']) then public.has_use(array['console'])
                when c = any (array['rules', 'vocab', 'factions', 'zones', 'fronts']) then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['models', 'variants', 'equipment', 'manufacturers']) then public.has_use(public.role_pages('catalogue'))
                when c = any (array['units', 'slots']) then public.has_use(public.role_pages('personnel'))
                when public.gm_only_collection(c) then public.is_gm()
                else public.is_member() end
$$;
