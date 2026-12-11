# UNTSF-COMM Change Log: 11 December 2026 Session

Dec 11, 2026

## Overview

This session added a **Date and Weather** page. It shows everyone the campaign's date, time and place and what the weather's like outside, and Command Authority can post it to Discord and update that post. The session also added campaign timeline tracking to the repository. The build number is now `a7c31e2f04`. One new migration (17) makes the new `weather` collection writable by Command Authority only. It runs automatically when you push (Actions → Set up database); check the run has a green tick.

**To deploy:**

1. Copy the zip's contents over your repository, keeping your own `site/config.js`.
2. Commit and push. Cloudflare rebuilds the site, and the database workflow applies migration 17.
3. Hard-refresh with Ctrl + Shift + R. On a phone, close the app fully and reopen it.
4. Load the first two cards: *System Administration → Restore from backup* → `timeline/date-and-weather-cards.json`, keeping **Update only the fields in this file**. This makes 5 March (FIRST LIGHT) current and prepares 14 March, 01:52 (the opener) without showing it to players.
5. Optional, for posting: in Cloudflare add a webhook secret named `DISCORD_WEBHOOK_DATE_AND_WEATHER` for the channel players should check, then **Retry deployment** (SETUP.md → Discord → Date and weather).

## Change log

| # | Change | What it does | Files |
| --- | --- | --- | --- |
| 1 | Date and Weather page | A new page for everyone, in the menu under Notifications. It shows the current card: the date and time (JST), the place, what the unit is doing, the sky, conditions, temperature (now, high, low, feels like), wind and gusts, cloud, visibility, sea, sunrise and sunset, moon, and an "Outside" description. Below it, players see the earlier days. | `site/app.js`, `site/index.html` |
| 2 | Date in the top bar | A chip in the top bar shows the weather icon, the date, the time and the temperature on every page, and opens the Date and Weather page. On phones it shrinks to the icon. | `site/app.js`, `site/index.html` |
| 3 | Dashboard strip | The current date, place and weather sit at the top of each player's dashboard. | `site/app.js` |
| 4 | Card editor | Command Authority writes cards in a drawer: date, time, place, what the unit's doing, a picker for the sky (11 kinds) and the moon (8 phases), temperatures, wind, cloud, visibility, sea and the Outside text. **New card** starts from the current place; **Next card from this one** copies the current card one day on. | `site/app.js` |
| 5 | Sun and moon worked out | **Work out from the date and place** fills sunrise, sunset (JST) and the moon phase from the card's date and time and a zone's (or typed) latitude and longitude. New cards fill them in by themselves. | `site/app.js` |
| 6 | Current and prepared cards | One card is current, and that's the one everyone sees. Cards can be written ahead and stay hidden from players (**Prepared**) until **Make current** or **Save and make current**. Every card that has been current stays in the players' log. | `site/app.js` |
| 7 | Campaign date check | If the current card is later than the campaign date, the page says how many days behind the campaign is and offers **Advance the campaign**, which runs supply, research, training and production as usual. A card set before the campaign date (a lead-up or flashback) leaves the date alone. | `site/app.js` |
| 8 | Post to Discord and update in place | The card is posted as an embed (coloured by the sky) through the site's relay. Posting again with **Update on Discord** edits the same message; **Post as a new message** starts a fresh one for a new day. If the message was deleted on Discord, a new one is posted. The channel is chosen by name (*weather*, *date*, *clock*, *calendar*) or picked once and remembered. | `site/app.js` |
| 9 | Update when saved | With **Update the Discord post when I save this card** ticked, saving a card that's already on Discord updates its message straight away. The page flags a card that has changed since it was posted. | `site/app.js` |
| 10 | Copy and download | **Copy text for Discord** gives the card as Discord Markdown (under 2,000 characters) for posting by hand; **Download image** saves it as a PNG in the house style. | `site/app.js` |
| 11 | Command Authority only | Migration 17 adds `weather` to the collections only Command Authority can change. Players can read the cards; the app shows them the current card and the ones that have been current. | `supabase/migrations/20261211000017_date_and_weather.sql` |
| 12 | Starter cards | `timeline/date-and-weather-cards.json`: Monday 5 March 2012, 08:00 at Yokohama in rain (current) and Wednesday 14 March 2012, 01:52 on the San'in line west of Yonago (prepared). | `timeline/date-and-weather-cards.json` |
| 13 | Campaign timeline tracking | `Campaign Timeline.md` is the GM tracker: the campaign clock, a FIRST LIGHT stage tracker, a date and weather log, every dated event marked Public or GM, and the list of what players don't know yet. `timeline/discord/` holds the player timeline posts and Markdown date and weather cards. | `Campaign Timeline.md`, `timeline/discord/*` |
| 14 | Backups | Date and weather cards are included in the *Missions and reports* backup bundle. | `site/app.js` |
| 15 | Discord set-up notes | SETUP.md explains the `DISCORD_WEBHOOK_DATE_AND_WEATHER` webhook and the update-in-place buttons. | `SETUP.md` |
| 16 | Build number | `a7c31e2f04`, so browsers and the offline helper pick up the new files. | `site/index.html`, `site/sw.js` |

## Tested

In a browser against a stand-in database and Discord relay: the page, the top bar chip and the dashboard strip for players and Command Authority, on desktop and phone sizes. Also tested: prepared cards hidden from players; copy text; first post, update in place, saving with an automatic update, posting as a new message, and reposting after the message was deleted; making a card current and advancing the campaign 9 days; the editor's pickers and the sun and moon fill; and the image download. No page errors.
