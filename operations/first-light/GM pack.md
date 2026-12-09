# Exercise FIRST LIGHT: GM pack

*Repository copy. The live, editable version is the Claude doc "Exercise FIRST LIGHT: GM pack". The upload files are in this folder.*

**Campaign date:** 5 March 2012 · **Where:** JIVES Simulator Bay 3, UN Yokohama Base · **Unit:** Kagaribi Squadron, 77th Tactical Evaluation Battalion "Lantern" · **Evaluator:** Capt. Tōdō Akari (Kagaribi 01) · **Command post:** HEARTH

## What we're doing

FIRST LIGHT is Kagaribi's baseline: every eishi flies the same five-stage course in the JIVES simulator, so we know how each of them flies before the squadron starts trialling prototype frames. It's run in Discord over about two weeks, one stage at a time, with 48 hours for posts.

Each scored stage is one roll per eishi in the **Combat Console**. The pilot's attributes and their own machine set the target, the route they choose and the risk they declare move it, and the result is a grade: Excellent (40 XP), Satisfactory (25), Marginal (10) or Sim-kill (0). Stages 0 and 5 are roleplay only (+10 XP each). Stage 3 is flown in two-ship elements (+15 XP each if both reach DELTA). At the end the console works out the overall grade and adds the XP to each pilot's record, where it counts towards their level (1 stat point per level).

It's a simulation: nothing in the console damages real machines or changes records until you press **Award XP**.

## Before the game

1. **Deploy the site.** Make sure the latest version of this repository is pushed and Cloudflare has published it (the Combat Console, exercise grading and levels must be live).
2. **Load the operation.** *System Administration → Restore from backup* → choose *first-light-operation.json* → keep **Update only the fields in this file** → **Import**. This adds the mission, the five graded stages and the console session, and sets the campaign date to **5 March 2012**.
3. **Load the training records.** Same again with *first-light-training.json*. This adds the tactics trial *FIRST LIGHT: low-level transit and element changeover*.
4. **Check the date.** *Global Situation* shows the campaign date: it should read 5 March 2012. Every result image the console makes carries it.
5. **Assign the squadron.** *Operations → Missions → Exercise FIRST LIGHT* → **Assign a whole unit** → Kagaribi → set the lead unit → **Save**. Loading the file put the mission back to Planning, so **Brief pilots** now.
6. **Post the operation.** In the mission window, **Mission plan · Discord** → leave **Ping the mission role** ticked → post. Then post the briefing in parts (below), or point players at the briefing in the app.
7. **Open the console.** In the mission window, **Combat console**. The session fills with the assigned eishi and their registered machines. Untick Capt. Tōdō (and anyone else not being evaluated): they don't roll.
8. **Start the trial.** *Evaluation and Training → Field trials → FIRST LIGHT* → tick the Kagaribi pilots as test pilots → **Begin trial**.

The session is already set for the course: Urban ruins, Rain, Daylight, Medium range, Laser class. Stage 4 flies over open ground on its own; you don't need to change anything.

## How a stage runs

