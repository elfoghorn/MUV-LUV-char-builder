# Exercise EMBER BLADE: GM pack

*Repository copy. The live, editable version is the Claude doc "Exercise EMBER BLADE: GM pack". The upload files are in this folder.*

**Campaign date:** 19 March 2012 · **Where:** JIVES Simulator Bay 3, UN Yokohama Base (Map K-12, Atsugi Logistics Yard) · **Unit:** Kagaribi Squadron · **Evaluator:** Capt. Tōdō Akari (Kagaribi 01) · **Command post:** HEARTH

## What we're doing

EMBER BLADE is Kagaribi's close-combat baseline, two weeks after FIRST LIGHT. Every eishi fights the same four scored stages in the simulator with a melee weapon fitted: a blade course, a tunnel full of Soldier and Tank classes, a Grappler duel, and a two-ship bait-and-strike on a Destroyer. It runs exactly like FIRST LIGHT: one stage at a time, 48 hours for posts, one graded roll per eishi in the **Combat Console**, the same grades and XP, and **Award XP** at the end.

What's different: the stages test close combat (paired with handling, awareness or formation). Stage 3 is three checks in a row, and the duel ends at the first one lost, so it's the hardest stage (roughly 6 in 10 come through). Stage 4 is flown in elements, and the Destroyer's charge clips one frame in each (arms at 60%). Storm Vanguard eishi get their melee bonus on every close-combat roll.

**New: the tactical map.** The console session now opens with JIVES Map K-12 laid out: the container stacks, the depot and its 400 m tunnel, and the marshalling yard. Each scored stage has a one-click set-up that puts every eishi and every BETA where the stage begins. Players' ACTION lines become orders on the map. Anything nobody planned for (throwing a container, using a wingman as a springboard, dropping the tunnel roof) becomes a **wild card** that you build in a few seconds. The BETA then answer by type: swarms close in, Grapplers pin, Destroyers charge, and Tank classes latch on. You post the map with every result. **The graded roll still decides each stage's grade and XP.** The map fight comes first and feeds into it: damage taken makes the graded roll harder, good play earns an RP bonus, and a frame lost on the map is a sim-kill for that stage.

On the training side, EMBER BLADE comes with a two-week **Type-74 PB Long Blade** course (qualification plus 50 XP on graduation) and a tactics trial for the bait-and-strike pair, which can become doctrine.

## Before the game

