# UNTSF-COMM Change Log: 17 December 2026 Session, Part 3

Dec 17, 2026

## Overview

Damage to a TSF's parts now **lowers the machine's statistics**. A lost leg cuts mobility and handling, a lost head cuts accuracy, and so on. Those lowered statistics carry through to everything in combat: hitting, evading, damage dealt and taken, ejection odds and how far the frame moves on the tactical map. With the jump units out, a frame can't jump.

This replaces the flat to-hit and evade modifiers for damaged parts from Part 2. Each part's share of a hit (head ×1.25 and so on) and the hand weapon going with its arm are unchanged.

The build number goes from `a74e0f3c52` (Part 2) to `b85f1a4d63`. There are **no new migrations**. The zip again covers everything since `e41b7c9a26` (Parts 1 to 3).

## The statistic changes

A part at **50% or less** is damaged; at **0%** it's lost. Each leg and each arm counts on its own, so two lost legs cost twice. Jump units use their average, and statistics never drop below 1.

| Part | Damaged | Lost |
| --- | --- | --- |
| Head | Accuracy −20, handling −5 | Accuracy −40, handling −15 |
| Each arm | Accuracy −10, firepower −5, handling −5 | Accuracy −20, firepower −15, handling −10; the weapon in that hand is out of action |
| Each leg | Mobility −15, handling −5 | Mobility −40, handling −20 |
| Jump units | Mobility −10, handling −5 | Mobility −30, handling −10; **can't jump** |
| Torso | Defence −15, durability −20, accuracy −5 | Machine lost (as before) |

**What each statistic changes in combat**

| Statistic | Combat effect |
| --- | --- |
| Accuracy | To hit (half the drop: accuracy −40 is −20 to hit) |
| Mobility and handling | Evasion (their average, ×0.4) and ground movement on the tactical map |
| Firepower | Damage per hit |
| Defence | Damage taken |
| Durability | Ejection chance (a quarter of the drop) |

For example, one lost leg makes the frame about 12 easier to hit. A damaged head is −10 to hit, and a lost head −20.

**Where it shows**

- **Condition column on the console roster:** the changed statistics (for example "Mobility 82 → 12, Accuracy 76 → 41 · can't jump").
- **Eishi panel on the tactical map:** the same, with the parts responsible.
- **Every Why:** "TSF accuracy" and "Machine evasion" show the undamaged value, followed by a "Machine damage" line with the statistics and the parts responsible.
- **Jumping:** pressing Jump with the jump units out says the frame can't jump.

**Where it applies**

- It works the same on the Combat Console, the tactical map and the Engagements page, including the automatic engagement rounds. Undamaged statistics are kept alongside, so working them out again never stacks.
- **Checks and manoeuvres** keep using the undamaged statistics, because they already have their own penalty for wear on the parts each skill leans on. Damage isn't counted twice there.

## Help and Discord

- The Combat Console help panel's "Damaged frames" note now explains the statistic changes.
- The "Your own frame" section of `combat/discord/14_Called_Shots_and_Damage.md` is rewritten to match (1,879 characters).

## Changed files

| File | Change |
| --- | --- |
| `site/app.js` | Statistic damage profile, roster and map display, jump lock, help text (plus Parts 1 and 2) |
| `site/index.html`, `site/sw.js` | Build `b85f1a4d63` |
| `combat/discord/14_Called_Shots_and_Damage.md` | "Your own frame" rewritten |
| `UNTSF-COMM Change Log 17 December 2026 Session Part 3.md` | This file |

The zip also carries the Part 1 and Part 2 files again: the other Discord posts, both weather weeks, and both earlier change logs.

## Tested

Tested in a browser against a stand-in database, using a Type-94 with a lost left leg and jump units, and a damaged head, left arm and torso:

- The statistics went from mobility 82, firepower 72, defence 66, accuracy 76, handling 80 and durability 68 to 12, 67, 51, 41, 40 and 48.
- Working them out twice gave the same result.
- The attack Why showed −17 for machine damage, and the BETA attack Why +22.
- Ground movement fell from 214 m to 100 m a turn.
- The ejection chance fell with durability.
- The roster and map panel showed the changes.
- Jumping was refused.
- A manoeuvre still used the undamaged statistics plus its wear penalty.
- An undamaged frame was unchanged.
- The earlier console, called-shot, big-map, support and XP tests still pass.

There were no page errors.
