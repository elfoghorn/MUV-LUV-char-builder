# UNTSF-COMM Change Log: 10 December 2026 Session

Dec 10, 2026

## Overview

This session added a **tactical map** to the Combat Console, plus fuller BETA attacks and a wild card builder for custom actions. The build number is now `5fcbb8336e`. No database migration is needed: the map is stored inside each console session.

**To deploy:**

1. Copy the zip's contents over your repository, keeping your own `site/config.js`.
2. Commit and push. Cloudflare rebuilds the site.
3. Hard-refresh with Ctrl + Shift + R. On a phone, close the app fully and reopen it.
4. For EMBER BLADE: load `operations/ember-blade/ember-blade-operation.json` again with **Restore from backup → Update only the fields in this file**. That adds the K-12 map to the session and corrects the briefing's roll line. Do it before the exercise starts, because the file also resets the session's roster and rounds to empty.

## Change log

| # | Change | What it does | Files |
| --- | --- | --- | --- |
| 1 | Tactical map engine | Grid terrain (open, rubble, cover, walls, tunnel, water), range bands from distance, line of sight, cover, facing (front, flank, rear), ground movement around walls, and ready-made maps (blank, JIVES K-12 Atsugi Logistics Yard, random urban ruins, open ground). | `site/app.js` (`TacMap`) |
| 2 | Map on the Combat Console | A **Tactical map** panel across the top of each session: lay out a map, paint terrain, add BETA groups and markers, then select and move tokens. It has a side panel per token (facing, jump or land, pins, latched Tank class, reserve, stun) and works on phones (the map scrolls sideways). | `site/app.js`, `site/index.html` |
| 3 | Orders and turn phases | Each turn has four phases: Orders, Eishi actions, BETA phase, Share. The Orders table sets each eishi to attack (target and weapon), evade, break free, hold, or a wild card, and shows the number they need with **Why**. **Copy turn call** puts every eishi's target number in a Discord post. Own rolls and RP bonuses from the roster count here too. | `site/app.js` |
| 4 | Eishi actions on the map | Hit chances come from the same CombatEngine, adjusted by the map: range from distance, no gun shot without line of sight, cover −10, flank +5, rear +15, firing from the air +5. A Destroyer has no armour from the rear, nor from the flank after it charges. Pins (−20) and latched Tank class (−5 each) count. Damage and kills go onto the BETA group's token, and destroyed groups leave the map. | `site/app.js` |
| 5 | BETA phase | The console suggests what each BETA group does by type. Soldier and Tank classes swarm the nearest frame on the ground. Grapplers close in, and a hit that beats evasion by 20 or more pins the frame. Destroyers charge up to 400 m in a straight line (+15 to hit, 1.5× damage) and leave their rear open. Laser classes fire at anything they can see, frames in the air first (+20). Tank class hits latch on and bite every phase, even in the air. Command Authority can untick a group, change targets and counts, or move it and use **Suggest again**, then rolls it against each eishi's evasion. | `site/app.js` |
| 6 | Wild card builder | For actions no rule covers: name it, pick 1–3 attributes and a machine statistic, set the difficulty and GM modifier, choose a target, and fill in what Excellent, Success, Marginal and Fail each do (damage to the target, a stun that costs the group its next BETA phase, and the cost to the eishi's own machine). The target number and its breakdown appear as it's built. Five ready-made actions are included, and new ones can be saved to the library. | `site/app.js`, `site/index.html` |
| 7 | Map in every round | Each map phase is saved as an ordinary console round. Its image has the BETA's moves and the map drawn under the results, the text version lists the moves, and the round on the page shows the map as it was after that phase. **Copy map** and **PNG** share the current map on its own. | `site/app.js` |
| 8 | How combat works | A help panel on the map explaining each turn, what the map changes, jumping, BETA habits, pins and latching. | `site/app.js` |
| 9 | Sim-kill from the map | In a graded exercise stage, an eishi whose machine was lost in the map fight is graded as a sim-kill instead of being left out. | `site/app.js` |
| 10 | New outcome icons | Discord text has icons for Evading 💨, Holding ⏸️, Partial ⚠️ and Broke free ✅. | `site/app.js` |
| 11 | EMBER BLADE set-ups | One-click set-ups on the K-12 map for each EMBER BLADE stage: blade lanes with twelve targets; the tunnel with a second wave in reserve; a Grappler duel for each eishi; and a Destroyer for each element. | `site/app.js` |
| 12 | EMBER BLADE files | The session carries the K-12 map. The briefing's roll line now says roll the number or higher, matching the console. The GM pack has map steps for every stage, a players' explainer post, and an updated quick reference. | `operations/ember-blade/*` |
| 13 | Operations README | How to put a map in a future operation's session. | `operations/README.md` |
