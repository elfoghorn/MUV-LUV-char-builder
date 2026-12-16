# UNTSF-COMM Change Log: 16 December 2026 Session

Dec 16, 2026

## Overview

This session added **actions** to the Combat Console. TSFs are mobile fire platforms, so each eishi in the roster declares two things for the turn: an **attack style** (Press the attack, Aimed fire, Full burst, Charge in) and a **movement or stance** (Evasive action, Take cover, Boost and reposition, and so on). Both count together on every roll: an eishi can lay down aimed fire while taking evasive action. Each adds to some rolls and costs on others, and the console counts them automatically. Command Authority can change the numbers, rename or hide the built-in actions and add new ones. The build number is now `b81d4c6a27`. There's no new migration: actions are saved in the console library record, which only Command Authority can change already.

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
| 11 | Build number | `b81d4c6a27`, so browsers and the offline helper pick up the new files. | `site/index.html`, `site/sw.js` |

The Tactical map keeps its own orders and combat options, as before. Actions apply to the rolls in the **Roll** box.

## Tested

Tested in a browser against a stand-in database, with four eishi in Type-94s, on desktop and phone sizes:

- Every action on the Check, Manoeuvre, Attack and damage, BETA attack and Initiative tabs, with attack styles and movements combined.
- Aimed fire halving the shots; Charge in falling back to the gun when no blade could reach.
- Take cover against Laser classes; Cover a wingman giving the wingmate the bonus.
- Evasive action together with the evasive checkbox, without stacking.
- The roll call, copy text and round image.
- Everyone's attack, Everyone's move and Clear actions.
- In the library: editing, hiding, adding a new attack style, saving, and resetting the built-in actions while keeping the new one.

There were no page errors.
