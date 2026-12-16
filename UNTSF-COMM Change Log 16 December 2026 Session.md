# UNTSF-COMM Change Log: 16 December 2026 Session

Dec 16, 2026

## Overview

This session added **actions and action points** to the Combat Console: each eishi declares an attack and a movement each turn, paid for from 2 action points (standard movement is free, an attack costs 1, lock-on weapons such as missiles cost 2), and the console counts them on every roll. Attacks with several shots now use the **average** of the dice. It also added the **in-world week** to Date and Weather (with a weekly Discord post), a **Help** button on every page, a much shorter **three-step character application**, and an 11-post **combat guide** for Discord, and a way for Command Authority to **delete applications in progress**. The build number is now `d5a2e8c741`. There's **one new migration**, `supabase/migrations/20261216000018_gm_deletes_application_drafts.sql`, which lets Command Authority delete applications in progress. It applies automatically when you push, like the others.

**To deploy:**

1. Copy the zip's contents over your repository, keeping your own `site/config.js`.
2. Commit and push. Cloudflare rebuilds the site.
3. Hard-refresh with Ctrl + Shift + R. On a phone, close the app fully and reopen it.

## The baseline actions

**Attack style** (one per eishi)

| Action | To hit | Evade | Checks | Notes |
| --- | --- | --- | --- | --- |
| Press the attack | +10 | −10 | | |
| Aimed fire | +15 | −5 | | Guns only, half the shots |
| Full burst | −10 | | | Guns only, twice the shots |
| Charge in | +15 | −15 | +10 close combat | Blades only; picks a blade when one is in reach |

**Movement and stance** (one per eishi, on top of the attack style). Eishi are trained to fire on the move and the fire-control computer leads the target for them, so every movement helps the attack as well as the defence.

| Action | To hit | Evade | Checks | Initiative | Notes |
| --- | --- | --- | --- | --- | --- |
| Evasive action | +5 | +20 | +5 movement | | Counts as the BETA attack tab's evasive action, so the two never stack |
| Take cover | +10 | +10 | −10 movement | | +15 more to evade Laser classes; a steady firing platform |
| Guarded | +5 | +10 | | | |
| Cover a wingman | +5 | +5 | | | Element wingmate gets +10 to evade |
| Boost and reposition | +5 | +10 | +10 movement | +2 | |
| Hold formation | +5 | +5 | +10 formation | | |
| Scan and assess | +10 | | +15 awareness | +3 | Shared target data |

For example, Aimed fire with Evasive action is +20 to hit (+15 + 5) with half the shots, and +15 to evade (−5 + 20).

"Evade" comes off the BETA's chance to hit. "Movement" checks are manoeuvring, TSF handling and mobility; a combined check counts if either half matches.

## Change log

