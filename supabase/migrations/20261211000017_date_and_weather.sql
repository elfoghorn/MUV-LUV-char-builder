-- =====================================================================
-- UNTSF-COMM: Date and weather.
--   The Date and Weather page keeps its cards in a new `weather`
--   collection. Everyone signed in can read them (the app shows players
--   only the current card and the ones that have been current); only
--   Command Authority can write them, like campaign settings.
--   Its settings (current card, Discord channel) live in `settings`,
--   which is already Command Authority only.
-- Builds on …_roles.sql: may_write() still sends gm_only_collection()
-- to is_gm(), so adding the name here is all that's needed.
-- =====================================================================
create or replace function public.gm_only_collection(c text) returns boolean
language sql immutable as $$
    select c = any (array['vocab', 'models', 'variants', 'equipment', 'manufacturers', 'factions', 'rules', 'settings',
                          'gm_notes', 'fronts', 'zones', 'units', 'slots', 'weather'])
$$;
