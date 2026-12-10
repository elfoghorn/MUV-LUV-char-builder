-- =====================================================================
-- UNTSF-COMM: knee weapons containers, the Type-89 shoulder missile system,
-- the F-15E Strike Eagle, and the F-15 ACTV's back thrusters.
--
--   From the Muv-Luv wiki:
--     F-15E Strike Eagle    Knee-mounted weapons container it can purge once
--                           empty. Added as a new variant of the F-15, with
--                           the KMC-2 Knee Missile Container fitted to both knees.
--     F-35 (all five)       Knee container in the knee armour. Mounts added,
--                           left empty.
--     Type-89 Multipurpose  Missile system mounted on the shoulder blocks that
--     Missile System        doubles as extra armour. The wiki names no frame,
--                           so it goes on Japanese frames: every variant of a
--                           model whose origin is Japan, the Imperial Japanese
--                           Army or the Royal Guard, except
--                             - the Type-81 (an attacker with its own shoulder modules),
--                             - the XFJ-01 Phase 2 and 3, the Type-04 Shiranui Second
--                               and the Gekkou (from the F-15SE), whose shoulders
--                               carry thruster units.
--                           These shoulder blocks take the Type-89 only.
--     F-15 ACTV             A pair of thrusters on its back where its Mount
--                           Pylons used to be: the pylons go, mobility and
--                           handling +2.
--   The F-15 family gets no shoulder hardpoints: the lore gives it none.
--
--   Two new mount types (slot_types): knee_container and shoulder_missile.
--   Two new items: EQ-1322 KMC-2 Knee Missile Container, EQ-1323 Type-89
--   Multipurpose Missile System.
--   Only adds what's missing; safe to run twice. Machines' saved loadouts are
--   not touched; the factory fit applies to new machines and factory resets.
-- =====================================================================

create or replace function pg_temp.untsf_mounts_after(hps jsonb, adds jsonb, pats text[]) returns jsonb language sql as $f$
    /* insert adds after the last mount whose code matches one of pats (in order of preference), else after the hands, else at the end */
    with pos as (
        select coalesce(
            (select max(o) from jsonb_array_elements(hps) with ordinality e(h, o) where h->>'code' like pats[1]),
            (select max(o) from jsonb_array_elements(hps) with ordinality e(h, o) where array_length(pats, 1) >= 2 and h->>'code' like pats[2]),
            (select max(o) from jsonb_array_elements(hps) with ordinality e(h, o) where array_length(pats, 1) >= 3 and h->>'code' like pats[3]),
            (select max(o) from jsonb_array_elements(hps) with ordinality e(h, o) where h->>'code' in ('R_HAND', 'L_HAND')),
            jsonb_array_length(hps)) as at)
    select (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o), pos where o <= pos.at)
        || adds
        || (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o), pos where o > pos.at);
$f$;

/* Adds the mounts in wants that a variant hasn't got, after the last mount matching pats; fills the factory loadout. */
create or replace function pg_temp.untsf_add_mounts(vid text, wants jsonb, pats text[]) returns boolean language plpgsql as $f$
declare
    d jsonb; hps jsonb; dl jsonb; adds jsonb := '[]'::jsonb; m jsonb;
begin
    select data into d from public.docs where collection = 'variants' and id = vid;
    if d is null then return false; end if;
    hps := coalesce(d->'hardpoints', '[]'::jsonb);
    if jsonb_typeof(hps) <> 'array' then return false; end if;
    dl := coalesce(d->'defaultLoadout', '{}'::jsonb);
    if jsonb_typeof(dl) <> 'object' then dl := '{}'::jsonb; end if;
    for m in select * from jsonb_array_elements(wants) loop
        if exists (select 1 from jsonb_array_elements(hps) h where h->>'code' = m->>'code') then continue; end if;
        adds := adds || jsonb_build_array(m - 'factory');
        if m ? 'factory' and not (dl ? (m->>'code')) then dl := dl || jsonb_build_object(m->>'code', m->>'factory'); end if;
    end loop;
    if jsonb_array_length(adds) = 0 then return false; end if;
    hps := pg_temp.untsf_mounts_after(hps, adds, pats);
    update public.docs set data = jsonb_set(jsonb_set(data, '{hardpoints}', hps), '{defaultLoadout}', dl) where collection = 'variants' and id = vid;
    return true;