| # | Change | What it does | Files |
| --- | --- | --- | --- |
| 1 | Two action pickers in the roster | The **Modifier · Actions** column has an **Attack** and a **Move** drop-down under each eishi's modifier. A line under each says what it does to the roll on the open tab (for example "+15 to hit, shots ×0.5 (guns)" on Attack, or "+20 to evade · covered by Kagaribi 02 (+10)" on BETA attack). | `site/app.js`, `site/index.html` |
| 2 | Actions stay set | Actions stay on the eishi until you change them, so they count on initiative, the attack and the BETA attack in the same turn. **Everyone's attack**, **Everyone's move** and **Clear actions** sit above the roster. Resetting damage leaves actions alone. | `site/app.js` |
| 3 | Counted on every roll, together | Checks, manoeuvre stages, attacks (to hit and number of shots), BETA attacks (evasion, laser evasion, a wingmate's cover) and initiative all include both actions, each listed separately in the result's **Why** as "Action: …". Dice rolls ignore actions. | `site/app.js` |
| 4 | Graded exercises left alone | Graded exercise stages don't use actions, because the route and risk already do that job there. Ordinary manoeuvres do. | `site/app.js` |
| 5 | Numbers already included | The number each eishi needs (above the own-rolls box, and in **Copy roll call**) already includes their actions. The roll call shows them in brackets, such as "(Aimed fire + Evasive action)". | `site/app.js` |
| 6 | Shown in every output | Each result shows the eishi's actions in the round on the page, in **Copy text** (in italics after the name) and on the round image (in blue under the machine). | `site/app.js` |
| 7 | Cover a wingman | Gives the element wingmate +10 to evade. Pairs follow the roster order (1 and 2, 3 and 4) unless the Element column has been set. The roster says who each eishi is covering. | `site/app.js` |
| 8 | Weapon choice follows the action | With **Best for the range**, an action for guns or for blades picks that kind of weapon if one can be used. If not, the action's attack bonus doesn't apply and the result says so. | `site/app.js` |
| 9 | Actions library | **Actions** (above the roster) opens a drawer where Command Authority can change any action's name, kind (attack style or movement and stance), description and numbers (to hit, which weapons, shots ×, evade, extra against lasers, wingmate evade, checks and which kind, initiative), untick an action to hide it, add new actions and delete its own. **Built-in actions back to the defaults** resets only the built-in ones. The changes apply to every session. | `site/app.js`, `site/index.html` |
| 10 | Evasive checkbox renamed | The BETA attack tab's checkbox is now **Everyone takes evasive action**. Eishi already on Evasive action don't get the bonus twice. | `site/app.js` |
| 11 | Volleys use the average | An attack with more than one shot now adds up all the dice and takes the average. If the average reaches the eishi's number, every shot lands; if not, the volley misses. This applies on the Attack and damage tab and on the tactical map. Results show the sum and the average (for example "10 + 90 + 80 = 180, average 60 vs 38+"), and the roll call and turn call tell players their dice are averaged. A single shot works as before. | `site/app.js` |
| 12 | Combat guide for Discord | Eleven numbered posts in `combat/discord/` that explain combat to players: rolling, how to post a turn, attack styles, movement, the turn sequence, damage and ejection, manoeuvres, the battlefield, the BETA, and pinning, latching and wild cards. Each is under Discord's 2,000-character limit. | `combat/discord/*.md` |
| 13 | Action points | Each eishi has **2 action points** a turn. Standard movement is free; a standard attack costs 1; a **lock-on weapon** (anything in a missile container, shoulder missile pack or knee container mount, or a guided round) costs 2; and every attack style and movement action shows its cost (Aimed fire and Charge in 2, Press the attack and Full burst 1, Boost and reposition 2, the other movements 1). The attack drop-down has **Hold fire** (free). The roster shows each eishi's points as pips and "2/2 AP", and each option shows its cost. | `site/app.js`, `site/index.html` |
| 14 | Staying within budget | Choosing an action that goes over budget changes the other one and says so: picking a costly movement turns the attack into a standard attack or Hold fire, and picking a costly attack turns the movement back to standard. At roll time, an eishi without the points to lock on fires their best weapon that doesn't need a lock, and a style they can't afford becomes a standard attack; the result says why. Each attack's **Why** ends with the points spent. | `site/app.js` |
| 15 | Boost and reposition reworked | It now uses both action points (no attack) and gives +20 to evade, +15 to movement checks and +3 initiative. | `site/app.js` |
| 16 | Lock-on weapons on the Attack tab | The weapon choice has a new **Lock-on weapons (missiles)** option. | `site/app.js` |
| 17 | Action point rules in the library | The Actions drawer has the points per turn, the cost of a standard attack and of a lock-on attack, and an **Action points** field on every action. | `site/app.js` |
| 18 | The week on Date and Weather | Under the current card, a week view shows the in-world week we're playing (Monday to Sunday), with each day's weather, high and low, and card time, and **Today** highlighted. Arrows move between weeks. Players see the days that have been played; Command Authority also sees prepared days (dashed) and can choose a day to write or edit its card. | `site/app.js`, `site/index.html` |
| 19 | The week on Discord | **Post the week to Discord** posts the week as one embed (week number, dates, each day's weather and what the unit was doing, with ▶ on today). Saving a card in that week, or making one current, updates the same message when automatic updates are on. **Show prepared days as a forecast** adds prepared days marked *(forecast)*. The week can also be copied as text or downloaded as an image. Each week's post is kept in the weather settings. | `site/app.js` |
| 20 | Help on every page | A **Help** button at the top right of each player page (and the Combat Console and Date and Weather for Command Authority) opens a short guide: what the page is for, what to do on it, and a note on each section. Sections with a note get a small **?** by their heading, which opens the guide at that section. The guide links to the full User Guide. Staff-only notes are hidden from players. | `site/app.js`, `site/index.html` |
| 21 | Phone layout fix | The Date and Weather page no longer runs wider than a phone screen. | `site/index.html` |
| 22 | Quick application: three steps | The character application is now three steps instead of eight: **Who they are** (eishi or support, name, callsign, Discord username, nation, who they serve with, preferred role, date of birth), **Their story** (their story and why they serve, both still required, then the posting choice when posts are open) and **Roll and submit** (the experience bracket and roll, the first-TSF note, the summary, a checklist of the three steps and the declaration). A new eishi sees 7 boxes on step one and 2 on step two. | `site/app.js`, `site/index.html` |
| 23 | Extra detail folded away | Everything else is still there, folded into optional sections players can open: **Add more detail** (place of birth, face claims, native-script name, alias, other nationalities, blood type, height, languages, distinguishing marks, years of service), **Tell us more** (the other service and background chapters, next of kin, family location), **Qualifications**, **J2 background (private)** and **Insignia and portrait**. A fold opens itself when Command Authority has left a note on a section inside it. | `site/app.js`, `site/index.html` |
| 24 | Nothing changes underneath | Each page is built from the old steps, so drafts (including ones saved on the old form, which open on the matching page), saving, the checks, Command Authority's section notes and review, the Applications page and the submitted record all work as before. Support staff still skip the roll. The User Guide's "Enlisting a character" section describes the new form. | `site/app.js` |
| 25 | Delete applications in progress | The Applications page has a **Delete** button on every application being written, and **Delete this application** in its panel, each with a confirmation. The draft is removed from the player's storage; for a player revising a sent-back application, only the revision goes and their submitted record stays. Each deletion is audited. | `site/app.js`, `site/bridge.js`, `site/index.html` |
| 26 | The deletion sticks | Each deletion is noted in settings, so the player's device drops its local copy of the draft instead of putting it back. A player who has the form open when it's deleted is taken out of it and told Command Authority removed it. A new application started afterwards is unaffected. | `site/app.js` |
| 27 | Database permission | A new migration lets Command Authority (and only them) delete application drafts in players' private storage. Nothing else in private storage can be touched. | `supabase/migrations/20261216000018_gm_deletes_application_drafts.sql` |
| 28 | Build number | `d5a2e8c741` (was `a7c31e2f04` at the start of the session), so browsers and the offline helper pick up the new files. | `site/index.html`, `site/sw.js` |

The Tactical map keeps its own orders and combat options, as before. Actions apply to the rolls in the **Roll** box.

## Tested

Tested in a browser against a stand-in database, with four eishi in Type-94s, on desktop and phone sizes:

- Every action on the Check, Manoeuvre, Attack and damage, BETA attack and Initiative tabs, with attack styles and movements combined.
- Aimed fire halving the shots; Charge in falling back to the gun when no blade could reach.
- Take cover against Laser classes; Cover a wingman giving the wingmate the bonus.
- Evasive action together with the evasive checkbox, without stacking.
- Action points: going over budget from either drop-down, Hold fire, everyone set to Boost and reposition, lock-on with and without the points, missiles falling back to the gun, and changing the budget to 3 in the library.
- The week view as Command Authority and as a player, posting the week and its automatic update when the current card changed, the forecast option, week navigation, and writing a card from an empty day.
- Help buttons and section notes on every player page, the Combat Console and Date and Weather, opening at the right section, on desktop and phone.
- The quick application end to end as a new eishi (filling in, the folds, the roll, the declaration and submitting, which created the pending record and its approval request), as support staff, from a draft saved on the old form, and at phone size.
- Deleting applications in progress from the table and from the panel, the player's device dropping its local copy afterwards (and keeping a newer one), and a player with the form open being taken out of it.
- Volleys with entered rolls (passing and failing averages, including a fractional average) on the console and on the tactical map.
- The roll call, copy text and round image.
- Everyone's attack, Everyone's move and Clear actions.
- In the library: editing, hiding, adding a new attack style, saving, and resetting the built-in actions while keeping the new one.

There were no page errors.
