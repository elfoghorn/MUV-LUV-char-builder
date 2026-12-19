# Setting up UNTSF-COMM on GitHub and Supabase

About an hour, start to finish. Nothing here costs money. You'll end up with:

- **The site** on Cloudflare Pages, at an address you choose, such as `https://untsf-comm.pages.dev`. Nothing in it points to you or your GitHub account.
- **The code** in a **private** GitHub repository that only you can see.
- **The database, accounts and images** on Supabase.
- **Automation:** Cloudflare publishes the site on every push, and GitHub sets up the database and keeps it awake.

Keep a password manager or a notes app open: you'll collect a few values along the way.

---

## Part 1: Supabase (about 10 minutes)

1. Go to **supabase.com** and sign up (GitHub or email).
2. Click **New project**:
   - **Name:** `untsf-comm`
   - **Database password:** click *Generate*, then **save it**. You need it in Part 3.
   - **Region:** West EU (London)
   - Leave **"Automatically expose new tables"** unticked. The set-up grants exactly what's needed.
3. Wait a couple of minutes while it starts.
4. Open **Settings → API Keys** (or the **Connect** button at the top) and save two values:
   - **Project URL**, like `https://abcdefghijkl.supabase.co`. The part before `.supabase.co` is your **project reference**.
   - **Publishable key**, starting `sb_publishable_`.

   These two are safe to put in a public website. **Never** put the *secret* key (`sb_secret_…`) or the database password anywhere in the repository.
5. Open **Authentication → Sign In / Providers → Email** and switch **Confirm email** off, then click **Save**. **This is required.** If it's left on, sign-up fails with *"Email address … is invalid"*.
   UNTSF-COMM uses **usernames, not email addresses**. No email is ever collected, stored or sent. Leave the Email provider itself switched on: Supabase uses it behind the scenes for username sign-in.
6. Create a **personal access token**: click your avatar → **Account preferences → Access Tokens → Generate new token**. Name it `github-untsf`, and save the value. It's shown once.

## Part 2: The repository (about 10 minutes)

1. Create a **GitHub** account if you don't have one, and install **GitHub Desktop** (desktop.github.com). Sign in to GitHub inside it.
2. In GitHub Desktop: **File → New repository**, name it `untsf-comm`, choose where to keep it, and click **Create repository**.
3. Unzip this package and copy **everything inside it** into that folder, including the hidden `.github` folder. (Windows: *View → Hidden items* in Explorer. Mac: **Cmd + Shift + .** in Finder.)
4. `site/config.js` is already filled in with your Supabase project. Leave it as it is.
5. Type a summary such as `First version`, then click **Commit to main**.
6. Click **Publish repository** and **leave "Keep this code private" ticked.** Nobody else can see the repository.

## Part 3: Connect GitHub to Supabase (about 5 minutes)

On **github.com**, open your `untsf-comm` repository, then **Settings → Secrets and variables → Actions → New repository secret**. Add three:

| Name | Value |
|---|---|
| `SUPABASE_ACCESS_TOKEN` | the personal access token (Part 1, step 6) |
| `SUPABASE_DB_PASSWORD` | the database password (Part 1, step 2) |
| `SUPABASE_PROJECT_ID` | `jymixxlpueosbnccwgci` |

Then open the **Actions** tab, choose **Set up database → Run workflow → Run workflow**, and wait for the green tick. If it goes red, copy the error from the red step; the troubleshooting section covers the usual causes.

## Part 4: Put the site online with Cloudflare Pages (about 10 minutes)

1. Sign up at **cloudflare.com** (free plan).
2. In the dashboard, go to **Workers & Pages → Create → Pages → Connect to Git**.
3. Connect your GitHub account. When GitHub asks which repositories Cloudflare may see, choose **Only select repositories → untsf-comm**.
4. Select `untsf-comm`, then **Begin setup**:
   - **Project name:** this becomes your address, e.g. `untsf-comm` gives `untsf-comm.pages.dev`. Pick something that isn't your name or GitHub username. If it's taken, Cloudflare adds a few characters.
   - **Production branch:** `main`
   - **Framework preset:** None
   - **Build command:** leave empty
   - **Build output directory:** `site`
