-- =====================================================================
-- UNTSF-COMM: missile pylons.
--   Both back mounts (BACK_L and BACK_R, "mount pylon" or "mount arm")
--   on every variant take a new mount type, "missile", and missile
--   containers and rocket pods fit it. A missile fits either pylon even
--   where the pylon takes no heavy weapons or is capped at medium weight:
--   the caps from 20261107000006_mount_limits.sql still apply to heavy
--   cannons and everything else. A GM can untick "Missile launcher" on a
--   variant's mount to take it away again (stealth frames, say).
--
--   Launchers given the missile type (missiles and rocket pods; bombs are
--   left as heavy weapons):
--     EQ-0008  MMC-4 Missile Container
--     EQ-0077  SD-12 Loitering Strike Swarm
--     EQ-1007  Type-96 Missile Container
--     EQ-1008  Type-92 Multipurpose Launcher
--     EQ-1054  AGM-114T Missile Pod
--     EQ-1055  MGM-140 Strike Container
--     EQ-1056  M-270 Rocket Pod
--     EQ-1058  A-6 Torpedo Launcher
--     EQ-1059  A-12 Heavy Missile Battery
--     EQ-1096  Kh-38T Missile Container
--     EQ-1097  BM-27T Rocket Pod
--     EQ-1146  MICA-T Missile Container
--     EQ-1162  Rb 99T Missile Container
--     EQ-1186  PHL-03T Rocket Pod
--     EQ-1226  Brimstone-T Missile Container
--     EQ-1229  Aspide-T Missile Container
--     EQ-1233  Sky Sword-T Missile Container
--     EQ-1237  HJ-12T Missile Container
--     EQ-1278  AGM-65 Maverick (cluster)
--     EQ-1279  AIM-120 AMRAAM
--     EQ-1284  AGM-154A Joint Standoff Weapon
--     EQ-1285  AGM-158A JASSM
--     EQ-1286  AGM-27 Paveway III
--     EQ-1287  Hydra-70 Rocket Pods
--     EQ-1288  AGR-20A APKWS
--     EQ-1289  BRU-51 Enclosed Weapons Pod
--     EQ-1295  UB-16-57 Rocket Pod
--     EQ-1296  UB-32 Rocket Pod
--     EQ-1297  B-8 Rocket Pod
--     EQ-1298  B-13L Rocket Pod
--     EQ-1301  R-33 Missile Battery
--     EQ-1302  Type 99 Air-to-Air Missile
--
--   Safe to run twice. Approved configurations keep their frozen statistics.
-- =====================================================================

-- 1. The mount type, so it shows in Equipment Management and the variant editor.
update public.docs
set data = jsonb_set(data, '{items}', (data -> 'items') || '[{"code": "missile", "name": "Missile launcher"}]'::jsonb)
where collection = 'vocab' and id = 'slot_types'
  and jsonb_typeof(data -> 'items') = 'array'
  and not exists (select 1 from jsonb_array_elements(data -> 'items') x where x ->> 'code' = 'missile');

-- 2. Both pylons on every variant take missiles.
update public.docs v
set data = jsonb_set(v.data, '{hardpoints}', (
    select jsonb_agg(
             case when h ->> 'code' in ('BACK_L', 'BACK_R') and jsonb_typeof(h -> 'slots') = 'array' and not (h -> 'slots' ? 'missile')
                  then jsonb_set(h, '{slots}', (h -> 'slots') || '["missile"]'::jsonb)
                  else h end
             order by o)
    from jsonb_array_elements(v.data -> 'hardpoints') with ordinality e(h, o)))
where v.collection = 'variants'
  and jsonb_typeof(v.data -> 'hardpoints') = 'array'
  and exists (select 1 from jsonb_array_elements(v.data -> 'hardpoints') h
              where h ->> 'code' in ('BACK_L', 'BACK_R') and jsonb_typeof(h -> 'slots') = 'array' and not (h -> 'slots' ? 'missile'));

-- 3. Missile containers and rocket pods fit the missile mount (and still fit heavy mounts and hands as before).
update public.docs
set data = jsonb_set(data, '{slots}', (data -> 'slots') || '["missile"]'::jsonb)
where collection = 'equipment'
  and jsonb_typeof(data -> 'slots') = 'array'
  and not (data -> 'slots' ? 'missile')
  and id in (
        'eq-mmc4',
        'eq-strikeswarm',
        'eq-x-type-96-missile-container',
        'eq-x-type-92-multipurpose-launcher',
        'eq-x-agm-114t-missile-pod',
        'eq-x-mgm-140-strike-container',
        'eq-x-m-270-rocket-pod',
        'eq-x-a-6-torpedo-launcher',
        'eq-x-a-12-heavy-missile-battery',
        'eq-x-kh-38t-missile-container',
        'eq-x-bm-27t-rocket-pod',
        'eq-x-mica-t-missile-container',
        'eq-x-rb-99t-missile-container',
        'eq-x-phl-03t-rocket-pod',
        'eq-x-brimstone-t-missile-container',
        'eq-x-aspide-t-missile-container',
        'eq-x-sky-sword-t-missile-container',
        'eq-x-hj-12t-missile-container',
        'eq-agm65',
        'eq-aim120',
        'eq-agm154',
        'eq-agm158',
        'eq-agm27',
        'eq-hydra70',
        'eq-apkws',
        'eq-bru51',
        'eq-ub16',
        'eq-ub32',
        'eq-b8',
        'eq-b13l',
        'eq-r33',
        'eq-type99-aam');

do $$
declare n_var integer; n_eq integer;
begin
    select count(*) into n_var from public.docs v, jsonb_array_elements(v.data -> 'hardpoints') h
     where v.collection = 'variants' and jsonb_typeof(v.data -> 'hardpoints') = 'array' and h ->> 'code' in ('BACK_L', 'BACK_R') and h -> 'slots' ? 'missile';
    select count(*) into n_eq from public.docs where collection = 'equipment' and data -> 'slots' ? 'missile';
    raise notice 'Missile pylons: % back mounts take missiles; % launchers fit them.', n_var, n_eq;
end $$;
