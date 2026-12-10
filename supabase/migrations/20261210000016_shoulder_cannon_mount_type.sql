-- =====================================================================
-- UNTSF-COMM: a "Shoulder cannon" mount type.
--   Command Authority can switch a frame's shoulder mounts on or off in the
--   model editor (Mounts and factory loadout → Shoulder mounts), taking
--   missile launchers, shoulder cannons or both. A shoulder cannon is any
--   item with "Shoulder cannon" ticked among the mount types it fits.
--   Adds the mount type only; no frame or item changes. Safe to run twice.
-- =====================================================================

update public.docs
   set data = jsonb_set(data, '{items}', coalesce(data->'items', '[]'::jsonb) || '[{"code": "shoulder_cannon", "name": "Shoulder cannon"}]'::jsonb)
 where collection = 'vocab' and id = 'slot_types'
   and not exists (select 1 from jsonb_array_elements(coalesce(data->'items', '[]'::jsonb)) i where i->>'code' = 'shoulder_cannon');