5. Click **Save and Deploy**. After a minute or so, your address is shown, e.g. `https://untsf-comm.pages.dev`.
6. From now on, **every push from GitHub Desktop publishes automatically.**

The site sends no-index headers, so search engines leave it alone, and it doesn't pass its address on to other sites. Nothing on it mentions GitHub or you.

*If you'd ever used GitHub Pages for this:* repository **Settings → Pages**, and unpublish or set Source to **None**.

## Part 5: Your campaign (about 10 minutes)

1. **Before anyone else:** open your site, choose **Create an account**, and pick a **username** and **password**. **The first account becomes Administrator and Command Authority.**
   *Already made an account with your email before this change?* In Supabase go to **Authentication → Users**, delete it, then sign up again here with a username. You'll be Administrator again.
2. You'll see **Set up your campaign**. Choose one:
   - **Bring your campaign across.** In the claude.ai version, open **System Administration → Download backup**, then come back here and choose **Import a backup (.json)**. Everything comes across except uploaded images (portraits, TSF artwork), which you or your players upload again.
   - **Start fresh** loads the TSF and equipment catalogue, rules, nations and the 2012 situation map, with no characters or units.
3. The campaign opens. Set the campaign date (Global Situation), build your Command Structure, and check Access Control and Applications settings.

## Part 6: Test before inviting anyone (about 15 minutes)

Use a **private/incognito window** for the second account.

- [ ] Create a second account with a username. It lands on **Apply for service** and sees only its application and notifications.
- [ ] Fill in a few sections, click **Save and exit**, sign out, sign back in. The draft is still there.
- [ ] Upload a portrait on the Insignia & portrait step. It shows on the review.
- [ ] Roll attributes, choose a posting if you've opened slots, and submit.
- [ ] As yourself: the application appears in the **Approval Centre** without refreshing. Approve it.
- [ ] As the player: the new eishi appears on the sign-in screen; their dashboard shows their story, TSF and flight.
- [ ] As the player: open the Eishi File and export the **Personnel record**. A Word file downloads with their portrait.
- [ ] As yourself: change something small (e.g. a situation report). It appears on the player's screen within a few seconds.
- [ ] Open the campaign map, zoom into Japan and the Channel, and check it reads cleanly.
- [ ] On your phone: open the site, sign in, and add it to your home screen (see *Phones* below). It opens full-screen with the bottom bar.
- [ ] As yourself: **System Administration → Accounts** lists both usernames. Reset the test account's password, and sign in with the temporary one.

## Part 7: Invite players

**First, turn on the invite code:** System Administration → Accounts → **Turn on with a new code**. Strangers who find the address then can't create accounts. Send each player the **site address** and the **invite code** privately. They create an account with a username and the code, apply, and you approve them in the Approval Centre. Change the code whenever you like; existing accounts aren't affected.

**Your Accounts panel** (System Administration → Accounts, Administrator only):
- **Forgotten passwords:** click **Reset password**. A temporary password is shown once; send it to the player privately. It signs them out everywhere, and they can choose their own from their menu (**Change password**).
- **Roles:** tick the roles each account holds (see **Roles** below). It applies at their next sign-in.
- **Removing someone:** **Delete account** removes their sign-in entirely. Their characters stay in the campaign until you archive them.

**Want sign-ups closed to strangers?** Supabase → **Authentication → Sign In / Providers** → switch off **Allow new users to sign up**. Then create each player's account yourself under **Authentication → Users → Add user → Create new user**:
- **Email:** `theirusername@jymixxlpueosbnccwgci.supabase.co`, i.e. their username @ your project's address. This is the internal sign-in name, not a real inbox.
- **Password:** a temporary one.
- Tick **Auto confirm user**.

Tell them their username and temporary password.

---

## Roles

Roles let you hand parts of Command Authority to other accounts. Set them up under **System Administration → Roles**, then tick them on each account under **Accounts**. Changes apply at each holder's next sign-in.

