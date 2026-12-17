# UNTSF-COMM Change Log: 17 December 2026 Session

Dec 17, 2026

## Overview

This session gives the Combat Console a proper way to roll for everyone who isn't a player's eishi:

- **Simulated eishi** are NPC friendlies in stock frames. They live in a reusable library, can be added to any session, and the console rolls their dice automatically.
- **Support staff** (Command Post Controllers, officers, crew chiefs, signals, medics, intelligence) roll their own support actions each round instead of being rolled as pilots with no ratings.
- **Support assets** (artillery, rockets, naval gunfire, ship missiles, tanks, infantry and gunships) fly fire missions, suppress the BETA, or lay an anti-laser barrage.

Support and assets roll first in a round, and what they give lands on that same round's eishi rolls.

The build number goes from `e41b7c9a26` to `f52c8d1b30`. There are **no new migrations**: simulated eishi and asset templates are stored in the console library, which Command Authority can already save.

**To deploy:**

1. Copy the zip's contents over your repository, keeping your own `site/config.js`.
2. Commit and push. Cloudflare rebuilds the site.
3. Hard-refresh with Ctrl + Shift + R. On a phone, close the app fully and reopen it.
4. Optionally, post the two new combat guide posts (12 and 13) in the Discord thread, and edit post 1's list. The "x/11" labels in posts 2 to 11 are now "x/13".

## Simulated eishi

| What | How it works |
| --- | --- |
| Making one | **Add a simulated eishi → New simulated eishi…** or **Simulated eishi library → New simulated eishi**: callsign, optional name and unit, experience bracket, frame. Ratings roll the same way as a player character's (the bracket's base + dice, capped at 70) and can be rolled again or typed in. |
| A flight of four | **Make a flight of four** builds a veteran lead and three blooded wingmen in a Type-94 (if the catalogue has one), saves them to the library and adds them to the session. |
| The frame | The chosen variant with its factory loadout. Its numbers are worked out with the same model as a real TSF, so attacks, defence and damage use real weapons and armour. |
| In the session | They roll like players: same actions, action points, dice averaging, damage and outcomes. Nobody enters rolls for them, so the console rolls their dice. Their name line says "Simulated · *bracket*" when no name was given. |
| Where they don't appear | Personnel lists, the order of battle, the hangar, the TSF directory, analytics and backups. They're kept out of every list in the app and only exist inside the console. |
| XP | Never awarded. The exercise award skips them, and any XP award to a simulated eishi does nothing. |
| The library | Saved with the console library and reusable in any session. Command Authority can edit or delete them. |

## Support staff

Support staff added to the roster get support controls instead of the Attack and Move pickers. Each has a support **skill** (55 unless changed for the session) and rolls a d100 against it, with **+10** when the action suits their trade (marked ★) and **−10** when it doesn't. A margin of 20 or more, or a roll of 96+, is **excellent**; 1–5 is a fumble.

| Action | Suits | Effect |
| --- | --- | --- |
| Direct the flight | Command Post Controller, command officer, operations officer, signals | Whole flight +10 (excellent +15), or one eishi +20 (excellent +25), on every roll type; +2 initiative (excellent +3). A fumble gives −5. |
| Target intelligence | Intelligence, signals, Command Post Controller | Attacks: everyone +15 to hit (excellent +20). BETA attacks: everyone +10 to evade (excellent +15). |
| Field repair | Crew chief, mechanic, engineer | One machine's worst damaged part +15% (excellent +25%) before the round is rolled. A lost machine or destroyed part can't be fixed. |
| Medical watch | Medic | One eishi +10 (excellent +15). |

- Their own d100s go in their rolls box like anyone else's. The numbers line shows "d100 35+ (direct the flight)" and so on.
- Everything they give shows in each eishi's **Why** as "Support: *name* (*action*)".
- The roll call adds one line saying who supports first. The roster header and the Roll button count them separately, for example "8 eishi + 2 support".

## Support assets

There's a new **Support assets** panel above the rounds. Add an asset from the library or make a new one from a type, then edit its crew quality, rounds, damage, blast and number of missions:

