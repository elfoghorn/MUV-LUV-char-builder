-- =====================================================================
-- UNTSF-COMM: no shoulder hardpoints on the F-15 family.
--   An earlier version of migration 13 gave every F-15 a pair of shoulder
--   missile hardpoints as a house rule. The lore gives the F-15 none, so this
--   takes them off again wherever that version ran: any SHOULDER_L / SHOULDER_R
--   mount labelled "(house rule)", with its factory fit. Then the Kagerou, a
--   Japanese frame, gets the Type-89 shoulder blocks every other Japanese frame
--   has. Does nothing on a database where the current migration 13 ran.
--   A machine that had already fitted something to those mounts keeps the item
--   in its saved loadout, and the workshop flags it to be moved.
-- =====================================================================

do $$
declare
    rec record; hps jsonb; dl jsonb; at integer; n_removed int := 0; n_kagerou int := 0;
    blocks constant jsonb := '[{"code": "SHOULDER_L", "label": "Left shoulder block (Type-89 missile system)", "slots": ["shoulder_missile"], "maxWeight": "medium"},
                               {"code": "SHOULDER_R", "label": "Right shoulder block (Type-89 missile system)", "slots": ["shoulder_missile"], "maxWeight": "medium"}]'::jsonb;
begin
    for rec in
        select id, data from public.docs
         where collection = 'variants'
           and exists (select 1 from jsonb_array_elements(coalesce(data->'hardpoints', '[]'::jsonb)) h
                        where h->>'code' in ('SHOULDER_L', 'SHOULDER_R') and h->>'label' like '%(house rule)')
    loop
        hps := (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(rec.data->'hardpoints') with ordinality e(h, o)
                 where not (h->>'code' in ('SHOULDER_L', 'SHOULDER_R') and h->>'label' like '%(house rule)'));
        dl := coalesce(rec.data->'defaultLoadout', '{}'::jsonb) - 'SHOULDER_L' - 'SHOULDER_R';
        update public.docs set data = data || jsonb_build_object('hardpoints', hps, 'defaultLoadout', dl) where collection = 'variants' and id = rec.id;
        n_removed := n_removed + 1;
    end loop;

    for rec in select id, data from public.docs where collection = 'variants' and id = 'var-f15j-std'
                 and not exists (select 1 from jsonb_array_elements(coalesce(data->'hardpoints', '[]'::jsonb)) h where h->>'code' = 'SHOULDER_L')
    loop
        hps := coalesce(rec.data->'hardpoints', '[]'::jsonb);
        select coalesce(max(o), jsonb_array_length(hps)) into at from jsonb_array_elements(hps) with ordinality e(h, o) where h->>'code' like 'BACK\_%';
        hps := (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o) where o <= at)
            || blocks
            || (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o) where o > at);
        update public.docs set data = jsonb_set(data, '{hardpoints}', hps) where collection = 'variants' and id = rec.id;
        n_kagerou := 1;
    end loop;

    raise notice 'F-15 shoulders: house-rule mounts removed from % variants; Type-89 shoulder blocks added to the Kagerou: %.', n_removed, n_kagerou;
end $$;