- **Each role lists Command Authority pages**, each one **Hidden**, **Can see** (read only: the page opens but nothing on it can be saved) or **Can use**. *All can use*, *All view only* and *None* set a whole group at once.
- **A player role** keeps the holder a player, with their eishi and screens as normal. The pages it grants appear in an extra section of their menu (for example *Operations role*) and open in their Command Authority form. They can't change campaign-wide settings (combat rules, Discord channels, the campaign date), read GM notes or see other pages.
- **A command role** opens the Command Authority side for the holder, as Moderators had, limited to the pages it grants.
- **Built-in roles:** *Moderator* (command, every page) and *Operations* (player role: Operations Record, Combat, Combat Console, Evaluation and Training, Global Situation). You can edit both; they can't be deleted.
- Rules and Balancing, Stat Tuning, Artwork and BETA Fronts, Audit Records and System Administration always stay with you.
- **Upgrading:** the roles migration turns every Moderator into a player account holding a command role with the same pages as their old tool groups, so nobody gains or loses access.
- **Discord:** a player role that can use an Operations page can post through the Discord relay (for example rounds from the Combat Console).

## Armament Catalogue

*Armament Catalogue* shows weapons and equipment by category: tap a chip (Primary, Heavy, Melee, Propulsion…) to narrow the list. **Fitting for** at the top picks a machine (a player's own TSF by default); every card then says which of its mounts take the item, or why not, and **Only what fits** hides the rest. Select a card for the quick look beside the list (on a phone it opens the item's record), pin up to three items and **Compare side by side** to see the best value in each row. A weapon's quick look shows its calibre, its factory load and the round types made for it; **See rounds** jumps to them. The **Ammunition** group lists every round by calibre, with what it does in words and the weapons it fires in.

## Configuration Workshop

The workshop opens as a **loadout screen**. On the left are the machine's eishi (level, experience and points to spend) and its stats. In the middle is the machine with a slot for every mount, plus propulsion and airframe parts and upgrades. On the right is the armoury for the chosen slot.

- **Choose a slot**, then filter the armoury by **Rifles, Missiles, Melee** and the rest.
- **Pick an item** to compare it with what's fitted. The stats on the left show the change in green or red *before* anything is fitted.
- **Fit**, **Remove**, **Save draft** and **Submit** work as before, including approvals, armoury stock, refit requests for Command Authority mounts and the version history.
- A changed slot gets an amber dot.
- The number in a weapon slot's corner is its magazine.
- **Ammunition:** selecting a weapon's slot shows the round loaded in it. Choose from the rounds of the weapon's main calibre, grouped by type (AP, HE and so on) and maker. The slot shows the round type in its corner. Restricted and experimental rounds send the configuration to Command Authority for approval; a different weapon in the mount unloads the round. Mounts fitted by Command Authority still take a round; their refit request is a button in the armoury panel.
- **List view** (top right) switches back to the previous layout.
- Machines without their own artwork show the built-in pixel TSF. Items without an uploaded image use built-in pixel icons; an uploaded image always replaces them.

## Removing a TSF from a character