1. **Finish FIRST LIGHT first.** Award its XP and close its session.
2. **Load the operation.** *System Administration → Restore from backup* → *ember-blade-operation.json* → **Update only the fields in this file** → **Import**.
3. **Load the training records.** Same again with *ember-blade-training.json* (the course and the trial).
4. **Move the date on.** *Global Situation → Campaign date* → **19 March 2012** → **Set the date**. Result images carry this date.
5. **Assign the squadron.** *Missions → Exercise EMBER BLADE* → **Assign a whole unit** → Kagaribi → lead unit → **Save** → **Brief pilots**.
6. **Check melee weapons.** Every evaluated frame should have a melee weapon in its approved configuration (Type-74 PB Long Blade, Type-77 Battle Halberd or a knife). Without one, the optional Attack rolls have nothing to swing.
7. **Post the operation.** **Mission plan · Discord** with the role ping, then the briefing parts below.
8. **Open the console** from the mission (**Combat console**) and untick Capt. Tōdō. The **Tactical map** sits across the top with K-12 already laid out. If it isn't there (an older load), use **Lay out the map** → *JIVES Map K-12 · Atsugi Logistics Yard* → 50 m.
9. **Training.** *Evaluation and Training → Field trials → EMBER BLADE* → add the Kagaribi pilots → **Begin trial**. For the course: Capt. Tōdō needs the **Instructor** qualification to teach it (Capt. Tōdō's pilot window → Qualifications). Then *Training courses → Close-quarters combat: Type-74 PB Long Blade* → tick Capt. Tōdō as instructor and up to 4 trainees per instructor → **Save course** → **Start course**. It completes after two campaign weeks, when you advance the campaign.

The session is set to Urban ruins, Clear, Daylight, Close range, Grappler class. Stages 1 and 2 ignore terrain and weather (they're indoors or on a set course); Stages 3 and 4 are on open ground.

## How a stage runs

Each stage is still one post per eishi in a 48-hour window, and the graded roll still gives the grade. The map adds the fight in between.

1. **Set up the map.** On the Tactical map panel, use **Set-up for this map** → the stage → **Apply**. Then **Copy map** and paste it under the stage opener on Discord.
2. **Post the stage opener** (below) and the map. Players reply with ACTION, RISK and PROSE as before. ACTION should say where they go and what they hit.
3. **Turn their posts into orders.** Move each token to where their post puts them: click the eishi, then click the square. Use **Jump** or **Land** for height. In the **Orders** table, choose *Attack a BETA group* with the target and the melee weapon (rifles only in Stage 2), *Evade*, *Break free*, or *Wild card* for anything unexpected. Add **options** from their post: Aimed or Burst, Weak point, Charge or Guarded, Suppress, Cover a wingman, or Bait. **Needs** shows the number each eishi must roll, and **Why** shows how it was worked out.
   - **Assign eishi to a group** when several fight the same BETA: select the group and tick them under *Eishi assigned to it* (or use **Everyone**). The group then goes only after them. If two attack it in the same phase, each gets +5; three or more get +10 each, and attacking from opposite sides adds +5 more for a pincer.
4. *(Optional)* **Copy turn call** lets players roll their own d100s with the dice bot. Type their numbers into the roster's **Own rolls** box.
5. **Roll eishi actions.** That makes a round with the map under it. **Copy image** → post.
6. **BETA phase.** The console suggests what each group does: red arrows on the map and a list underneath. Change targets, untick a group to hold it back, or move a token and use **Suggest again**. Then **Roll BETA phase** → **Copy image** → post.
7. **Graded roll.** As FIRST LIGHT: **Manoeuvre** tab → the stage → set each eishi's **Route** and **Risk** from their post (**Missed the window** for no post). Type **RP** +5 or +10 in the roster for a clever move or a good wild card on the map. Damage taken on the map already counts. **Roll** → **Copy image** → post.
8. **Reset damage** (roster) before the next stage. Sim-kills reset between stages.

**Short on time?** Skip steps 3 to 6 and run the stage like FIRST LIGHT. The map is still worth posting with the opener.

**Wild cards** (Orders → *Wild card* → *Build it*): name what they're doing, pick 1–3 attributes and a machine statistic, set how hard it is, choose a target, and fill in what each result does (damage, stun, and the cost to their own frame). The number appears as you build it. Five ready-made ones are under *Start from*: throw a container, bring the ceiling down, shoulder-block ram, springboard off the wingman, and bait the BETA off a wingman. Tick *save to the library* to keep a new one. Players roll high like everything else: Excellent is 20 or more over, Marginal is short by 10 or less, and a fumble doubles the cost.

## The operation post: briefing for Discord

```
**Briefing (1/4)**
EXERCISE EMBER BLADE · CLOSE-QUARTERS COMBAT EVALUATION
UN RESTRICTED · TRAINING
Issued by Capt. Tōdō Akari, Kagaribi 01, Squadron Leader
77th Tactical Evaluation Battalion "Lantern", Kagaribi Squadron
JIVES Simulator Bay 3, UN Yokohama Base
Date: 19 March 2012
Report 0800 · cockpits sealed 0810 · ENDEX 1600
Command Post: HEARTH (Simulator Control)

━━━━━━━━━━━━━━━━━━━━
1. SITUATION
━━━━━━━━━━━━━━━━━━━━
FIRST LIGHT showed us who can fly. EMBER BLADE shows who can fight when the BETA are close enough to touch. Behind the lines there's rarely room to stand off and shoot. Tunnels, depots and ruined towns put the BETA inside blade range before your rifle has a clear line, and ammunition runs out. The blade doesn't.

Every frame Kagaribi trials in the coming months will be tested at close quarters. Before that starts, the squadron needs a close-combat baseline for every pilot, taken on the same course against the same simulated BETA.

Simulated environment: JIVES Map K-12, Atsugi Logistics Yard. Container stacks, a collapsed rail depot with a 400 m loading tunnel, and an open marshalling yard. Clear, daylight. No Laser class today. Soldier and Tank classes in Stage 2, one Grappler class per pilot in Stage 3, one Destroyer class per element in Stage 4.

━━━━━━━━━━━━━━━━━━━━
2. MISSION
━━━━━━━━━━━━━━━━━━━━
All Kagaribi eishi will complete a four-stage close-quarters evaluation in their registered TSF, fitted with a melee weapon (Type-74 PB Long Blade or equivalent) and close-combat knives. Each pilot will be graded and given a close-combat baseline, entered on their personnel file.

━━━━━━━━━━━━━━━━━━━━
3. EXECUTION
━━━━━━━━━━━━━━━━━━━━
Evaluator's intent:
"Your rifle is a guest. Your blade lives with you. I want clean cuts, short movements and eyes that never stop moving. Anyone can swing a blade. I'm grading who knows when not to." – Tōdō
```

```
**Briefing (2/4)**
Standing rules:
• BLADES: only melee strikes are scored. Rifles stay holstered, except in Stage 2, where you may fire to clear your own path. Those shots aren't scored.
• RADIO: use callsigns, keep it short, acknowledge every instruction from HEARTH.
• KNOCK IT OFF: any pilot or HEARTH may call it. All pods freeze. Real safety or technical problems only.
• SIM-KILL: you're reset at the start of the next stage with your grade capped for the stage you lost.
• ENDEX: called by HEARTH only.

STAGE 0 · COCKPIT AND WEAPONS CHECK (unscored, roleplay)
Strap in, run start-up, check in with HEARTH by callsign, and confirm your frame, your melee weapon and which hand carries it.
HEARTH: "All Kagaribi, HEARTH. Check in by callsign, frame and blade."

STAGE 1 · BLADE FORMS (scored: close combat, TSF handling, machine handling)
A timed strike course through the container stacks: twelve targets, static and moving, in three lanes. Strike each in order without touching the stacks.
Decision: by-the-book forms (slower, clean) or chain the strikes into one combination (faster, less margin).

STAGE 2 · TUNNEL CLEARANCE (scored: close combat, tactical awareness, machine handling)
Clear the 400 m loading tunnel of a Soldier and Tank-class swarm. There's no room to jump, and the ceiling is at 30 m. Halfway through, the swarm comes from both ends.
Decision: hold a chokepoint and let them come, push through to the far exit, or fight back to back with your wingman.

STAGE 3 · GRAPPLER DUEL (scored: tactical awareness, mobility, close combat)
One on one against a Grappler class in the marshalling yard. It's three moments, in order: read its forelimbs, get inside its reach, strike the joint. Lose any one of them and the duel is over.
Decision: parry and counter, slip inside, or commit to the killing blow.
```

```
**Briefing (3/4)**
STAGE 4 · DESTROYER: BAIT AND STRIKE (scored: formation combat, close combat, machine mobility)
Fly as a two-ship element with your assigned partner. One frame draws a Destroyer's charge, and the other strikes its soft rear as it turns. HEARTH decides who baits. The charge clips one frame in each element (arm at 60 %). The element finishes together or fails together.
Decision: bait wide and strike from the flank, or bait tight and strike the instant it turns.

STAGE 5 · DEBRIEF (unscored, roleplay)
Pods open. Report to Briefing Room 2. Give a short in-character account: what worked, what didn't, and what you'd do differently with a real blade in your hand. Capt. Tōdō gives each pilot their grade and remarks.

━━━━━━━━━━━━━━━━━━━━
4. POSTING
━━━━━━━━━━━━━━━━━━━━
Each stage stays open for 48 hours (in real time) after the GM's opening post. If you miss a window, you're treated as having fought it cautiously and given a Satisfactory grade with no bonus.

Header for every post:
[STAGE # | Callsign | Rank Name | Frame]
ACTION: what you do, in one or two lines
RISK: Safe / Measured / Aggressive, plus why
PROSE: your roleplay post

Risk:
• Safe: easier check, but you can't score higher than Satisfactory
• Measured: normal check, all grades possible
• Aggressive: harder check. Excellent becomes Excellent with commendation, Marginal becomes Sim-kill
```

```
**Briefing (4/4)**
━━━━━━━━━━━━━━━━━━━━
5. GRADING AND AWARDS
━━━━━━━━━━━━━━━━━━━━
Each scored stage is a d100 check against your attributes and your machine; Stage 3 is three checks in a row. Roll the number HEARTH gives you or higher to pass (meets it, beats it).
• Excellent: clean, decisive, good judgement at close quarters · 40 XP
• Satisfactory: completed to standard · 25 XP
• Marginal: completed with errors or close calls · 10 XP
• Sim-kill: did not complete the stage · 0 XP
Roleplay bonus: +10 XP each for Stage 0 and Stage 5 posts.
Element bonus: +15 XP to both pilots if the element brings the Destroyer down together with no sim-kill.
Bold choices turn a Satisfactory into an Excellent. Careful choices cap you at Satisfactory.
Overall grade: the average of Stages 1–4, rounded down. It's entered in your service history with an evaluator's remark. An Excellent overall may earn "Noted for exceptional close-quarters skill".

━━━━━━━━━━━━━━━━━━━━
6. COMMAND AND SIGNAL
━━━━━━━━━━━━━━━━━━━━
HEARTH: Command Post / Simulator Control
Kagaribi 01: Capt. Tōdō, Evaluator
Kagaribi 02 onward: evaluated pilots, as on the roster

LANTERN LIT: exercise start
EMBER: contact at blade range, blades out
KNOCK IT OFF: all pods freeze
ENDEX: exercise complete

Blades checked and helmets on by 0810.
– Capt. Tōdō, Kagaribi 01
```

## The tactical map: post for players

Post this once, after the briefing.

```
🗺️ **HOW THE FIGHT WORKS · Exercise EMBER BLADE**
Each stage now comes with a map of JIVES K-12. One square is 50 m.
🔵 eishi (light blue: jumping) · 🔶 BETA (S Soldier, T Tank, G Grappler, D Destroyer) · 🟩 cover · 🟫 rubble · ⬜ walls · 🟪 the tunnel
The line on each token shows which way it faces.

**Your ACTION line is your order.** Say where you go (a square like V9, or "behind the Destroyer"), whether you jump, and what you hit and with what. Anything else goes too: throw a container, use your wingman, drop the roof. HEARTH turns it into a roll.
**Say how you do it** (one of each): aimed shots or a full burst · go for the weak point · charge in or stay guarded · suppress it, cover a wingman, or draw it onto you. Each has a bonus and a cost.
**Fight as a team:** two of you on the same BETA get +5 each, three or more +10, and +5 more for hitting it from opposite sides.

**What the map changes**
• Blade reach is 75 m. Guns need a clear line: walls block it, and you can only see into the tunnel from its mouth.
• Hitting from the flank is +5; from the rear it's +15. A Destroyer's rear has no armour, and its flank opens up after it charges.
• Cover: −10 to anything shooting at you.
• Jumping puts you out of reach of every ground BETA. No jumping in the tunnel.
• Grapplers can **pin** you (−20 until you break free). Tank classes **latch on** (−5 each, and they keep biting).

Each turn: your actions, then the BETA move and attack, then your graded roll. Roll high: the number HEARTH gives you or higher.
```

## Stage 0 · Cockpit and weapons check

**Console:** no roll. Tick **Stage 0 post** in the results panel once it appears.

```
🔥 **LANTERN LIT** · Exercise EMBER BLADE
-# 19 March 2012 · JIVES Simulator Bay 3, UN Yokohama Base · 0810

**HEARTH:** All Kagaribi, HEARTH. Pods sealed. Check in by callsign, frame and blade.
**Kagaribi 01:** Tell me what's in your hand and which hand it's in. If you have to think about it, think now.

**STAGE 0 · Cockpit and weapons check** (unscored, roleplay, +10 XP)
Strap in, run start-up, check in with HEARTH, and confirm your frame, your melee weapon and which arm carries it.
-# Window: 48 hours. Header: [STAGE 0 | Callsign | Rank Name | Frame], then PROSE.
```

## Stage 1 · Blade forms

**Console:** Manoeuvre → **Stage 1 · Blade forms** · Route: *By-the-book forms* (careful, +10) or *Chain the combination* (bold, −10) · Risk from their post.
**Players roll:** Blade forms roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on close combat, TSF handling and machine handling. An average eishi on Measured has a target of about 68.
**Map:** set-up *EMBER BLADE Stage 1 · Blade forms*. The eishi start at the west end of the three lanes, with markers T1–T12 on the targets. There are no BETA, so no map turn: post the map with the opener so players can write their line through the lanes, then go straight to the graded roll. A post that does something odd (cutting two targets with one swing, say) can still be a wild card for an RP bonus.

```
⚔️ **STAGE 1 · Blade forms** · Exercise EMBER BLADE
-# JIVES Map K-12, Atsugi Logistics Yard · the container stacks

**HEARTH:** Kagaribi, HEARTH. Three lanes, twelve targets, static and moving. Strike each in order. Touch a stack and it counts against you.
**Kagaribi 01:** Speed is nice. Clean is mandatory.

**Your decision**
• **By-the-book forms:** slower, clean *(careful: easier, but capped at Satisfactory)*
• **Chain the combination:** one flowing sequence, less margin *(bold: harder, but Satisfactory becomes Excellent)*
Scored on close combat, TSF handling and your machine's handling.
-# Window: 48 hours. Header: [STAGE 1 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 2 · Tunnel clearance

**Console:** Manoeuvre → **Stage 2 · Tunnel clearance** · Route: *Hold the chokepoint* (careful), *Back to back with your wingman* (standard), *Push through to the far exit* (bold) · Risk from their post.
**Players roll:** Close-quarters roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on close combat, tactical awareness and machine handling.
**Map:** set-up *EMBER BLADE Stage 2 · Tunnel clearance*. The eishi start at the west mouth inside the tunnel, half of them assigned to the Soldier swarm and half to the Tank classes. *Back to back with your wingman* is two eishi on the same group, each with **Cover** on the other. A Soldier swarm (24) and Tank classes (8) are at the east end, and a second wave (16 Soldier, 6 Tank) waits in reserve behind them. Run one map turn: orders from their ACTION (rifles are allowed here, to clear their own path), **Roll eishi actions**, then in the BETA phase select each second-wave token → **Commit it** → **Suggest again**. That's the halfway "EMBER, EMBER": they now come from both ends. **Roll BETA phase**. Watch for Tank classes latching on: a *Break free* order is the counter. Then the graded roll.

```
⚔️ **STAGE 2 · Tunnel clearance** · Exercise EMBER BLADE
-# 400 m loading tunnel · ceiling 30 m · no room to jump

**HEARTH:** Kagaribi, HEARTH. Soldier and Tank-class swarm in the loading tunnel. Clear it end to end.
**HEARTH:** *(halfway)* **EMBER, EMBER.** Second swarm behind you. They're coming from both ends.
**Kagaribi 01:** In a tunnel, the BETA aren't the problem. Your own wingman's blade is. Know where they are.

**Your decision**
• **Hold the chokepoint** and let them come *(careful)*
• **Back to back with your wingman** *(standard)*
• **Push through to the far exit** *(bold)*
Rifles may clear your own path in this stage only. Shots aren't scored. Scored on close combat, tactical awareness and your machine's handling.
-# Window: 48 hours. Header: [STAGE 2 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 3 · Grappler duel

**Console:** Manoeuvre → **Stage 3 · Grappler duel** · Route: *Parry and counter* (careful), *Slip inside* (standard), *Commit to the killing blow* (bold) · Risk from their post.
**Players roll:** three d100s in order: Read the enemy roll, Closing roll, Strike roll. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Three checks in a row: *Read the forelimbs* (tactical awareness, +15), *Get inside its reach* (manoeuvring, +5), *Strike the joint* (close combat). A flawless check gives +10 to the next; scraping through gives −10. The duel stops at the first failed check, which is a sim-kill. **Why** shows each check. The roll column reads like *21/72 · 55/74 · 34/60*.
**Map:** set-up *EMBER BLADE Stage 3 · Grappler duels*. Each eishi faces their own Grappler (labelled *vs [callsign]*) 200 m across the yard, assigned to them, so it only goes for its own eishi. Each starts with an attack order on it. *Parry and counter* reads well as **Guarded**, and *Commit to the killing blow* as **Charge**. Run one map turn: their opening move (blade attack, a feint as a wild card, *Evade* to read it first), then the BETA phase, where each Grappler closes and strikes. A Grappler that beats an eishi's evasion by 20 or more **pins** them, so give them an RP bonus for breaking free well in their next post. Then the graded three-check duel.

```
⚔️ **STAGE 3 · Grappler duel** · Exercise EMBER BLADE
-# The marshalling yard · one on one

**HEARTH:** Kagaribi, HEARTH. One Grappler class each. Marshalling yard, open ground.
**Kagaribi 01:** Three moments. Read the forelimbs. Get inside the reach. Take the joint. Miss any one and it's over, so don't rush the first.

**Your decision**
• **Parry and counter** *(careful)*
• **Slip inside** *(standard)*
• **Commit to the killing blow** *(bold)*
Three checks in a row: tactical awareness, then mobility, then close combat.
-# Window: 48 hours. Header: [STAGE 3 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 4 · Destroyer: bait and strike

**Console:** Manoeuvre → **Stage 4 · Destroyer: bait and strike** · Spacing: Standard · set the **Element** column to your pairs · Route per element: *Bait wide, strike from the flank* (careful) or *Bait tight, strike as it turns* (bold) · Risk per eishi.
**Players roll:** Coordinated strike roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on formation combat, close combat and machine mobility. Before the roll, one random frame in each element has its arms drop to 60% (the charge clipping it), and that pilot rolls with a penalty. +15 XP each if neither is sim-killed. Which pilot baits is roleplay; the roll is the same for both.
**Map:** set-up *EMBER BLADE Stage 4 · Destroyer bait and strike*. Each element stands in the yard with its Destroyer 300 m east, and both of its eishi are assigned to it. The first eishi of each pair starts on *Evade* with **Bait**, and the second on *Hold*. Swap them if HEARTH names the other pilot as bait. Run it **BETA first**: **Skip to BETA phase**, and each Destroyer charges its bait (−10 to hit them for drawing it on purpose, and −20 more for evading). Move the token if the bait went wide, then **Roll BETA phase**. The Destroyer is now outlined in yellow: **rear open**. In the next orders, move the striker behind or beside it and order *Attack* with the blade (add **Charge** for +10). If the bait strikes too, both get +5 for attacking together, and +5 more for a pincer when they're on opposite sides. From the rear it has no armour and +15 to hit, and from the flank it has no armour and +5 while it's open. **Roll eishi actions**, then the graded roll. If a charge already hit the arms, the stage's 60% event doesn't add to it (it takes whichever is lower).

```
⚔️ **STAGE 4 · Destroyer: bait and strike** · Exercise EMBER BLADE
-# The marshalling yard · two-ship elements

**HEARTH:** Kagaribi, HEARTH. Elements as follows:
> **Element 1:** [callsign] (bait), [callsign] (strike)
> **Element 2:** [callsign] (bait), [callsign] (strike)
**HEARTH:** One Destroyer class per element. Expect the charge to clip one of you.
**Kagaribi 01:** The shell is a wall. The back is a door. One of you knocks, the other walks in.

**Your decision, as an element**
• **Bait wide, strike from the flank** *(careful)*
• **Bait tight, strike the instant it turns** *(bold)*
Scored on formation combat, close combat and your machine's mobility. +15 XP each if your element brings it down with no sim-kill.
-# Window: 48 hours. Header: [STAGE 4 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 5 · Debrief and results

**Console:** tick **Stage 0 post** and **Stage 5 post**, check the overall grades, **Award XP** (once), then **Copy image** on the results panel.
**Training:** pilots who file their debrief as their trial evaluation get +20 XP when you conclude the trial, and concluding gives each test pilot +60 XP. **Adopt** publishes the doctrine (for example *Kagaribi Doctrine 2: bait and strike*), which gives +2 to hit fighting in Arrowhead to pilots trained in it. The Type-74 course completes on its own after two campaign weeks.

```
📋 **STAGE 5 · Debrief** · Exercise EMBER BLADE

**HEARTH:** ENDEX, ENDEX, ENDEX. All pods, power down. Blades safe.
**Kagaribi 01:** Briefing Room 2. I watched every cut. Tell me what you'd do differently with a real blade in your hand.

Give a short in-character account: what worked, what didn't, what you'd change. (+10 XP)
-# Window: 48 hours. Header: [STAGE 5 | Callsign | Rank Name | Frame], then PROSE. File the same account as your trial evaluation for +20 XP.
```

```
📋 **Exercise EMBER BLADE · Results**

**Kagaribi 01:** Grades are on your files.
> **[Callsign]:** [Grade]. [One line from Tōdō.]
> **[Callsign]:** [Grade]. [One line from Tōdō.]
**Kagaribi 01:** The Type-74 course starts tomorrow. If you think you don't need it, you're first on the list.
-# XP is on your record. Level-ups: spend your points on your Progression tab.
```

## Quick reference

| Stage | Map set-up | Map turn | Pick in the console | Scored on | Choices |
|---|---|---|---|---|---|
| 0 | – | – | No roll; tick **Stage 0 post** | Roleplay | +10 XP |
| 1 | Stage 1 · Blade forms | None (no BETA) | Stage 1 · Blade forms | Close combat, TSF handling, machine handling | Forms (careful) · Chain (bold) |
| 2 | Stage 2 · Tunnel clearance | Eishi → BETA (commit the second wave) | Stage 2 · Tunnel clearance | Close combat, awareness, machine handling | Chokepoint (careful) · Back to back · Push (bold) |
| 3 | Stage 3 · Grappler duels | Eishi → BETA | Stage 3 · Grappler duel | Awareness → mobility → close combat | Parry (careful) · Slip inside · Commit (bold) |
| 4 | Stage 4 · Destroyer bait and strike | BETA (charge) → eishi (strike the rear) | Stage 4 · Destroyer: bait and strike | Formation, close combat, machine mobility | Wide (careful) · Tight (bold); elements; +15 XP pair bonus |
| 5 | – | – | No roll; tick **Stage 5 post**, Award XP | Roleplay | +10 XP |

Between stages: **Reset damage**. A frame lost on the map is a sim-kill for that stage's graded roll.

Signals: **LANTERN LIT** start · **EMBER** contact at blade range, blades out · **KNOCK IT OFF** all pods freeze · **ENDEX** complete.
