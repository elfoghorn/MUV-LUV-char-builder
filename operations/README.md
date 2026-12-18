# Operations

Every operation run through the Combat Console lives in its own folder here, with everything needed to run it again or build the next one. This folder is **not** part of the website (only `site/` is published), so GM notes and planned rolls stay out of players' sight.

| Folder | Operation | Campaign date | Type |
| --- | --- | --- | --- |
| `first-light/` | Exercise FIRST LIGHT: Kagaribi's five-stage manoeuvre baseline | 5 March 2012 | Training |
| `ember-blade/` | Exercise EMBER BLADE: Kagaribi's four-stage close-combat baseline | 19 March 2012 | Training |
| `zaslon/` | Operation ZASLON: the combined UN–Soviet defence of Yakutsk, Kagaribi's first live mission, with the first full mission briefing | 24–27 March 2012 | Defence |

## What each operation folder holds

| File | What it is | How it's used |
| --- | --- | --- |
| `<name>-operation.json` | The mission (name, zone, briefing, date), the graded stages as an exercise pack, the console session, and (if it moves the clock) the campaign date | *System Administration → Restore from backup*, keeping **Update only the fields in this file** |
| `<name>-training.json` | Training missions only: the Evaluation and Training records (tactics trials, courses) | Same, after the operation file |
| `GM pack.md` | What we're doing, setup in order, each stage's console settings and map set-up, and every Discord post (briefing in parts, the map explainer, stage openers, debrief, results) | Read while running the operation; copy the posts into Discord. The live, editable version is the Claude doc of the same name |

Load the operation file first, then the training file. Both are "merge" imports: they add what's missing and update only the fields they contain, so loading one again is safe.

## Building a new operation