Command Authority (the GM and the Administrator; role holders can't) can take a machine off a character with **Remove from <callsign>**: on each card in *All Hangars*, on the TSF technical record's *Assignment* tab, and in the *Machines* list on a personnel record (where *Transfer to… → Depot stock* does the same). The machine goes back to depot stock with its configuration, damage and service history; the character's next machine becomes their primary; open transfer requests for it close; and a service record and audit entry are written. To hand it to someone else, allocate it from depot stock on their personnel record.

## Missile pylons

Run `supabase/migrations/20261209000011_missile_pylons.sql` in the SQL editor (safe to run twice). Both back mounts on every variant then take the mount type **Missile launcher**, and the 32 missile containers and rocket pods fit it, so a TSF can carry missiles on both pylons. A missile fits a pylon even where the pylon takes no heavy weapons or is capped at medium weight: those limits still apply to heavy guns. To take missiles away from a frame (a stealth frame, say), untick *Missile launcher* on its mounts in the variant editor; to make a new launcher fit pylons, tick *Missile launcher* on it in Equipment Management. Bombs stay heavy weapons.

## Ammunition

Rounds are equipment records with the type **Ammunition**: UN-pattern rounds for every calibre, plus manufacturer lines (Mitsuhishi, Lockweed Mardin, Mikoyam Guluvich and the rest) for the calibres their own weapons fire. Each maker adds a small trait, such as +3 accuracy at 15% more cost. To add the catalogue, go to *System Administration → Restore from backup*, choose `ammunition-catalogue.json` and import with **Update only the fields in this file**; it adds 124 rounds (EQ-2001 to EQ-2124) and changes nothing else.

- **Calibres:** a weapon's calibres are read from its name and description (main gun first; 36 mm when nothing is said). To correct one, type them in the weapon's **Calibres** field in Equipment Management, for example `36mm, 120mm`. A loaded round goes in the main gun.
- **Levers:** each round has damage ×, pierce, accuracy, overkill carry (the share of overkill that goes on to the next BETA), blast (extra damage to the group per hit, which never hurts armour 5 or more), one special and a crate cost. Edit them on the round's **Specifications** tab.
- **Specials:** HEP ignores armour and strips 2 from the group per hit; Tracer gives BETA +5 to hit the firer; Canister is −40 beyond close range; Guided halves the target's evasion; Thermobaric has full blast inside a hive; Smoke and AL do no damage: Smoke makes visibility Smoke for 2 turns, AL makes laser classes fire at the salvo that turn and gives laser fire −30 for 2 turns.
- **In combat:** engagements, the resolve panel and the Combat Console use the round loaded when the engagement opens, and name it in each attack line, for example *EAC-36 Assault Cannon (36 mm HE)*. With no round loaded the weapon fires its factory load: an all-round belt whose overkill carries on in full.
- **Matchups:** armour is what the rounds are balanced around. Destroyer class 18 (front only; the rear has none on the tactical map), Fort class 16, Heavy Laser class 6, Grappler 2, the small classes 0. Pierce cuts the armour a hit has to beat; a negative pierce only counts against armoured BETA. Tracer cancels the dusk, night and smoke penalty to hit; guided rounds ignore weather and visibility. `Ammunition Balance Report 10 December 2026.md` gives the matchups for missile, rocket, bomb and heavy-cannon loads, how they fare against standard waves, and what to load.
- Spare magazines, load points and base stock of rounds are not tracked yet.

## Opening exports in Google Docs

**Export as Word** on a character sheet makes a `.docx` file, which Google Docs opens directly. To turn exports into Google Docs automatically, each player does this once in Google Drive: **Settings (the cog) → General → Convert uploads → Convert uploaded files to Google Docs editor format**. After that, dragging an exported `.docx` into Drive makes it an editable Google Doc. Without the setting, open the file in Drive and choose **File → Save as Google Docs**. CSV exports convert to Google Sheets the same way.

## Mission briefings

Open a mission's **Briefing page** (or **Edit mission**) and choose **Build the briefing**. It starts from the house layout: Situation, Enemy, Ground, Friendly forces, Concept of operations, Coordination, and a sign-off. The editor has these tabs:

- **Document**: the header, the mission box, the Discord summary, and the sections in order. Text is written like an intelligence report. Figures are added as blocks and numbered for you.
- **Theatre map**: the live world map with the briefing's own symbols, drawn the same way as on intelligence reports.
- **Sector map**: pick a ground preset (river valley, coast, city, open plain, mountain pass), set the phase lines, then add units, BETA axes, zones and places and click the map to put them down.
- **Phases**: one small panel per phase, on the same ground, with only that phase's moves.
- **Chart and timeline**: the command chart as an indented list, and the timeline as one line per day or event. Both redraw as you type.
- **Diagrams**: the cross-section, the laser threat and AL window, and the cavern strike.
- **Preview**: the whole briefing as players will see it.

Players see the briefing on the mission's page once the mission is briefed or posted to Discord. **Post to Discord** (on the page) now posts a summary with the briefing's main map and a link straight to the full briefing, like an intelligence report, and **Update the Discord post** edits the same message.

## TSF specification sheets

Every frame has a specification sheet at `#tsf/<variant id>`, in the same paper style as the intelligence reports. **Specification sheet** in a frame's drawer (Equipment Catalogue, TSF Directory, TSF Database) or **Frame specification** on a machine's technical record opens it. The sheet shows the maker's masthead, key data, the frame art from the Artwork library, base statistics and rating, mounts and factory fit, and the model's variants with links to their own sheets. **Print or save as PDF** makes an A4 copy, and **Copy link** gives an address to post on Discord.

The masthead takes its colour and mark from the prime manufacturer. The ten canon makers (Mitsuhishi, Fugaku, Kawazaki, McDaell Doglam, Boening, Lockweed, General Dynomics, Northrock, Sufoni, Mikoyam Guluvich) have preset marks. Other makers get a monogram until you set one: open the maker in **Manufacturer Registry** and use **Mark and colour** to pick a brand colour or upload a mark (a square PNG, drawn in white on a transparent background). Frame cards in the catalogues carry the maker's colour along the top edge.

## Optional: post mission plans and maps to Discord (about 10 minutes)

Command Authority can post a styled **mission plan** (open a mission from the Command Centre, then **Mission plan · Discord**) or the **operations map** (**Map image** on the map's toolbar) straight to a Discord channel. Anyone can download either image as a PNG without this set-up; players can save the map from the Missions page.

Discord doesn't accept posts straight from a web page, so the site uses a small relay, `functions/api/discord.js`, which Cloudflare runs alongside the site automatically. The relay holds the Discord webhook as an encrypted Cloudflare secret, so it's never in the code, the database or anyone's browser, and it checks with Supabase that whoever is posting is Command Authority.

**Pages or Workers?** If your site's Cloudflare address ends in `.pages.dev`, Cloudflare runs the relay from the `functions` folder. If it ends in `.workers.dev`, it runs it from `worker/index.js`, set up by `wrangler.jsonc` (the `name` there must match your Worker's name in Cloudflare). Both are in the repository; nothing to choose. On Workers, secrets live under **your Worker → Settings → Variables and Secrets**, and custom domains under **Settings → Domains & Routes**.

1. **Make the webhook in Discord.** You need *Manage Webhooks* on the server. Open **Server Settings → Integrations → Webhooks → New Webhook**, choose the channel, name it `UNTSF-COMM` (add an avatar if you like), and click **Copy Webhook URL**.
2. **Give it to Cloudflare.** In the Cloudflare dashboard open **Workers & Pages → your project → Settings → Variables and Secrets → Add**:
   - **Type:** Secret
   - **Variable name:** `DISCORD_WEBHOOK`
   - **Value:** the webhook URL
   - Click **Save**.

   For more channels, add more secrets named `DISCORD_WEBHOOK_` plus a name, e.g. `DISCORD_WEBHOOK_BRIEFINGS`. The site then offers a channel list (*default*, *briefings*, and so on).
3. **Redeploy.** Secrets apply from the next deployment: push any change, or open **Deployments**, then on the latest one **⋯ → Retry deployment**.
4. **Test it:** open a mission in the Command Centre, click **Mission plan · Discord**, check the preview, and click **Post to Discord**.

**Mission pings.** Posting a mission plan pings your mission role (role ID `1568213962418290705`) by default: the window shows **Ping the mission role**, ticked, with the role ID underneath. Untick it for a quiet post, or paste a different role's ID (in Discord, turn on *User Settings → Advanced → Developer Mode*, then right-click the role → **Copy Role ID**). The app remembers your choice for next time. Only mission plans ping; maps and operation updates don't.

If the post shows the role highlighted but nobody gets a notification, open **Server Settings → Roles → that role** and switch on **Allow anyone to @mention this role**: Discord may not let webhooks ping a role without it. If the post shows **@deleted-role**, the ID doesn't belong to a role on the server the webhook posts to.

**Combat Console.** *Operations → Combat Console* is Command Authority's dice table for training and operations. Start a session (or open one from a mission's window), add the eishi, set the situation, then roll checks, attacks and damage, BETA attacks, initiative or free dice (such as `3d6+2`) for everyone at once. Each round can be copied as an image and pasted into Discord, downloaded as a PNG, or copied as text that @mentions the eishi; **Post to Discord** is there too, but it's optional. The **Manoeuvre** tab rolls layered runs (formation flying, difficult terrain, evasion, tricks and stunts) stage by stage, with terrain, weather, speed, spacing and machine damage all counting; failures damage the machine and can collide with a wingmate. Edit the built-in manoeuvres or add your own from its **Library**. **Meets it, beats it:** every d100 is rolled high. The stats and modifiers make a number (5 to 95); the number plus the d100 has to reach 100, so the eishi needs 100 minus the number or higher: 73 needs 27+. 96–100 is always the best result and 1–5 always the worst. **What to roll:** above each eishi's Own rolls box the console shows what they roll and the minimum they need, for the tab you're on: *S1 39+ · S2 31+* for a two-stage manoeuvre, *3 × d100 43+* for an attack, *d100 61+ to evade* a BETA attack, *d20 +5* for initiative. An RP bonus lowers the minimum by the same amount. **Copy roll call** puts the same list in Discord form, with each stage's roll named. A manoeuvre stage can name its roll (for example *Evasion roll*) in the manoeuvre editor or with `"roll"` in an operation's JSON; otherwise it's the skill's check. **Own rolls · RP:** when an eishi rolls their own dice, type them in their row before you roll, in order (one per manoeuvre stage, one per shot, or the d20 or dice); anything left out is rolled by the console. **RP** is a bonus you type for strong roleplay (+1, +2 or any number), added like a modifier for that roll only. Both save when you leave the box, so they're kept if you go to another page, and they're used on the next roll and then cleared. The round shows *own rolls* and the RP bonus beside the dice. Rolls are a simulation: they never change TSF, personnel or mission records. Only Command Authority, and accounts whose role grants the Combat Console, can see or use it. Discord sends a notification to at most 10 mentioned eishi per post.

