# Campaign Timeline

*GM copy. Keep this file out of `site/`: everything outside `site/` stays private.*

This file is the campaign clock. It records where the server is right now, every dated event in order, what players can see, and what's still to be revealed. `Campaign Story.md` holds the full write-ups, and this file holds the dates and status. The player-facing version is posted to Discord from `timeline/discord/`.

---

## The clock

| | |
| --- | --- |
| **Server is playing** | Exercise FIRST LIGHT, 5 March 2012 (lead-up) |
| **FIRST LIGHT stage** | Stage 1 open *(update this as stages close)* |
| **Campaign opens** | 01:52 JST, 14 March 2012, San'in line km 252, west of Yonago |
| **App campaign date** | 2012-03-05 (set by the FIRST LIGHT operation file). The Date and Weather page offers to advance it when a later card is made current |
| **Next scheduled** | Exercise EMBER BLADE, 19 March 2012 |

**How the clock moves.** FIRST LIGHT is played as the lead-up to the campaign. When its Stage 5 closes:
1. Set the app's campaign date to **2012-03-14** (*System Administration → Settings*, or a merge import of `{"settings":{"campaign":{"date":"2012-03-14"}}}`).
2. Update the clock table above and post 4 on Discord (mark FIRST LIGHT complete).
3. Post the opener (Discord post 5 is the lead-in to it).

---

## Date and weather log

The live version is the **Date and Weather** page in UNTSF-COMM: write a card there, make it current, and post or update it on Discord from the same page (`timeline/date-and-weather-cards.json` loads the first two cards). Log each card here too, so the record stays with the repo. The Markdown cards in `timeline/discord/date-and-weather/` are a fallback for posting by hand. Keep it to the season: early March is 3–10°C on the Kanto coast and colder and wetter on the San'in coast, with north-westerly winds off the Sea of Japan.

| Date | Time (JST) | Place | Weather | Temp | Wind | Visibility | Sun | Moon | Posted |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Mon 5 Mar 2012 | 08:00 | UN Yokohama Base | Rain, easing late afternoon; low cloud | 6°C (3–9) | NE 20, gusts 35 | 5 km | 06:06 / 17:41 | Waxing gibbous | ⬜ |
| Wed 14 Mar 2012 | 01:52 | San'in line km 252, west of Yonago | Overcast, drizzle, mist in cuttings; sea 2 m | 3°C (feels −2) | NW 25, gusts 40 | 4 km, <1 km in mist | 06:19 / 18:14 | Waning, just past half | ⬜ |
| Mon 19 Mar 2012 | | UN Yokohama Base (EMBER BLADE) | | | | | | | ⬜ |

---

## Exercise FIRST LIGHT tracker

*5 March 2012 · JIVES Simulator Bay 3, UN Yokohama Base · Evaluator Capt. Tōdō Akari · Command post HEARTH · Files in `operations/first-light/`*

| Stage | What it is | Status | Window opened | Window closes | Notes |
| --- | --- | --- | --- | --- | --- |
| Briefing | Operation post | ✅ Done | | | |
| 0 | Cockpit and comms check (LANTERN LIT) | ✅ Done | | | |
| 1 | Low-level transit, 18 km below the 50 m laser ceiling | ▶️ Open | | | |
| 2 | Urban mobility course, 3 km collapsed city | ⬜ | | | |
| 3 | Element manoeuvre, two-ship lead changeover (jump-unit fault) | ⬜ | | | GM: fault is scripted, keep it off player posts |
| 4 | Evasion under fire, 2 km to ECHO, two turns | ⬜ | | | Turn 2: SHADOW, Destroyer and Grappler from the treeline |
| 5 | Debrief, results, Award XP, trial verdict | ⬜ | | | Award XP once; conclude the trial; adopt doctrine if earned |

Each window is 48 hours. Fill in the real dates as you open and close stages.

---

## Dated events

**Visibility:** *Public* is in the player timeline. *GM* stays here until you choose to reveal it.

### Background