| Type | Kind | Quality | Rounds | Damage | Blast | Missions | AL rounds |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Artillery battery (155 mm) | Indirect | 60 | 6 | 60 | 10 | 6 | Yes |
| Rocket battery (MLRS) | Indirect | 55 | 12 | 35 | 8 | 3 | Yes |
| Naval gunfire (127 mm) | Indirect | 65 | 8 | 55 | 8 | 10 | Yes |
| Ship-launched missiles | Missile | 70 | 8 | 90 | 20 | 2 | No |
| Tank platoon (Type-90) | Direct | 60 | 4 | 70 | 0 | 8 | No |
| Mechanised infantry | Direct | 50 | 6 | 15 | 0 | 8 | No |
| Attack helicopters (AH-1S) | Aircraft | 60 | 8 | 30 | 5 | 4 | No |

**Missions**

| Mission | Rolls with | Effect |
| --- | --- | --- |
| Fire mission | Attack and damage | One d100 against crew quality. On a success every round lands: damage after the BETA's armour, plus blast. Kills are counted like eishi fire. |
| Suppress the BETA | BETA attack | Everyone +10 to evade (excellent +15). |
| Anti-laser barrage | Attack or BETA attack | A heavy-metal cloud for the next 2 rounds (3 on an excellent roll). The asset then goes back to holding. |

**Modifiers**

- **Laser interception:** −40 against shells and rockets, −50 against missiles, while Laser class are the enemy and there's no cloud.
- **Heavy-metal cloud:** lasers can't intercept and are −30 to hit everyone. It shows as "Heavy-metal cloud" in each Why and counts down each attack or BETA attack round. **Clear it** ends it early.
- **Danger close:** −15 for indirect fire and missiles at blade or close range. A fumble lands among friendly positions, and the GM decides who's caught.
- **Aircraft** can't fly while Laser class are in sight unless the cloud is up.
- **Direct fire** can't reach extreme range and is −10 at long range.
- Each mission uses one of the asset's missions. **Restock** fills them back up, and an asset with none left says so instead of rolling.

## Help and Discord

- The Combat Console's help panel explains simulated eishi and support staff under **Eishi**, and has a new **Support assets** section.
- There are two new combat guide posts, `combat/discord/12_Support_Staff.md` and `combat/discord/13_Artillery_and_Friendly_Forces.md`, both under Discord's 2,000-character limit. Post 1's list is updated, and posts 2 to 11 are renumbered "x/13".
- `timeline/date-and-weather-week-12-18-march.json` (the week of 12 to 18 March, from the last session) is included, since it wasn't in the repository yet.

## Changed files

| File | Change |
| --- | --- |
| `site/app.js` | Simulated eishi, support staff, support assets, console help text |
| `site/index.html` | Support assets styles; build `f52c8d1b30` |
| `site/sw.js` | Build `f52c8d1b30` |
| `combat/discord/1_How_Combat_Works.md` to `11_…` | List updated, renumbered to /13 |
| `combat/discord/12_Support_Staff.md` | New |
| `combat/discord/13_Artillery_and_Friendly_Forces.md` | New |
| `timeline/date-and-weather-week-12-18-march.json` | New (from 16 December) |
| `UNTSF-COMM Change Log 17 December 2026 Session.md` | This file |

## Tested

Tested in a browser against a stand-in database, with four eishi in Type-94s, a Command Post Controller and a crew chief, on desktop and phone sizes:

- Making a flight of four simulated eishi. Their frames' numbers were worked out, they joined the session, they stayed out of personnel and TSF lists, and they rolled attacks with real weapon damage.
- Swept all 48 pages with the simulated eishi in the library. They appeared only in the console and in the live battle feed for the session.
- An XP award to a simulated eishi changed nothing.
- Direct the flight to everyone (excellent +15 and a −5 fumble) showing as Support on every eishi's roll. Field repair restoring a damaged arm. The support numbers line and the roll call line.
- An artillery fire mission against Soldier class: 6 rounds, 420 damage, 70 kills.
- An anti-laser barrage against Laser class: the cloud laid, the battery going back to holding, and the next BETA attack showing "Heavy-metal cloud" on every eishi and counting down.
- The roster header and Roll button showing "8 eishi + 2 support".
- The assets panel at phone width with no sideways scrolling.
- The earlier console, action, help and application tests still pass.

There were no page errors.
