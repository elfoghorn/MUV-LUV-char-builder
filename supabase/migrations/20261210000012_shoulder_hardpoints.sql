-- =====================================================================
-- UNTSF-COMM: shoulder missile hardpoints.
--   Back mounts (BACK_L / BACK_R, the Mount Pylons) stay as they are:
--   secondary arms on the back that carry a gun, a halberd or a missile
--   container. The shoulder hardpoints added here are a separate pair of
--   mounts on top of the shoulder blocks that take missile launchers only,
--   so a frame can carry its pylon weapons and shoulder missiles together.
--
--   Which frames get them follows the Muv-Luv wiki:
--     F-14A, F-14D, F-14E   AIM-54 Phoenix hardpoints on the shoulder blocks
--                           (factory fit: AIM-54 Phoenix Launcher, added here).
--     F-14G                 Hardpoints kept on the rebuild, left empty.
--     F-14Ex                None: its shoulder hardpoints were replaced by
--                           auxiliary thrusters.
--     F-14AN3               None: the Mindseeker reportedly dropped the Phoenix.
--     MiG-31, MiG-31SM      The Phoenix mount, licence-built (factory fit: R-33).
--     MiG-25                The same mount capability, left empty.
--     F-35 (all five)       The large shoulder-armour hardpoint (also a side
--                           thruster) that carries missile containers.
--   Attackers (A-6, Type-81, A-10, A-12) already have shoulder mounts and
--   are not changed.
--
--   Adds one catalogue item: EQ-1321 AIM-54 Phoenix Launcher (F-14 only).
--   Only adds what's missing; never changes a mount or item that exists.
--   Safe to run twice. Approved configurations keep their frozen statistics;
--   machines' saved loadouts are not touched (the factory fit applies to new
--   machines and factory resets).
-- =====================================================================

do $$
declare
    spec    constant jsonb := '{"equipment": [{"id": "eq-aim54", "code": "EQ-1321", "name": "AIM-54 Phoenix Launcher", "category": "heavy_weapon", "manufacturerId": "mfr-grunnan", "rating": 68, "weight": "heavy", "availability": "standard", "origin": "canon", "publishStatus": "published", "slots": ["missile"], "description": "The F-14 Tomcat''s trademark long-range missile system, carried on hardpoints on its shoulder blocks. GPS-guided missiles that fly nap-of-the-earth and drop cluster warheads on a BETA advance, as a first strike or in close support (Muv-Luv wiki: Missile Container, F-14 Tomcat). Six missiles; the Soviet R-33 is its licence-built cousin.", "weapon": {"range": "long", "damage": 44, "accuracy": 2, "fireRate": 1, "magazine": 6, "reload": "2 actions", "special": "Area: hits up to two adjacent targets. Guided: flies NOE under the laser threat"}, "modifiers": [{"stat": "tsf.firepower", "value": 5}, {"stat": "tsf.mobility", "value": -3}], "engine": null, "compat": [{"effect": "allow", "type": "model", "targetId": "mdl-f14", "match": null, "reason": "RESTRICTED: F-14 Tomcat only."}], "unlock": [], "levels": [], "duplicatedFrom": null}], "byVariant": {"var-f14-a": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}], "var-f14-d": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}], "var-f14-e": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-aim54"}], "var-f14-g": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy"}], "var-mig31-std": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-r33"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-r33"}], "var-mig31-sm": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-r33"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy", "factory": "eq-r33"}], "var-mig25-std": [{"code": "SHOULDER_L", "label": "Left shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder missile hardpoint", "slots": ["missile"], "maxWeight": "heavy"}], "var-f35-3f": [{"code": "SHOULDER_L", "label": "Left shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}], "var-f35-a": [{"code": "SHOULDER_L", "label": "Left shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}], "var-f35-b": [{"code": "SHOULDER_L", "label": "Left shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}], "var-f35-c": [{"code": "SHOULDER_L", "label": "Left shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}], "var-f35-ex": [{"code": "SHOULDER_L", "label": "Left shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}, {"code": "SHOULDER_R", "label": "Right shoulder hardpoint (side thruster)", "slots": ["missile"], "maxWeight": "heavy"}]}}'::jsonb;
    item    jsonb;
    m       jsonb;
    rec     record;
    hps     jsonb;
    dl      jsonb;
    wants   jsonb;
    adds    jsonb;
    at      integer;
    touched boolean;
    n_items integer := 0;
    n_vars  integer := 0;
begin
    for item in select * from jsonb_array_elements(spec->'equipment') loop
        insert into public.docs (collection, id, data) values ('equipment', item->>'id', item) on conflict (collection, id) do nothing;
        if found then n_items := n_items + 1; end if;
    end loop;

    for rec in select id, data from public.docs where collection = 'variants' and spec->'byVariant' ? id loop
        wants := spec->'byVariant'->rec.id;
        hps := coalesce(rec.data->'hardpoints', '[]'::jsonb);
        if jsonb_typeof(hps) <> 'array' then continue; end if;
        dl := coalesce(rec.data->'defaultLoadout', '{}'::jsonb);
        if jsonb_typeof(dl) <> 'object' then dl := '{}'::jsonb; end if;
        touched := false;
        adds := '[]'::jsonb;
        for m in select * from jsonb_array_elements(wants) loop
            if exists (select 1 from jsonb_array_elements(hps) h where h->>'code' = m->>'code') then continue; end if;
            adds := adds || jsonb_build_array(m - 'factory');
            if m ? 'factory' and not (dl ? (m->>'code')) then dl := dl || jsonb_build_object(m->>'code', m->>'factory'); end if;
            touched := true;
        end loop;
        if touched then
            /* in the mount list (and so the numbering on the sheet), straight after the back pylons */
            select coalesce(max(o), jsonb_array_length(hps)) into at from jsonb_array_elements(hps) with ordinality e(h, o) where h->>'code' like 'BACK\_%';
            hps := (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o) where o <= at)
                || adds
                || (select coalesce(jsonb_agg(h order by o), '[]'::jsonb) from jsonb_array_elements(hps) with ordinality e(h, o) where o > at);
            update public.docs set data = jsonb_set(jsonb_set(data, '{hardpoints}', hps), '{defaultLoadout}', dl)
             where collection = 'variants' and id = rec.id;
            n_vars := n_vars + 1;
        end if;
    end loop;

    raise notice 'Shoulder hardpoints: added to % variants; % new catalogue items.', n_vars, n_items;
end $$;