end $f$;

do $$
declare
    items constant jsonb := '[
      {"id": "eq-kmc2", "code": "EQ-1322", "name": "KMC-2 Knee Missile Container", "category": "heavy_weapon", "manufacturerId": "mfr-mcdaell", "rating": 58, "weight": "light", "availability": "standard", "origin": "canon", "publishStatus": "published", "slots": ["knee_container"],
       "description": "Weapons container built into the knee armour block, as on the F-15E Strike Eagle and the F-35. One salvo of two compact missiles; once empty it can be purged to save weight (Muv-Luv wiki: F-15 Eagle, F-35 Lightning II). Fits knee container mounts only.",
       "weapon": {"range": "medium", "damage": 30, "accuracy": 0, "fireRate": 2, "magazine": 1, "reload": "none", "special": "Purge when empty to shed its weight"},
       "modifiers": [{"stat": "tsf.firepower", "value": 2}, {"stat": "tsf.mobility", "value": -1}], "engine": null, "compat": [], "unlock": [], "levels": [], "duplicatedFrom": null},
      {"id": "eq-type89-mms", "code": "EQ-1323", "name": "Type-89 Multipurpose Missile System", "category": "heavy_weapon", "manufacturerId": "mfr-mitsubishi", "rating": 64, "weight": "medium", "availability": "standard", "origin": "canon", "publishStatus": "published", "slots": ["shoulder_missile"],
       "description": "Japanese multi-purpose missile system mounted on the shoulder blocks, which also serves as extra armour (Muv-Luv wiki: Peculiar Arms). Fits the shoulder blocks of Japanese frames only.",
       "weapon": {"range": "long", "damage": 40, "accuracy": 0, "fireRate": 1, "magazine": 3, "reload": "2 actions", "special": "Area attack. Doubles as shoulder armour"},
       "modifiers": [{"stat": "tsf.firepower", "value": 4}, {"stat": "tsf.defence", "value": 3}, {"stat": "tsf.mobility", "value": -2}], "engine": null, "compat": [], "unlock": [], "levels": [], "duplicatedFrom": null}
    ]'::jsonb;
    item jsonb; v jsonb; rec record; st jsonb; hps jsonb; dl jsonb;
    no_type89 constant text[] := array['var-xfj01-p2a', 'var-xfj01-p2b', 'var-xfj01-p3', 'var-shiranui-2', 'var-gekkou-std'];
    f35 constant text[] := array['var-f35-3f', 'var-f35-a', 'var-f35-b', 'var-f35-c', 'var-f35-ex'];
    vid text;
    n_items int := 0; n_knee int := 0; n_jp int := 0; n_actv int := 0; n_new int := 0;