**Exercises.** An exercise (Exercise FIRST LIGHT, say) is a file you load with *System Administration → Restore from backup*. It adds the mission, a set of graded manoeuvres and a console session. With the Manoeuvre tab open, the roster shows each eishi's **Route** and **Risk** (Safe, Measured, Aggressive, or Missed the window), plus their **Element** for two-ship stages. Each roll is graded Excellent, Satisfactory, Marginal or Sim-kill, with XP. The **results** panel shows every stage, the roleplay bonuses and the overall grade. It can be copied as an image or posted to Discord, and **Award XP** adds each eishi's total to their record once.

Each operation's files are in the repository's `operations/` folder: the operation and training uploads, and the GM pack with every Discord post. `operations/README.md` explains how to build a new one. That folder isn't published with the website, so players can't read it.

**Levels.** Experience gives levels from 1 to 50, with 1 development point per level for raising attributes on the eishi's *Progression* tab (up to the attribute cap). Level 2 takes 100 XP, each level after costs 10 more than the last, and level 50 takes 16,660 XP. Change any of this in *Rules and Balancing → Progression rules → Levels*. Grades keep their titles, qualifications and specialisation, but points now come from levels.

**Acceptance announcements.** When you approve an enlistment, the app offers to announce it on Discord with the new eishi's poster, pinging them if their record has a **Discord user ID** (players can add it on the application; you can add it in Personnel Administration). Make a webhook for your accepted channel and add it as `DISCORD_WEBHOOK_ACCEPTED`: the announcement picks a channel named *accepted* (or *personnel*/*enlist*) by itself. Tick **Post future acceptances automatically** once, and later approvals go straight out.