1. Post the stage's opening (below).
2. Wait 48 hours for posts.
3. In the console, open the **Manoeuvre** tab and pick the stage (they're at the top, under *Exercise FIRST LIGHT*).
4. For each eishi, set **Route** from their ACTION and **Risk** from their RISK line. Anyone who didn't post: Risk **Missed the window** (Satisfactory, no roll).
5. If eishi roll their own dice, **Copy roll call** first so they know what to roll and the minimum they need (roll it or higher), and type their dice and any RP bonus in **Own rolls · RP**. Then **Roll for N eishi.** Open **Why** on any row to see how the target was built.
6. **Copy image**, then paste it into Discord under the results post.

Risk and route rules (the console applies them): Safe is +15 but caps at Satisfactory; Aggressive is −15, turns Excellent into *Excellent with commendation* and Marginal into Sim-kill. Careful routes cap at Satisfactory; bold routes lift Satisfactory to Excellent.

## The operation post: briefing for Discord

Post these after the mission plan, in order.

```
**Briefing (1/4)**
EXERCISE FIRST LIGHT · INITIAL MANOEUVRE EVALUATION
UN RESTRICTED · TRAINING
Issued by Capt. Tōdō Akari, Kagaribi 01, Squadron Leader
77th Tactical Evaluation Battalion "Lantern", Kagaribi Squadron
JIVES Simulator Bay 3, UN Yokohama Base
Date: 5 March 2012
Report 0800 · cockpits sealed 0810 · ENDEX 1600
Command Post: HEARTH (Simulator Control)

━━━━━━━━━━━━━━━━━━━━
1. SITUATION
━━━━━━━━━━━━━━━━━━━━
Since the BETA returned in late 2011 they have stopped attacking the front and started cutting supply lines instead: rail tunnels, fuel depots and convoys. Most of the fighting now happens behind the lines, in broken terrain, with little warning and Laser-class cover over the target. Eishi who can't fly low, move fast through ruins and stay in formation under fire won't last.

Kagaribi is a test unit. Over the coming months it will fly prototype frames, trial new weapons and write the doctrine other units will train on. Before that starts, the squadron needs a measured baseline for every pilot, taken on the same course under the same conditions.

Simulated environment: JIVES Map K-7, Sagamihara–Atsugi Ruins. Destroyed urban sprawl, collapsed overpasses, a dry riverbed and open farmland to the west. Overcast, light rain, visibility 4 km. One simulated Laser-class group is active from Stage 1. Ground BETA appear in Stage 4 only.

━━━━━━━━━━━━━━━━━━━━
2. MISSION
━━━━━━━━━━━━━━━━━━━━
All Kagaribi eishi will complete a five-stage manoeuvre evaluation in their registered TSF. Each pilot will be graded and given a baseline for future frame and weapons trials. Results will be entered on each pilot's personnel file.

━━━━━━━━━━━━━━━━━━━━
3. EXECUTION
━━━━━━━━━━━━━━━━━━━━
Evaluator's intent:
"I'm not looking for show-offs and I'm not looking for cowards. I want to see what you do when the course stops behaving the way you expected. Fly the way you'd fly for real. If you take a risk, own it on the radio." – Tōdō
```

```
**Briefing (2/4)**
Standing rules:
• LASER CEILING: hold below 50 m AGL in Stages 1 and 4. If you climb above it inside a Laser-class engagement envelope, you'll be marked as irradiated (a sim-kill).
• RADIO: use callsigns, keep it short, acknowledge every instruction from HEARTH.
• KNOCK IT OFF: any pilot or HEARTH may call it. All pods freeze. Real safety or technical problems only.
• SIM-KILL: you're reset at the start of the next stage with your grade capped for the stage you lost. Nobody gets left behind.
• ENDEX: called by HEARTH only.

STAGE 0 · COCKPIT AND COMMS CHECK (unscored, roleplay)
Strap in, run start-up, check in with HEARTH by callsign and confirm your frame and loadout. Show us who your character is in the cockpit.
HEARTH: "All Kagaribi, HEARTH. Check in by callsign, frame and status."

STAGE 1 · LOW-LEVEL TRANSIT (scored: TSF handling, tactical awareness, machine mobility)
Fly 18 km north-east to Waypoint BRAVO along the riverbed and through the eastern ruins. Stay under the laser ceiling the whole way. Power lines, broken bridges and leaning buildings line the route. About halfway there, HEARTH reports a Laser-class group repositioning to the north and the safe corridor narrows.
Decision: the riverbed (slower, covered, plenty of obstacles) or across the rooftops (faster, but closer to the ceiling with less margin for error).

STAGE 2 · URBAN MOBILITY COURSE (scored: mobility, TSF handling, machine handling)
Move on foot and in short jump-unit bursts through 3 km of collapsed city to Waypoint CHARLIE, touching three marked checkpoints. A highway overpass collapses ahead of you, blocking the planned route. One checkpoint sits on an unstable rooftop.
Decision: around the collapse, over it, or through it.
```

```
**Briefing (3/4)**
STAGE 3 · ELEMENT MANOEUVRE (scored: formation combat, tactical awareness, machine mobility)
Fly a 10 km route as a two-ship element with your assigned partner. HEARTH orders lead changes at random, and the new lead must take control on the radio straight away. Partway through, one frame in each pair takes simulated damage (jump unit at 50 %). The element must reach Waypoint DELTA together. Leaving your wingman behind counts as an element failure.
Decision: how you adapt the formation, and who leads, when one frame can't keep up.

STAGE 4 · EVASION UNDER FIRE (scored: mobility, tactical awareness, machine mobility)
Cross 2 km of open farmland west of the ruins to extraction at ECHO under simulated Laser-class coverage. Destroyer and Grappler classes emerge from the treeline once you're halfway. Cover: drainage ditches, a farmhouse, a burnt-out convoy, one irrigation embankment. Every action uses up time, and the longer you stay in the open, the higher the chance of being irradiated. Engaging ground BETA is allowed but not scored. Getting across is.
Decision: run, crawl, or fight your way across. This stage runs over two turns. Post Evade, Attack or Support as your app action.

STAGE 5 · DEBRIEF (unscored, roleplay)
Pods open. Report to Briefing Room 2. Give a short in-character account of your run: what went right, what went wrong, what you'd change. Capt. Tōdō gives each pilot their grade and remarks.

━━━━━━━━━━━━━━━━━━━━
4. POSTING
━━━━━━━━━━━━━━━━━━━━
Each stage stays open for 48 hours (in real time) after the GM's opening post. If you miss a window, you're treated as having flown it cautiously and given a Satisfactory grade with no bonus.

Header for every post:
[STAGE # | Callsign | Rank Name | Frame]
ACTION: what you do, in one or two lines
RISK: Safe / Measured / Aggressive, plus why
PROSE: your roleplay post
```

```
**Briefing (4/4)**
Risk:
• Safe: easier check, but you can't score higher than Satisfactory
• Measured: normal check, all grades possible
• Aggressive: harder check. Excellent becomes Excellent with commendation, Marginal becomes Sim-kill

━━━━━━━━━━━━━━━━━━━━
5. GRADING AND AWARDS
━━━━━━━━━━━━━━━━━━━━
Each scored stage is one d100 check against your attributes and your machine. Roll under the target to pass.
• Excellent: clean and fast, with good judgement under pressure · 40 XP
• Satisfactory: completed to standard · 25 XP
• Marginal: completed with errors or close calls · 10 XP
• Sim-kill: did not complete the stage · 0 XP
Roleplay bonus: +10 XP each for Stage 0 and Stage 5 posts.
Element bonus: +15 XP to both pilots if the element reaches DELTA together with no sim-kill.
Bold routes turn a Satisfactory into an Excellent. Careful routes cap you at Satisfactory.
Overall grade: the average of Stages 1–4, rounded down. It's entered in your service history with an evaluator's remark. An Excellent overall may earn "Noted for exceptional airmanship".

━━━━━━━━━━━━━━━━━━━━
6. COMMAND AND SIGNAL
━━━━━━━━━━━━━━━━━━━━
HEARTH: Command Post / Simulator Control
Kagaribi 01: Capt. Tōdō, Evaluator
Kagaribi 02 onward: evaluated pilots, as on the roster

LANTERN LIT: exercise start
SHADOW: Laser-class warning, get low now
KNOCK IT OFF: all pods freeze
ENDEX: exercise complete

Salute on entry. Helmets on by 0810. Don't make me wait.
– Capt. Tōdō, Kagaribi 01
```

## Stage 0 · Cockpit and comms check

**Console:** nothing to roll. When posts are in, tick **Stage 0 post** for each eishi in the results panel. (The panel appears after the first scored roll; tick them then.)

```
🔥 **LANTERN LIT** · Exercise FIRST LIGHT
-# 5 March 2012 · JIVES Simulator Bay 3, UN Yokohama Base · 0810

**HEARTH:** All Kagaribi, HEARTH. Pods are sealed. Check in by callsign, frame and status.
**Kagaribi 01:** Short and clean. I want to hear who's ready, not who's nervous.

**STAGE 0 · Cockpit and comms check** (unscored, roleplay, +10 XP)
Strap in, run your start-up, check in with HEARTH and confirm your frame and loadout. Show us who your character is in the cockpit.
-# Window: 48 hours. Header: [STAGE 0 | Callsign | Rank Name | Frame], then PROSE.
```

## Stage 1 · Low-level transit

**Console:** Manoeuvre → **Stage 1 · Low-level transit** · Speed: Combat speed · Route per eishi: *The riverbed* (careful, +10) or *Across the rooftops* (bold, −10) · Risk from their post.
**Players roll:** Low-level flying roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on TSF handling, tactical awareness and machine mobility. An average eishi on Measured with no route has a target of about 60.

```
📡 **STAGE 1 · Low-level transit** · Exercise FIRST LIGHT
-# JIVES Map K-7, Sagamihara–Atsugi Ruins · overcast, light rain, visibility 4 km

**HEARTH:** Kagaribi, HEARTH. Waypoint BRAVO, eighteen kilometres north-east. Laser ceiling is fifty metres and it's live. Stay under it.
**HEARTH:** *(halfway)* **SHADOW, SHADOW.** Laser-class group repositioning north. The safe corridor is narrowing. Adjust now.
**Kagaribi 01:** Riverbed or rooftops. Your call. Own it on the radio.

**Your decision**
• **The riverbed:** slower, covered, plenty of obstacles *(careful: easier, but capped at Satisfactory)*
• **Across the rooftops:** faster, closer to the ceiling *(bold: harder, but Satisfactory becomes Excellent)*
Scored on TSF handling, tactical awareness and your machine's mobility.
-# Window: 48 hours. Header: [STAGE 1 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

```
**HEARTH:** All Kagaribi, HEARTH. Stage 1 logged. Results below. Stage 2 opens next.
**Kagaribi 01:** If you're reading a sim-kill, you climbed. Remember why.
```

## Stage 2 · Urban mobility course

**Console:** Manoeuvre → **Stage 2 · Urban mobility course** · Route: *Around the collapse* (careful, +10), *Through the wreckage* (standard), *Over the top* (bold, −10) · Risk from their post.
**Players roll:** Obstacle course roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on mobility, TSF handling and machine handling.

```
📡 **STAGE 2 · Urban mobility course** · Exercise FIRST LIGHT
-# 3 km of collapsed city to Waypoint CHARLIE · three checkpoints

**HEARTH:** Kagaribi, HEARTH. On foot and short jump bursts only. Three checkpoints are marked on your maps, then CHARLIE.
**HEARTH:** Be advised: checkpoint two is on a rooftop. The structure is not sound.
**HEARTH:** *(two minutes in)* Overpass collapse ahead. Your planned route is blocked.
**Kagaribi 01:** Around it, over it or through it. Show me you can think while you move.

**Your decision**
• **Around the collapse** *(careful)*
• **Through the wreckage** *(standard)*
• **Over the top** *(bold)*
Scored on mobility, TSF handling and your machine's handling.
-# Window: 48 hours. Header: [STAGE 2 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 3 · Element manoeuvre

**Console:** Manoeuvre → **Stage 3 · Element manoeuvre** · Spacing: Standard · set the **Element** column to match the pairs you post (1, 1, 2, 2 …) · Route per element: *Damaged frame takes the lead* (careful), *Hold formation, cover the damaged frame* (standard), *Push the pace* (bold) · Risk per eishi.
**Players roll:** Element formation roll, d100. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
Scored on formation combat, tactical awareness and machine mobility. Before the roll, the console drops a jump unit to 50% on one random frame in each element (for this roll only) and that pilot rolls with a damage penalty. Both pilots get +15 XP if neither is sim-killed. An odd one out flies alone and gets no bonus, so pair them with Tōdō in the roleplay if you like.

```
📡 **STAGE 3 · Element manoeuvre** · Exercise FIRST LIGHT
-# 10 km two-ship route to Waypoint DELTA

**HEARTH:** Kagaribi, HEARTH. Two-ship elements as follows:
> **Element 1:** [callsign] (lead), [callsign]
> **Element 2:** [callsign] (lead), [callsign]
**HEARTH:** I'll call lead changes without warning. The new lead takes it on the radio, immediately.
**HEARTH:** Expect a simulated fault part-way: one frame in each element will lose a jump unit to fifty percent. You won't know which until it happens.
**Kagaribi 01:** You arrive together or you don't arrive. Leaving your wingman is a fail for both of you.

**Your decision, as an element**
• **Damaged frame takes the lead** and sets the pace *(careful)*
• **Hold formation, cover the damaged frame** *(standard)*
• **Push the pace** *(bold)*
Scored on formation combat, tactical awareness and your machine's mobility. +15 XP each if your element reaches DELTA with no sim-kill.
-# Window: 48 hours. Header: [STAGE 3 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

## Stage 4 · Evasion under fire (two turns)

**Console, turn 1:** Manoeuvre → **Stage 4 · Evasion under fire, turn 1** · Route = the app action they posted: *Evade: run for the embankment* (bold), *Evade: crawl the drainage ditches* (careful), *Attack: fight across*, *Support: cover a wingman* · Risk from their post. It flies over open ground automatically.
**Console, turn 2:** after the next posts, **untick anyone sim-killed in turn 1** (they're reset and sit it out), then roll **turn 2**. It's harder: the BETA are out, and crawling costs more now.
**Players roll:** Evasion roll, d100 each turn. The console shows each eishi’s minimum roll above their Own rolls box (roll it or higher); **Copy roll call** posts them to Discord.
The results panel counts Stage 4 once: a sim-kill in either turn is a sim-kill, otherwise the worse turn counts.
Optional, for flavour: anyone who posted *Attack* can also get an **Attack and damage** roll against Destroyer class. It's not scored.

```
📡 **STAGE 4 · Evasion under fire** · turn 1 of 2 · Exercise FIRST LIGHT
-# 2 km of open farmland west of the ruins to extraction at ECHO

**HEARTH:** Kagaribi, HEARTH. Extraction at ECHO, two kilometres west across the farmland. Laser-class coverage over the whole field.
**HEARTH:** Cover: drainage ditches, the farmhouse, a burnt-out convoy, the irrigation embankment.
**Kagaribi 01:** Every second in the open is a second they get to aim. Get across.

**Post your app action**
• **Evade:** run for the embankment *(bold)*
• **Evade:** crawl the drainage ditches *(careful)*
• **Attack:** fight your way across *(allowed, but only the crossing is scored)*
• **Support:** cover a wingman
Scored on mobility, tactical awareness and your machine's mobility.
-# Window: 48 hours. Header: [STAGE 4 | Callsign | Rank Name | Frame], then ACTION, RISK (Safe / Measured / Aggressive) and PROSE.
```

```
📡 **STAGE 4 · Evasion under fire** · turn 2 of 2 · Exercise FIRST LIGHT

**HEARTH:** **SHADOW.** Treeline contact: Destroyer and Grappler classes moving to cut you off from ECHO.
**HEARTH:** Anyone still in the ditches: you've been in the open a long time. The lasers have had time to find you.
**Kagaribi 01:** Last stretch. Don't stop now.

**Post your app action:** Evade (run or crawl), Attack or Support, as before.
-# Pilots sim-killed in turn 1 are reset and sit this turn out. Window: 48 hours.
```

## Stage 5 · Debrief and results

**Console:** in the results panel, tick **Stage 0 post** and **Stage 5 post** for everyone who posted. Check the overall grades, then press **Award XP** (once). It adds each eishi's total to their record and announces any level-ups. Then **Copy image** on the results panel for the results post.
**Training:** pilots who file their debrief as their trial evaluation (*Evaluation and Training → FIRST LIGHT → Write your evaluation*) get +20 XP when you conclude the trial. Concluding the trial (**Conclude with this verdict**) gives every test pilot +60 XP. Choose **Adopt** and name the doctrine (for example *Kagaribi Doctrine 1: low-level element changeover*) to publish it: pilots trained in it get +2 to hit fighting in Wedge.
**After:** remind everyone to spend their new points on their *Progression* tab.

```
📋 **STAGE 5 · Debrief** · Exercise FIRST LIGHT

**HEARTH:** ENDEX, ENDEX, ENDEX. All pods, power down.
**Kagaribi 01:** Briefing Room 2. Ten minutes. Bring your excuses; I'll bring the logs.

Give a short in-character account of your run: what went right, what went wrong, what you'd change. (+10 XP)
-# Window: 48 hours. Header: [STAGE 5 | Callsign | Rank Name | Frame], then PROSE. File the same account as your trial evaluation in UNTSF-COMM for +20 XP.
```

```
📋 **Exercise FIRST LIGHT · Results**

**Kagaribi 01:** Grades are on your files. Read them, then read your logs.
> **[Callsign]:** [Grade]. [One line from Tōdō.]
> **[Callsign]:** [Grade]. [One line from Tōdō.]
**Kagaribi 01:** Kagaribi is a test unit. From tomorrow you fly what nobody else has flown yet. Today was the last time it was easy.
-# XP is on your record. Level-ups: spend your points on your Progression tab.
```

## Quick reference

| Stage | Pick in the console | Scored on | Choices |
|---|---|---|---|
| 0 | No roll; tick **Stage 0 post** | Roleplay | +10 XP |
| 1 | Stage 1 · Low-level transit | TSF handling, awareness, machine mobility | Riverbed (careful) · Rooftops (bold) |
| 2 | Stage 2 · Urban mobility course | Mobility, TSF handling, machine handling | Around (careful) · Through · Over (bold) |
| 3 | Stage 3 · Element manoeuvre | Formation, awareness, machine mobility | Lead swap (careful) · Cover · Push (bold); elements; +15 XP pair bonus |
| 4 | Stage 4 · turn 1, then turn 2 | Mobility, awareness, machine mobility | Run (bold) · Crawl (careful) · Attack · Support |
| 5 | No roll; tick **Stage 5 post**, Award XP | Roleplay | +10 XP |

Signals: **LANTERN LIT** start · **SHADOW** Laser-class warning, get low · **KNOCK IT OFF** all pods freeze · **ENDEX** complete.