begin
    /* mount types */
    update public.docs set data = jsonb_set(data, '{items}', coalesce(data->'items', '[]'::jsonb) || '[{"code": "knee_container", "name": "Knee container"}]'::jsonb)
     where collection = 'vocab' and id = 'slot_types' and not exists (select 1 from jsonb_array_elements(coalesce(data->'items', '[]'::jsonb)) i where i->>'code' = 'knee_container');
    update public.docs set data = jsonb_set(data, '{items}', coalesce(data->'items', '[]'::jsonb) || '[{"code": "shoulder_missile", "name": "Shoulder missile pack"}]'::jsonb)
     where collection = 'vocab' and id = 'slot_types' and not exists (select 1 from jsonb_array_elements(coalesce(data->'items', '[]'::jsonb)) i where i->>'code' = 'shoulder_missile');

    /* catalogue items */
    for item in select * from jsonb_array_elements(items) loop
        insert into public.docs (collection, id, data) values ('equipment', item->>'id', item) on conflict (collection, id) do nothing;
        if found then n_items := n_items + 1; end if;
    end loop;

    /* F-15 ACTV: back thrusters where the Mount Pylons were */
    select data into v from public.docs where collection = 'variants' and id = 'var-f15actv-std';
    if v is not null and exists (select 1 from jsonb_array_elements(coalesce(v->'hardpoints', '[]'::jsonb)) h where h->>'code' in ('BACK_L', 'BACK_R')) then
        hps := (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(v->'hardpoints') with ordinality e(h, o) where h->>'code' not in ('BACK_L', 'BACK_R'));
        dl := coalesce(v->'defaultLoadout', '{}'::jsonb) - 'BACK_L' - 'BACK_R';
        st := coalesce(v->'stats', '{}'::jsonb);
        st := st || jsonb_build_object('tsf.mobility', least(99, coalesce((st->>'tsf.mobility')::int, 60) + 2), 'tsf.handling', least(99, coalesce((st->>'tsf.handling')::int, 60) + 2));
        update public.docs set data = data || jsonb_build_object('hardpoints', hps, 'defaultLoadout', dl, 'stats', st,
            'lore', trim(coalesce(v->>'lore', '') || ' A pair of thrusters sits on its back where its Mount Pylons used to be, which cuts its carrying capacity and operating time (Muv-Luv wiki).'))
         where collection = 'variants' and id = 'var-f15actv-std';
        n_actv := 1;
    end if;

    /* F-15E Strike Eagle, from the Eagle */
    select data into v from public.docs where collection = 'variants' and id = 'var-f15-std';
    if v is not null and not exists (select 1 from public.docs where collection = 'variants' and id = 'var-f15e-std') then
        v := v || jsonb_build_object('id', 'var-f15e-std', 'code', 'E', 'name', 'F-15E Strike Eagle', 'type', 'improved', 'isDefault', false, 'derivedFromId', 'var-f15-std',
            'artAssetId', v->'artAssetId', 'availability', 'restricted', 'productionStatus', 'production',
            'lore', 'Looks almost the same as the F-15C, but a complete overhaul of its internals vastly improves its performance and armament. It can purge its knee-mounted weapons containers once they are empty, to save weight, and can take on a Type-94 Shiranui despite the generation gap (Muv-Luv wiki).',
            'stats', jsonb_build_object('tsf.defence', 66, 'tsf.accuracy', 74, 'tsf.handling', 70, 'tsf.mobility', 72, 'tsf.firepower', 74, 'tsf.durability', 68));
        insert into public.docs (collection, id, data) values ('variants', 'var-f15e-std', v) on conflict (collection, id) do nothing;
        if found then n_new := 1; end if;
    end if;

    /* knee containers: F-15E (factory fitted) and F-35 (empty) */
    if pg_temp.untsf_add_mounts('var-f15e-std', '[{"code": "KNEE_L", "label": "Left knee weapons container", "slots": ["knee_container"], "maxWeight": "light", "factory": "eq-kmc2"},
                                                {"code": "KNEE_R", "label": "Right knee weapons container", "slots": ["knee_container"], "maxWeight": "light", "factory": "eq-kmc2"}]'::jsonb,
                                array['FOREARM\_%', 'SHOULDER\_%', 'BACK\_%']) then n_knee := n_knee + 1; end if;
    foreach vid in array f35 loop
        if pg_temp.untsf_add_mounts(vid, '[{"code": "KNEE_L", "label": "Left knee container", "slots": ["knee_container"], "maxWeight": "light"},
                                           {"code": "KNEE_R", "label": "Right knee container", "slots": ["knee_container"], "maxWeight": "light"}]'::jsonb,
                                    array['FOREARM\_%', 'SHOULDER\_%', 'BACK\_%']) then n_knee := n_knee + 1; end if;
    end loop;

    /* Type-89 shoulder blocks on Japanese frames */
    for rec in
        select vd.id from public.docs vd
          join public.docs md on md.collection = 'models' and md.id = vd.data->>'modelId'
         where vd.collection = 'variants'
           and md.data->>'originFactionId' in ('fac-ija', 'fac-guard', 'fac-japan')
           and md.id <> 'mdl-type81'
           and vd.id <> all(no_type89)
         order by vd.id
    loop
        if pg_temp.untsf_add_mounts(rec.id, '[{"code": "SHOULDER_L", "label": "Left shoulder block (Type-89 missile system)", "slots": ["shoulder_missile"], "maxWeight": "medium"},
                                              {"code": "SHOULDER_R", "label": "Right shoulder block (Type-89 missile system)", "slots": ["shoulder_missile"], "maxWeight": "medium"}]'::jsonb,
                                    array['BACK\_%']) then n_jp := n_jp + 1; end if;
    end loop;

    raise notice 'Mounts: % new items; F-15E created: %; ACTV pylons replaced: %; knee containers on % variants; Type-89 shoulder blocks on % Japanese variants.',
        n_items, n_new, n_actv, n_knee, n_jp;
end $$;
