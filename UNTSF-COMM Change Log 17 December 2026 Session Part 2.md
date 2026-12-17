# UNTSF-COMM Change Log: 17 December 2026 Session, Part 2

Dec 17, 2026

## Overview

This update adds **damage profiles** for both sides and makes the **tactical maps far larger**.

- **Called shots on the BETA:** eishi can aim at a BETA type's legs, eyes, forelimbs, head, tail or underside, on the Combat Console and on the tactical map. A called shot is harder to land but hits harder, and some locations **cripple** the target for its next attack.
- **TSF parts:** each part of a frame now takes its own share of a hit. A damaged or lost head, arm, leg, jump unit or torso costs the eishi to hit, or makes them easier to hit. Losing an arm puts the weapon in that hand out of action.
- **BETA aim:** on the console, Command Authority can send BETA attacks at one part of every frame.
- **Bigger maps:** up to 200 × 120 squares, with squares up to 500 m. There are battlefield-size presets up to a 25 × 15 km theatre, and two large random maps. There's also zoom, a per-map pace setting, a major grid, a scale bar, and BETA groups of up to 50,000.

The build number goes from `f52c8d1b30` (Part 1) to `a74e0f3c52`. There are **no new migrations**.

The zip covers both of today's updates since `e41b7c9a26`, so it's safe to apply even if Part 1 hasn't been applied yet. To deploy, copy it over the repository keeping your own `site/config.js`, then commit, push and hard-refresh.

## BETA damage profiles

On the console's **Attack** tab, each eishi has an **Aim** next to Attack and Move. There's also an **Everyone's aim** picker. On the map, an attack order has an **Aim** under the weapon. Leaving it on **Body** works as before.

| BETA | Location | To hit | Armour | Damage | Cripples |
| --- | --- | --- | --- | --- | --- |
| Soldier | Head | −10 | 0 | ×2 | |
| Tank | Head and jaws | −10 | 0 | ×2 | |
| Tank | Legs | −5 | 0 | ×1 | Legs |
| Grappler | Forelimbs | −5 | 8 | ×1 | Disarmed |
| Grappler | Head | −20 | 0 | ×1.5 | Staggered |
| Grappler | Hind legs | −10 | 0 | ×1 | Legs |
| Destroyer | Legs | −15 | 4 | ×1 | Legs |
| Destroyer | Underside and head | −25 | 0 | ×1.5 | Staggered |
| Laser | Eyes | −15 | 0 | ×1.5 | Blinded |
| Heavy Laser | Eye | −20 | 0 | ×1.5 | Blinded |
| Fort | Legs and joints | −15 | 6 | ×1 | Legs |
| Fort | Tail spike | −20 | 8 | ×1 | Disarmed |
| Fort | Underside | −25 | 0 | ×1.5 | Staggered |

The damage multiplier applies before armour, and the location's armour replaces the type's armour. A Destroyer's carapace is 18, so an assault cannon round doing 13 to the body does 27 to the legs and 46 to the underside. On the map, the Destroyer's soft rear and **Go for the weak point** still remove armour entirely, and they stack with a called shot.

**Crippling** lasts for the target's next BETA attack only:

| Effect | Combat Console (next BETA attack against that type) | Tactical map (that group's next BETA phase) |
| --- | --- | --- |
| Legs crippled | Everyone +10 to evade | Can't move or charge; attacks only frames already in reach |
| Blinded | Everyone +15 to evade for each hit, up to +45 | One laser shot fewer for each hit |
| Disarmed | Its hits do half damage | Its hits do half damage |
| Staggered | Everyone +15 to evade | Its attacks −15 |

- **On the console:** a notice in the Roll panel shows what's waiting, with a **Clear** button. It's also included in the numbers each eishi is given, and it clears after the BETA attack roll.
- **On the map:** the group's panel and tooltip show the effect, the suggested BETA phase is rewritten to match, and it clears at the end of the BETA phase.

## TSF damage profiles

**Share of a hit:** the head takes ×1.25, jump units ×1.2, the torso ×0.85 and legs ×0.9. Arms and everything else take ×1.

**Effects (at 50% or less, and at 0%)**

| Part | Damaged | Lost |
| --- | --- | --- |
| Head | −10 to hit (−5 in melee) | −25 to hit (−10 in melee), BETA +10 to hit you |
| Arm (the worse one) | −5 to hit | −10 to hit; the weapon in that hand is out of action |
| Each leg | BETA +5 to hit you | BETA +15 to hit you |
| Jump units (average) | BETA +5 to hit you | BETA +10 to hit you |
| Torso | −5 to hit, BETA +5 to hit you | Machine lost, as before |

These live in the combat engine, so the console, the tactical map and the Engagements page all agree. They show by name in every Why.

**BETA aim (console, BETA attack tab):** **BETA aim at** sends every hit to the legs, arms, torso, head or jump units. It costs nothing if that's where the type usually strikes, −10 if not, and −20 if the type hardly reaches there. On the map, BETA still hit where their type usually strikes.

## Bigger tactical maps

**Setup**
- The new **Battlefield** picker offers Skirmish (1.2 × 0.8 km), Company action (3 × 2 km), Battalion front (8 × 5 km), Regimental line (12 × 7.2 km), Theatre (25 × 15 km) and Custom.
- Width goes up to 200 squares, height up to 120, and squares come in 25, 50, 100, 250 or 500 m.
- **Defence line on a river (large, random):** a winding river with three broken bridges, a town with streets on the west bank, and woods and hills on both banks. About 8 × 5 km by default.
- **Hive approach wasteland (large, random):** craters, rocky ridges that block sight, ruined towns, and a hive monument on the eastern horizon with its drift entrances. About 10 × 6 km by default.
- BETA groups can number up to 50,000.

**Rules on big squares**
- **Turn length scales with the square.** On 100 m squares a turn covers twice the time, so the BETA, charges and eishi all move the same number of squares a turn as on 50 m squares.
- **Pace** (next to the zoom buttons) overrides the turn length, up to 20×, so a swarm 10 km out can arrive in a few turns.
- **Contact:** on squares wider than 75 m, frames in the same or the next square are in blade reach, so melee and BETA strikes still work.
- Paths and the distances in the BETA phase text use true distances.

**Drawing**
- Maps wider than 30 squares open with the whole field in view. **2×** and **4×** zoom in, centred on the selected token, and the view keeps its place when the page redraws.
- Tokens, coordinates and labels are drawn larger on big maps, and the coordinates thin out to every 2nd or 5th square.
- There's a brighter grid line every 10 squares, and a scale bar.
- The Discord map image is 1,400 px wide for big maps, with readable tokens, a thinned axis and the major grid. Water is now in the legend.

## Help and Discord

- The Combat Console help panel explains Aim, BETA aim, damaged frames, big battlefields, zoom and pace.
- There's a new combat guide post, `combat/discord/14_Called_Shots_and_Damage.md`, under 2,000 characters. Post 1's list is updated, and every post is renumbered "x/14".

## Changed files

| File | Change |
| --- | --- |
| `site/app.js` | Damage profiles, BETA aim, arm and hand link, big maps, zoom, pace, help text (plus everything from Part 1) |
| `site/index.html` | Styles for zoom, aim and crippling; build `a74e0f3c52` |
| `site/sw.js` | Build `a74e0f3c52` |
| `combat/discord/*.md` | New post 14, list updated, all renumbered /14 (12 and 13 are from Part 1) |
| `timeline/date-and-weather-week-12-18-march.json`, `timeline/date-and-weather-week-19-25-march.json` | Weather weeks from 16 and 17 December |
| `UNTSF-COMM Change Log 17 December 2026 Session.md` | Part 1 |
| `UNTSF-COMM Change Log 17 December 2026 Session Part 2.md` | This file |

## Tested

Tested in a browser against a stand-in database, with four eishi in Type-94s:

- Called shots on the console against Destroyer and Laser class:
  - The aim options and their numbers.
  - The to-hit penalty in the Why.
  - Location damage: 13 on the body, 27 on the legs, 46 on the underside; double on a Soldier's head.
  - Four eishi blinding a Laser group, with the next BETA attack getting the +45 cap and then clearing.
  - Everyone's aim.
- Crippling on the console:
  - Legs, staggered and disarmed together on a Destroyer attack.
  - Half damage when disarmed.
  - The notice and its Clear button.
  - The numbers given to players including the bonus.
- BETA aim:
  - The −20, −10 and no-penalty cases.
  - Hits landing on the chosen part.
- TSF parts:
  - A lost head and a damaged arm costing to hit.
  - Damaged legs making the eishi easier to hit.
  - The head taking more and the torso less.
  - A lost right arm putting the right-hand assault cannon out of action.
- Called shots on the map:
  - The Aim picker on attack orders.
  - A crippled Destroyer group held in place in the suggested BETA phase.
  - A blinded Laser group losing three shots.
  - The plan text rewritten to match.
  - Everything clearing at the end of the BETA phase.
- Big maps:
  - A regimental river line (120 × 72 squares of 100 m), with a 5,000-strong Soldier swarm and 120 Destroyers, drew in about 20 ms.
  - Adjacent squares counting as blade reach.
  - Moves of the right number of squares.
  - 4× zoom keeping its place after a redraw.
  - The 1,400 px Discord image.
- Other maps:
  - The wasteland at its own size and at Theatre size (250 m squares, five times the pace).
  - Urban ruins at Company size.
  - K-12 unchanged.
- The earlier console, support, simulated eishi, help, application and XP tests still pass.

There were no page errors.