| Date | Event | Visibility |
| --- | --- | --- |
| 1999 | Operation Lucifer. G-bombs destroy the Yokohama Hive (H22) | Public |
| 25 Dec 2001 | Operation H21. Sadogashima Hive destroyed | Public |
| 31 Dec 2001 | Operation Sakura. Original Hive (H1) destroyed. Canon ends here | Public |
| 2002 | BETA withdraw into Russia; a Reactor begins growing in the southern Urals | Public |
| 2003 | Kyoto returned to the Imperial Court; Unified Front pushes into China | Public |
| 2004 | Cheorwon Hive (H20) falls; the Successor confirmed | Public |
| 2005 | Normandy landings; BETA fall back to Germany's western border | Public |
| 2006 | Alternative V shelved, 9–6; BETA strike east into China | Public |
| 2007 | Beijing falls a second time | Public |
| 2008 | Unified Front reduced to Taiwan, the Fujian coast and Shandong | Public |
| 2009 | Lyon Hive destroyed | Public |
| 2010 | Reconstruction Compact; European and Russian hives go quiet | Public |
| 9–11 Feb 2011 | The Silence begins | Public |
| May 2011 | Operation Rassvet: Soviet landing at Magadan, push to the Amur | Public |
| Sep 2011 | Volkova patrol finds H19 sealed and humming | Public |
| 25 Sep 2011 | Siberian Front reports H19 "inactive and approachable" and leaves out Volkova's warning | **GM** |
| 4–5 Nov 2011 | The Silence ends; the Starving War begins | Public |

### 2012

| Date (JST) | Event | Visibility | Source |
| --- | --- | --- | --- |
| Jan | Lantern Battalion stands up at UN Yokohama Base | Public | Lore |
| 15 Jan | Kagaribi Squadron forms under Capt. Tōdō Akari | Public | *The Lantern* No. 8 |
| Jan–Feb | Frames arrive; two HX-41s for field evaluation | Public | *The Lantern* No. 8 |
| Jan | Two HX-41 propulsion faults ("integration findings") | **GM** until players dig | Hanazono memo |
| 3 Mar | Soviet assault on H19 begins (D+0) | Public | J2 assessment |
| 5 Mar | **Exercise FIRST LIGHT** | Public | `operations/first-light/` |
| 5 Mar | UNWS wrongly reports the San'in line reopened | Public | UNWS 12 Mar |
| 5 Mar | Kolyma road cut again (D+2) | Public | J2 assessment |
| 6 Mar | H19: BETA surface 10–30 km behind both Soviet axes from 04:00 (D+3) | Public | J2 assessment |
| 7 Mar | Soviet TSF regiments merged; withdrawal begins (D+4) | GM | J2 assessment |
| 8 Mar | Survivors back on the Amur Positions; Soviets declare ~30% losses | Public | J2 assessment |
| 9 Mar | San'in track km 214–231 relaid | Public | Ops log |
| 10 Mar | *The Lantern* No. 8 published | Public | Bulletin |
| 10 Mar | Casualty flights through Anadyr to Nome peak | Public | J2 assessment |
| 12 Mar | UNWS edition, with the San'in correction | Public | UNWS |
| 13 Mar 23:40 | Lantern Train passes Yonago, westbound | Public | Ops log |
| 14 Mar 00:15 | Kagaribi at 30 minutes' notice | Public | Ops log |
| 14 Mar 01:02 | *Kiyonami* seabed sonar contact, 6 km offshore | Public | Ops log |
| 14 Mar 01:47–01:49 | Seismic sensors 31–38 go quiet, then pulse | Public | Ops log |
| 14 Mar 01:51 | Train halted at km 252 | Public | Ops log |
| **14 Mar 01:52** | **Readiness one. Campaign opens** | Public | Ops log |
| 14 Mar | Amur Positions hold; Soviet offensive suspended (D+11) | GM | J2 assessment |
| 15 Mar 03:00 | J2 assessment UNGS/J2/FE/2012-0317 issued (141800Z): ~60% Soviet losses | **GM** until released | `intelligence/2012-03-14 Rassvet H19 assessment/` |
| 19 Mar | **Exercise EMBER BLADE** (scheduled) | Public | `operations/ember-blade/` |
| Apr | Soviet request to the UN for frames, ordnance and spares (expected) | GM | J2 assessment |

---

## Reveal queue

Things players don't know yet, and what would bring them out.

| Item | Trigger to reveal |
| --- | --- |
| J2 assessment: ~60% Soviet losses, not 30% | Issued 15 Mar 03:00 JST. Release after the opener, through command channels |
| The San'in link: Amur emergence looks like the San'in undermining | Players connect the seismic pattern at km 252 to H19, or J2 R-4 is tasked |
| J2 R-4: Lantern to compare Soviet D+3 data logs with San'in seismic records | Natural follow-up to the opener |
| Volkova's warning was cut from the September report | Contact with Volkova, or a Soviet liaison |
| HX-41 faults and the Hanazono data clause | Chief engineer refuses to certify 002 again, or a US observer asks for data |

---

## Updating this file

- When a FIRST LIGHT stage closes, update the tracker and the clock, then edit Discord post 4.
- When the clock moves, update the clock table, add the new events, and edit posts 1 and 6.
- When something moves from GM to Public, change its visibility and add it to the player timeline posts.
- Every new event also gets a write-up in `Campaign Story.md` if it changes what's true in the setting.