**Squadron and HQ position boards.** On **Units and Squadrons**, Command Authority has *Positions on Discord*: one board per squadron (with its flights) and one for HQ and support staff, an image of every post, who holds it and which are open for applications. Make a webhook for each squadron's channel and add it named for the squadron, e.g. `DISCORD_WEBHOOK_KAGARIBI` or `DISCORD_WEBHOOK_SHADE`, and one for the staff channel as `DISCORD_WEBHOOK_HQ`; each board picks the channel matching its name (or choose another in the table, which is remembered). Posting again edits the same Discord message instead of adding a new one (if it was deleted, a new one is posted), and with **Keep it up to date** ticked the board updates itself a few seconds after a posting changes.

**Operation updates.** Make a webhook for your operations channel and add it as `DISCORD_WEBHOOK_OPERATIONS`. On the **Campaign Map**, frame the map, write in the **Operation update** box under it and click **Post and share the map**: the update is saved as a situation report and the app offers to send it to Discord with the map as you framed it (untick **Share on Discord with the map** to keep it in the app). Map posts, including **Map image** on the map's toolbar, go to a channel named *operations* (or *ops*/*sitrep*/*map*) by themselves; pick another once and the app remembers it. Reports above Open clearance carry a warning, because everyone in the Discord channel will see them.