Every operation needs the same three pieces: the **operation file**, the **GM pack** (with its posts and a description of what we're doing), and, for a training mission, the **training file**. Copy the closest existing folder and change it.

### 1. The mission

In `collections.missions.<id>`:

| Field | Notes |
| --- | --- |
| `name` | As players will see it, e.g. `Exercise EMBER BLADE` |
| `zoneId` | An existing zone, e.g. `zone-yokohama` |
| `type` | `training`, `assault`, `defence`, `reconnaissance`, `escort`, `interception`, `patrol`, `support`. A `training` mission opens a *training* console session |
| `threat` | 1 to 5 |
| `status` | `planning`. Loading the file sets this, so brief pilots again afterwards |
| `scheduledFor` | Campaign date, `YYYY-MM-DD` |
| `objective`, `briefing` | Plain text. Put a `Date:` line in the briefing header |
| `createdAt` | Any ISO time |

Leave `assignments` out. The import then keeps any pilots already assigned; assign the unit in the app with **Assign a whole unit**.

### Mission briefings (`brief`)

From 18 December 2026 a mission can carry a full briefing in the house style first used for Operation ZASLON: numbered sections, a mission box, and figures the app draws. It sits on the mission as `brief`, next to the plain `briefing` text, and is built in the app with **Build the briefing** on the mission's Briefing page. `zaslon/zaslon-import.json` holds a complete one to copy.

| Field | What it holds |
| --- | --- |
| `title`, `sub`, `docType`, `ref`, `dtg`, `clearance` | The document header. `clearance` is 0–4 and is the marking only |
| `issuer`, `unit`, `issuedBy`, `issuedRole` | The top lines of the header, and the sign-off |
| `mission` | The mission box under the header, also the first thing in the Discord post |
| `summary` | The Discord post's summary |
| `mainMap` | `sector` or `theatre`: the map that goes with the Discord post |
| `blocks` | The document in order: `{ "k": "md", "text": … }` (intelligence-report Markdown), `{ "k": "fig", "f": "theatre"/"sector"/"phases"/"org"/"timeline"/"cross"/"laser"/"cavein", "caption": … }`, `{ "k": "note", "title", "text" }`, `{ "k": "sign" }` |
| `theatre` | A map in the intelligence report format: `bounds`, `show`, `features` |
| `sector` | The schematic: `bands` (west to east: `name`, `kind`, `w`), `lines` (phase lines: `name`, `note`, `y`, `trench`), `breakY`, `breakLabel`, `items` (units, arrows, zones and places on an 860 × 600 grid) |
| `phases` | `name`, `when`, `text`, and that phase's own `items` |
| `org` | The command chart as an indented list: `NAME | second line | colour`, two spaces a level, `Support:` for the bottom row |
| `timeline` | `24 MAR | Alert` for a day, `24 MAR 04:30 | LABEL | second line | colour` for an event, `Note: …` |
| `cross`, `laser`, `cavein` | The cross-section (`NAME | note | height | cover | width`), the AL window steps (`CODEWORD | text | colour`), and the cavern strike's labels |

To move the campaign clock, add `collections.settings.campaign = { "date": "YYYY-MM-DD" }`. Only the date changes. Leave this out when the operation runs later than another one you're loading at the same time, and set the date on *Global Situation* when you start it instead.

### 2. The exercise pack (graded stages)

A pack is a `consoles` record with `"pack": true`. Its stages appear at the top of the console's **Manoeuvre** tab, under the pack's name.

```json
"con-pack-<name>": {
  "pack": true,
  "name": "Exercise <NAME>",
  "exercise": {
    "name": "Exercise <NAME>",
    "stages": [{ "label": "Stage 1", "ids": ["xx-1"] }, { "label": "Stage 4", "ids": ["xx-4a", "xx-4b"] }],
    "rp": ["Stage 0 post", "Stage 5 post"],
    "rpXp": 10,
    "remark": "Noted for exceptional airmanship"
  },
  "items": [ ...manoeuvres... ]
}
```

- `stages` is the results panel's columns. A stage flown over several turns lists every turn's id: a sim-kill in any turn is a sim-kill; otherwise the worst turn counts.
- `rp` labels are the roleplay tick boxes, each worth `rpXp`.
- `remark` goes on an overall Excellent.

Each item in `items` is one manoeuvre:

| Field | Notes |
| --- | --- |
| `id` | Unique across all packs, e.g. `eb-3`. Prefix with the operation's initials |
| `order` | Position in the list |
| `cat` | `exercise` |
| `name`, `desc` | Shown on the Manoeuvre tab |
| `stages` | One or more checks rolled in order: `{ "name", "skill", "diff", "roll" }`. The run stops at the first failed check. A flawless check gives +10 to the next; scraping through gives −10 |
| `roll` | The roll players make for that stage, as they'll see it: `"Evasion roll"`, `"Strike roll"`. Every stage is a d100, meets it beats it: the target plus the d100 has to reach 100, so the eishi needs 100 minus the target or higher (73 needs 27+). Shown on the Manoeuvre tab, in each eishi's Why and in the console's roll call. Leave it out to use the skill's name (`"Formation combat check"`) |
| `skill` | See the table below |
| `diff` | Added to the target. Usual values: +20 routine, +10 easy, 0 standard, −10 hard, −20 very hard |
| `routes` | The choices eishi post: `{ "id", "name", "diff", "style" }`. `style` is `careful` (graded: capped at Satisfactory), `standard`, or `bold` (graded: Satisfactory becomes Excellent) |
| `graded` | `true` for Excellent / Satisfactory / Marginal / Sim-kill grading with XP, Safe / Measured / Aggressive risk, and Missed the window |
| `xp` | `{ "excellent": 40, "satisfactory": 25, "marginal": 10, "simkill": 0 }` |
| `env` | `true`: terrain, weather and visibility make it harder (urban, mountain, forest −10, hive −20; rain, snow −5, fog −10, storm −15; dusk −5, night, smoke −10). `false` for indoor or set courses |
| `ground` | Terrain this stage is flown over whatever the session says: `open`, `urban`, `mountain`, `forest`, `coastal`, `hive`, or `""` for the session's terrain |
| `formation` | `true`: the spacing picked in the console counts (loose +5 to very tight −20) |
| `element` | `true`: flown as two-ship pairs (Element column). `elementXp` is paid to both if neither is sim-killed |
| `event` | Damage applied before the roll, for that roll only: `{ "part": "jump", "to": 50, "who": "element" }`. `part` is `legs`, `arms`, `jump`, `head` or `torso`. `who` is `element` (one frame per pair) or `all` |
| `fail`, `failText` | Damage when the run fails, `{ "part", "min", "max" }`, or `{ "part": "none", "min": 0, "max": 0 }` for simulator stages. `failText` is the line shown on a failure, e.g. `Too long in the open: irradiated` |
| `collide` | `true`: a crash, or a failure at tight spacing, hits a wingmate |
| `scoreAs` | Optional label tying turns of one stage together |

**Skills.** Each check averages the pilot's attribute(s) with the machine's statistic:

| `skill` | Pilot | Machine |
| --- | --- | --- |
| `manoeuvre` | Mobility | Mobility |
| `handling` | TSF handling | Handling |
| `marksmanship` | Marksmanship | Accuracy |
| `close` | Close combat | Handling |
| `awareness` | Tactical awareness | – |
| `formation` | Formation combat | – |
| `handling_awareness` | TSF handling + tactical awareness | Mobility |
| `mobility_handling` | Mobility + TSF handling | Handling |
| `formation_awareness` | Formation combat + tactical awareness | Mobility |
| `mobility_awareness` | Mobility + tactical awareness | Mobility |
| `close_handling` | Close combat + TSF handling | Handling |
| `close_awareness` | Close combat + tactical awareness | Handling |
| `formation_close` | Formation combat + close combat | Mobility |

Damage to the parts a skill relies on lowers the target (legs and jump units for mobility, arms for close combat, head for awareness).

**Balance.** Aim for a target of about 60 to 70 for an average eishi on Measured with no route: roughly two in three pass. A stage of three checks in a row needs easier checks (+15, +5, 0) to stay near six in ten. Check a new stage by rolling it a few times in a test session before posting.

### 3. The console session

A `consoles` record without `pack`, linked to the mission. Pressing **Combat console** in the mission window opens it, and fills it with the mission's assigned eishi the first time.

```json
"con-<name>": {
  "name": "Exercise <NAME>", "kind": "training", "missionId": "msn-<name>", "status": "open",
  "createdAt": "…", "roster": [], "rounds": [],
  "conditions": { "terrain": "urban", "weather": "rain", "visibility": "day", "range": "medium", "enemy": "laser" }
}
```

- **Terrain:** `open`, `urban`, `mountain`, `forest`, `coastal`, `hive`.
- **Weather:** `clear`, `rain`, `storm`, `snow`, `fog`.
- **Visibility:** `day`, `dusk`, `night`, `smoke`.
- **Range:** `melee`, `close`, `medium`, `long`, `extreme`.
- **Enemy:** `soldier`, `tank`, `grappler`, `destroyer`, `laser`, `heavy_laser`, `fort`.

#### The tactical map (optional)

A session can carry a `map`, so it opens with the ground already laid out. The easiest way to get one is to lay it out in the app (**Tactical map → Lay out the map**, then paint it), download a backup, and copy the session's `map` across. By hand:

```json
"map": {
  "name": "JIVES Map K-12 · Atsugi Logistics Yard", "preset": "k12", "w": 28, "h": 16, "cell": 50,
  "tiles": { "10,7": "tunnel", "10,6": "block", "3,2": "cover" },
  "tokens": [], "turn": 1, "phase": "orders", "orders": {}, "note": "One line about the ground"
}
```

- **Squares** are counted from 0 in the top-left: `"x,y"`. In the app, x is the letter column and y is the row number minus one, so `"10,7"` is K8.
- **Terrain:** `open` (leave it out), `rough` (rubble, slow), `cover` (−10 to be shot), `block` (walls: impassable, block sight), `tunnel` (no jumping; no sight in or out except at the mouth), `water` (slow).
- **Size:** `w` 8–60 and `h` 6–40 squares; `cell` is 25, 50, 100 or 250 m.
- **Tokens:** leave the list empty. Command Authority places everyone with a set-up or by hand. A pre-placed BETA group looks like `{ "id": "bt-1", "side": "b", "type": "grappler", "count": 1, "damage": 0, "x": 24, "y": 7, "face": 180, "label": "vs Ridge" }`. Add `"reserve": true` for a wave that waits until it's committed, and `"engaged": ["plt-…"]` to assign eishi to it from the start. `face` is in degrees: 0 east, 90 south, 180 west, 270 north.
- **Ready-made maps** (`preset`): `blank`, `k12` (the Atsugi Logistics Yard), `urban` (random ruins) and `open` (open ground with scattered cover). The set-ups list for K-12 has the EMBER BLADE stages; other maps get *Line every eishi up on the west edge*.

How the map plays (orders, the two phases, wild cards, BETA habits) is in the app under **How combat works**, and step by step in `ember-blade/GM pack.md`.

### 4. The training file (training missions)

- **Tactics trial:** `collections.trials.<id>`, with `name`, `subjectKind: "tactic"`, and `subjectId` set to a formation (`arrowhead`, `wedge`, `box`, `trail`). It also needs `objectives` (list of text), `testPilotIds: []`, `status: "planned"`, plus empty `verdict`, `verdictNote`, `startedOn`, `startedAt` and `concludedOn`. Adopting it publishes a doctrine: +2 to hit in that formation for pilots trained in it.
- **Course:** `collections.courses.<id>`, with `title`, `kind: "equipment"` and `subjectId` (an equipment id such as `eq-type74`). It also needs `qualification`, `weeks`, `instructorIds: []`, `traineeIds: []`, `status: "planned"`, `weeksDone: 0`, `restrict: false` and `startedOn: null`. Instructors need the **Instructor** qualification. A course completes as the campaign advances.

### 5. The GM pack

Follow the existing packs: **What we're doing**, **Before the game** (numbered steps), **How a stage runs**, the **operation post** (the briefing split into Discord-sized parts), then one section per stage. Each stage section has its console settings and the HEARTH opening post, and the pack ends with the debrief and results posts and a quick-reference table.

Every post must fit in one Discord message (2,000 characters). The posts use Discord markdown: `**bold**`, `-#` for small grey lines, `>` for quoted lines.
