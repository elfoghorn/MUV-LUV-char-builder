-- =====================================================================
-- UNTSF-COMM: the A-10 Thunderbolt II's GAU-8 Avengers on its shoulders.
--   From the Muv-Luv wiki (A-10 Thunderbolt II, Assault Cannon, TSFIA #39
--   "Bake the Enemies"): the A-10 has no rear hardpoints for Mount Pylons.
--   Its twin GAU-8 Avenger 36 mm rotary cannons sit on flexible joints and
--   are fed from big ammunition drums in the cylinders on its shoulder blocks,
--   and they give it the rear-arc fire other frames get from gun pylons.
--
--   For every variant of the A-10 (Thunderbolt II, A-10C Tank Buster,
--   A-10C Kanonenvogel):
--     - the two back Mount Pylons go;
--     - the two shoulder mounts become GAU-8 Avenger mounts (a new mount type,
--       gau8_mount) that take the GAU-8T Avenger Cannon and nothing else,
--       factory fitted with one each. Missile containers no longer go there.
--   The GAU-8T gains the gau8_mount slot; it can still be carried by hand.
--   Safe to run twice. Machines' saved loadouts are not touched (no campaign
--   machine is an A-10).
-- =====================================================================

do $$
declare
    rec record; hps jsonb; dl jsonb; n int := 0;
    gau constant text := 'eq-x-gau-8t-avenger-cannon';
begin
    update public.docs set data = jsonb_set(data, '{items}', coalesce(data->'items', '[]'::jsonb) || '[{"code": "gau8_mount", "name": "GAU-8 Avenger mount"}]'::jsonb)
     where collection = 'vocab' and id = 'slot_types' and not exists (select 1 from jsonb_array_elements(coalesce(data->'items', '[]'::jsonb)) i where i->>'code' = 'gau8_mount');

    update public.docs set data = jsonb_set(data, '{slots}', coalesce(data->'slots', '[]'::jsonb) || '["gau8_mount"]'::jsonb)
     where collection = 'equipment' and id = gau and not (coalesce(data->'slots', '[]'::jsonb) ? 'gau8_mount');

    for rec in
        select id, data from public.docs
         where collection = 'variants' and data->>'modelId' = 'mdl-a10'
           and (exists (select 1 from jsonb_array_elements(coalesce(data->'hardpoints', '[]'::jsonb)) h where h->>'code' in ('BACK_L', 'BACK_R'))
             or exists (select 1 from jsonb_array_elements(coalesce(data->'hardpoints', '[]'::jsonb)) h where h->>'code' in ('SHOULDER_L', 'SHOULDER_R') and not (h->'slots' ? 'gau8_mount')))
    loop
        hps := (select coalesce(jsonb_agg(
                    case when h->>'code' = 'SHOULDER_L' then jsonb_build_object('code', 'SHOULDER_L', 'label', 'Left shoulder GAU-8 Avenger mount', 'slots', '["gau8_mount"]'::jsonb, 'maxWeight', 'heavy')
                         when h->>'code' = 'SHOULDER_R' then jsonb_build_object('code', 'SHOULDER_R', 'label', 'Right shoulder GAU-8 Avenger mount', 'slots', '["gau8_mount"]'::jsonb, 'maxWeight', 'heavy')
                         else h end order by o), '[]'::jsonb)
                  from jsonb_array_elements(rec.data->'hardpoints') with ordinality e(h, o) where h->>'code' not in ('BACK_L', 'BACK_R'));
        dl := (coalesce(rec.data->'defaultLoadout', '{}'::jsonb) - 'BACK_L' - 'BACK_R') || jsonb_build_object('SHOULDER_L', gau, 'SHOULDER_R', gau);
        update public.docs set data = data || jsonb_build_object('hardpoints', hps, 'defaultLoadout', dl,
            'lore', trim(coalesce(rec.data->>'lore', '') || ' No rear hardpoints for Mount Pylons: its twin GAU-8 Avengers ride on flexible joints, fed from ammunition drums in its shoulder blocks, and cover the rear arc instead (Muv-Luv wiki).'))
         where collection = 'variants' and id = rec.id;
        n := n + 1;
    end loop;

    raise notice 'A-10: GAU-8 Avenger shoulder mounts on % variants.', n;
end $$;