**Date and weather.** On **Date and Weather**, Command Authority can post the current card to Discord as an embed. Make a webhook for the channel where players should see the date (for example a *date-and-weather* channel, pinned) and add it as `DISCORD_WEBHOOK_DATE_AND_WEATHER`: the page picks a channel with *weather*, *date*, *clock* or *calendar* in its name by itself, or choose another and it's remembered. **Update on Discord** edits the same message (if it was deleted, a new one is posted); **Post as a new message** starts a fresh one, for a new day. With **Update the Discord post when I save this card** ticked, saving a card that's already on Discord updates the message straight away.

**Intelligence.** On an **Intelligence** report, Command Authority can post a summary to Discord: the title, classification, reference and bottom line, the report's first map as the image, and a link straight to the full report in the app. Make a webhook for your intelligence channel and add it as `DISCORD_WEBHOOK_INTELLIGENCE`: the page picks a channel with *intel* in its name by itself, or choose another and it's remembered. **Update on Discord** edits the same message; **Post as a new message** starts a fresh one. For a report above Restricted the page suggests **Notice only**, which posts the title band and the link but none of the contents, so the app keeps the report to cleared characters.

**Patch notes.** Make a webhook for the channel where players should hear about updates (for example *patch-notes*) and add it as `DISCORD_WEBHOOK_PATCH_NOTES`. Each update ships with its notes in `site/patch-notes.json`; they wait under **Patch notes** on **System Administration** until you publish them (use **Preview and edit** to change the wording first, or **Write a patch note** for your own). Publishing puts the note on the **Patch notes** page (the button on the top bar, open to everyone, applicants included), shows a banner to everyone until they read it, adds it to Notifications and posts it to the Discord channel picked above the list (it picks one with *patch*, *update* or *news* in its name by itself; choose **Don't post to Discord** to keep it in the app). Editing a published note updates its Discord post in place.

Treat the webhook URL like a password: anyone who has it can post to that channel. If it leaks, delete the webhook in Discord and make a new one. Every post is recorded in Audit Records.

## Phones

UNTSF-COMM works in any phone browser, with a bottom bar for the main screens and **More** for the full menu. To install it like an app:
- **iPhone (Safari):** tap **Share → Add to Home Screen → Add**.
- **Android (Chrome):** tap **⋮ → Add to Home screen** (or **Install app**), then **Install**.

It then opens full-screen from its own icon, and keeps itself up to date.

## Updating later

When you get new files: copy them into the folder, then in GitHub Desktop click **Commit to main** and **Push origin**. Cloudflare publishes the site within a couple of minutes, and database changes apply automatically. Phones pick up the new version the next time it's opened.

Keep your `site/config.js`. It's the only file with your own values in it.

## Backups

The free plan has no automatic backups. Every few sessions, download one from **System Administration → Download backup** and keep it somewhere safe (not in the repository). Supabase Pro ($25/month) adds daily backups and removes the inactivity pause.

## Troubleshooting

| You see | Do this |
|---|---|
| **"Almost there"** on the site | `site/config.js` still has the placeholder values. Fill it in, commit and push. |
| Cloudflare shows a blank page or 404 | **Build output directory** must be `site` (Workers & Pages → your project → Settings → Build). Then **Retry deployment**. |
| Cloudflare can't see the repository | GitHub → **Settings → Applications → Cloudflare Workers and Pages → Configure**, and add `untsf-comm`. |
| **Set up database** is red: *Secrets missing* | Add the three secrets (Part 3), then *Run workflow* again. |
| **Set up database** is red: *password authentication failed* | `SUPABASE_DB_PASSWORD` is wrong. Reset it in Supabase (*Settings → Database → Reset database password*), update the secret, run again. |
| **"Your account isn't set up in the database yet"** at sign-in | The database workflow hasn't run successfully. Run **Set up database**. |
| **"Email address … is invalid"** when creating an account | **Confirm email** is still on: Supabase is trying to send a confirmation. Switch it off (Part 1, step 5), click **Save**, and try again. |
| **"The account was created but needs confirming"** | **Confirm email** is still on. Switch it off (Part 1, step 5). Then in Authentication → Users, delete the stuck account and sign up again. |
| A player forgot their password | System Administration → Accounts → **Reset password**. |
| **"Project paused"** in Supabase | The keep-awake job was switched off (GitHub does this after 60 days without commits). Resume the project in Supabase, then *Actions → Keep database awake → Enable workflow*. |
| The site shows an old version | Hard-refresh: **Ctrl + Shift + R** (Windows) or **Cmd + Shift + R** (Mac). On a phone, close the app fully and reopen it. |
| A stranger made an account | Delete it in **Accounts**, then turn on (or change) the **invite code**. |
| *"The Discord relay isn't deployed on this site yet"* | The `functions` folder must be at the top of the repository, next to `site`. After pushing, Cloudflare's deployment shows **Functions** with `/api/discord`. |
| *"No Discord webhook is set up yet"* | The secret must be named exactly `DISCORD_WEBHOOK` (or `DISCORD_WEBHOOK_…`), and it applies from the next deployment: **Retry deployment**. |
| *"Discord refused the post (404)"* | The webhook was deleted in Discord. Make a new one and replace the secret. |

## Privacy

UNTSF-COMM collects **no personal data**:
- **Accounts are a username and a password,** stored as a bcrypt hash by Supabase.
- **Each username becomes an internal sign-in name** on your own Supabase project's domain, e.g. `kestrel@jymixxlpueosbnccwgci.supabase.co`. It's not an inbox, it belongs to nobody else, and with Confirm email off nothing is ever sent to it.
- **No real email address, name or contact detail** is asked for or stored anywhere.
- **Characters are fiction,** and portraits are whatever players choose to upload.

**The platforms keep routine logs.** Supabase and GitHub keep short-lived access logs (IP addresses and browser type) for security, as any website host does. The app never reads or stores them.

## What the database enforces

- Only signed-in members can read anything; logged-out visitors see nothing.
- Only Command Authority can change the catalogue, rules, settings, map, units and command structure.
- **GM notes** are visible to Command Authority only.
- Each person's **draft application** and private settings are theirs alone.
- Only the Administrator creates roles and changes who holds them, and nobody can promote themselves.
- A role's pages are enforced too: Combat Console sessions are readable only with *Can see* or *Can use* and writable only with *Can use*; the catalogue, units and command structure need *Can use* on their pages; campaign settings and GM notes need a command role.
- **Intelligence reports** (situation reports) can be written only by Command Authority or a role that can use an Operations page.
- Images: members upload; only the uploader or Command Authority can delete.
- With the invite code on, new accounts need the current code. It's stored only as a one-way hash, in a part of the database the site can't read.

**What it doesn't yet enforce:** any signed-in member can technically read the rest of the campaign records through their browser's developer tools, including intel above their clearance, and could edit other players' records. The app hides and blocks these normally; a determined, technically minded player could get round it. If your group needs that sealed tight, the full Supabase edition (server-enforced clearance, private journals, server-side dice) is the next step.
