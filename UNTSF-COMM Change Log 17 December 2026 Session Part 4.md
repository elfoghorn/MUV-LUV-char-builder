# UNTSF-COMM Change Log: 17 December 2026 Session, Part 4

Dec 17, 2026

## Overview

A new **Intelligence** page brings every situation report, assessment, bulletin and log together on the campaign's own timeline. Each report opens as a document in the J2 style of the Rassvet H19 assessment: classification banners, reference and date-time group, a bottom-line box, maps with the same symbols and legend, then the text. A summary can be posted to a Discord intelligence channel with the map and a link to the full report. A report can also carry changes for the world map, and Command Authority can apply them, or undo them, from the report.

The build number goes from `b85f1a4d63` (Part 3) to `c9a1e5d207`. There is **one new migration** (`20261217000020_intelligence.sql`).

## What changed

| # | Change | Where |
| --- | --- | --- |
| 1 | **Intelligence page** (Operations): every report by in-world date, newest or oldest first, grouped by month, with the campaign clock marked. You can filter by type (assessments, threat bulletins, logistics, operations, reconnaissance, news, situation reports) and search titles, references and text. Campaign log entries (advances, research, training) are hidden unless ticked | `site/app.js` |
| 2 | **Report pages** at `#intel/<id>`, so a link opens one report directly. Each page has banners in the classification's colour, an optional caveat, the originator, document type and reference, a stamp, a control block (date, date-time group, period, originator, distribution), a bottom-line box with a headline figure, then the figures and the text. Arrows step to the previous or next report | `site/app.js`, `site/index.html` |
| 3 | **Report text** uses light Markdown. A line in capitals on its own is a section heading. It also handles bold, italic, bullets, numbered points, tables and quotes. "High, Moderate, Low confidence" become badges, and times or dates at the start of a line ("01:52:", "6 Mar (D+3):") are picked out | `site/app.js` |
| 4 | **Maps** are drawn from the live world map (land, BETA territory, front lines, hives and bases inside the frame), narrowed by latitude so shapes hold. A map can run past the date line to Alaska. Each map has a graticule, a scale bar, a north arrow and labels that avoid each other. On top go the report's symbols: assault axis, withdrawal, BETA movement, friendly line, furthest advance, front under attack, supply corridor, convoy, sealift, air bridge, river, emergence, BETA contact, friendly position, warning, laser cover (with heavy belt), contested zone, objective and text labels. The legend lists only what the map shows. Fronts at threat 70 or more are drawn red | `site/app.js`, `site/index.html` |
| 5 | **Report editor** (Command Authority) has three tabs. **Report** holds the header fields, bottom line, text and an optional Discord summary. **Maps** holds the bounds, "frame on a zone", layer switches, a live preview, symbols with labels, legend text and points, and "Click on map" to place points. **World map** lists new zones and changes to a zone's threat or status, or a front's threat, trend or status | `site/app.js` |
| 6 | **Who sees what.** Clearance applies as before. A report dated after the campaign clock now stays hidden from players until the clock reaches it. Command Authority can release any report to every player (see 21), or show all future-dated reports from the page | `site/app.js` |
| 7 | **Discord.** "Summary and link" posts the reference, date, classification, bottom line or summary, the first map with its legend as the image, and a link to the report. "Notice only" posts the title band and link without the contents, and is the default above Restricted. Posting again updates the same message, and the page flags a report that has changed since it was posted. You can also copy the text, or download the whole report as an image | `site/app.js` |
| 8 | **World map changes.** **Apply to world map** (Administrator) adds the report's zones (stable ids `zone-intel-<report>-<key>`) and sets the listed fields. It keeps the old values, so **Undo** puts the map back. Changes that match the map already are skipped | `site/app.js` |
| 9 | **Elsewhere.** The menu has Intelligence after Global Situation, for players too, with a new screen switch on Access Control. On Global Situation, report titles open the report and an **All intelligence** button opens the page. Page help covers both pages. A player who signs in from a link lands on the report | `site/app.js` |
| 10 | **Migration 20:** writing `sitreps` now needs Command Authority or a role that can use an Operations page. It used to be any member | `supabase/migrations/20261217000020_intelligence.sql` |
| 11 | **Fonts:** IBM Plex Serif and IBM Plex Sans Condensed for the report document; Barlow, Barlow Condensed and Source Serif 4 for news | `site/index.html` |
| 12 | **Data:** `intelligence/situation-reports-all-import.json` holds the 19 reports, if not loaded yet. `intelligence/intelligence-reports-import.json` adds their types, references and originators, maps for the J4 report, both theatre reports and the 14 March duty log, and the H19 J2 assessment in full, with two maps and its world map changes. `intelligence/Situation Reports.md` is the master copy | `intelligence/` |
| 13 | **Page layout like Global Situation.** The top of the page is a theatre picture (Far East, Europe and Africa, or World) with numbered pins for the latest reports and a key. Below, intelligence reports run down the left and a **News stream** down the right. Command Authority can **Post news** from the page, and share it on Discord | `site/app.js`, `site/index.html` |
| 14 | **J2 document blocks** match the original H19 assessment: numbered sections, KJ- and R- lists, a comparison bar, cards, status grids, notices, checklists and a signature block, written as `::: compare`, `::: cards` and so on in the text | `site/app.js`, `site/index.html` |
| 15 | **Map detail:** grid references, numbered callouts, towns, exact label positions, hive size and labels, and a box on one map showing where the next map sits. The H19 sector map (Fig. 1B) is now redrawn to match the original, on the right geography | `site/app.js`, `intelligence/` |
| 16 | **News reports** open as a UN World Service front page, in the style of the Far East edition: masthead, edition number, release stamp, kicker, headline, standfirst, byline, datelines and desk columns. Lantern and other bulletins use the same layout with their own masthead. News posts to Discord go to a news channel if one is set up | `site/app.js`, `site/index.html` |
| 17 | **World map symbols** match the reports: hives are red diamonds with a dot, bases are blue rectangles, patrols are triangles, and fronts at threat 70 or more are drawn red. The legend and layer switches show the same symbols, on the Campaign Map, Global Situation and everywhere else the world map appears | `site/app.js`, `site/index.html` |
| 18 | **Global Situation redesigned.** The four number cards are replaced by the global situation map, with the same symbols and numbered report pins as the Intelligence page (the global threat index moves into the line under the title). The BETA fronts table is replaced by **UN news**, each story with its summary. **Situation reports** now show a summary of each report instead of the full text, and the title opens the full report. Command Authority still edits front threat and trend, in a fold-out panel under the reports. Page help is updated | `site/app.js`, `site/index.html` |
| 19 | **Fuller reports.** The 16 earlier reports now carry their full original texts from the campaign archive and the Lantern bulletin, with more detail added: control blocks (reference, date-time group, distribution), bottom lines and summaries, tables, timelines and numbered sections. Six reports gain maps: the Volkova patrol, the ORS-11/212 seismic routes, the H19 assault on 3 and 6 March, the Kolyma road cut and the relaid San'in section. *The Lantern, No. 8* is now the full four-page bulletin, retitled "Kagaribi Squadron is nearly sixteen". The UNWS edition and the H19 J2 assessment are unchanged | `intelligence/` |
| 20 | **The fall of H19**, two new reports dated 18 March 2012 and held from players until then: J2 Intelligence Summary 12/078 (Restricted, with two maps and world map changes: H19 cleared, Amur Positions and the Rassvet front calmer, a Soviet depot at Yakutsk) and a UN World Service story. GM notes for the Yakutsk counter-attack are in `intelligence/2012-03-18 Fall of H19/` | `intelligence/` |
| 21 | **Release to all players.** Every report keeps its classification marking, and Command Authority decides when players can read it. On a report, **Release to all players** opens it to every player whatever its clearance or date, and **Release and post to Discord** does both at once. On the Intelligence page, **Release to players** lists every report not yet released, with **Tick all up to the campaign clock** and **Release selected**. A released report shows a Released chip, and its footer reads "Released to all UNTSF-COMM personnel on (date). Marked (classification)". **Withdraw release** puts clearance back. Unreleased reports work as before | `site/app.js`, `site/index.html` |
| 22 | **One campaign clock.** The campaign date and the current Date and Weather card now always show the same day. Advancing from Global Situation or Date and Weather, or setting the date in System Administration, makes a card for the new day current: a card already prepared for that day if there is one, otherwise the current card carried forward (same place, weather and time, with sun and moon worked out again) and flagged so you can check the weather. Making a card current, or changing the date on the current card, moves the clock to that day: forward up to 90 days runs the days in between as Advance does, and anything else sets the date. Every confirmation says what will happen to the clock. If the two already disagree, Global Situation and Date and Weather show Command Authority a notice with buttons to line them up | `site/app.js`, `site/index.html` |
| 23 | **Ground that changes hands.** A report's world map changes can now include areas cut out of the BETA-controlled territory, so the red hatching goes from that ground when the report is applied, and **Undo** puts it back. The cut is worked out on the day against the territory as it stands, with the polygon-clipping library (MIT), now kept in `site/vendor/`. Report maps have a new symbol for an area now under friendly control. A report can also be set to **apply by itself when the campaign clock reaches its date**: advancing or setting the clock (or moving Date and Weather) puts it on the world map, if the Administrator is the one moving the clock. The 18 March H19 summary does both, for the Rassvet salient and the Amur basin around H19 | `site/app.js`, `site/index.html`, `site/vendor/` |
| 24 | **Fix:** when a report changed two fields of the same zone or front (H19's status and threat, or a front's threat and trend), only the last one stuck. Each change now builds on the one before | `site/app.js` |
| 25 | SETUP.md: the `DISCORD_WEBHOOK_INTELLIGENCE` webhook, and what the database enforces | `SETUP.md` |

## To deploy

1. Unzip over the repo (keep your own `site/config.js`), commit and push. GitHub runs migration 20.
2. In Cloudflare, add `DISCORD_WEBHOOK_INTELLIGENCE` with the webhook for your intelligence channel.
3. In System Administration → Restore from backup, keeping "Update only the fields in this file", load `intelligence-all-reports-import.json`. It holds everything in one file. (If you already loaded the earlier files, loading this one on top is safe: it only updates the fields it holds.)
4. To release the H19 assessment, open it, **Edit report**, and set Classification to Secret. Don't load the old HOLD file: it would put back the shorter text.

## Tested

In a browser, against a stand-in database and Discord relay:

- The timeline, filters, search and campaign clock for Command Authority and for a Restricted player.
- Report pages, including deep links and signing in from a link.
- Holding future-dated reports, releasing one report (including a Top Secret one) and releasing a batch, then a Restricted player reading them.
- The editor's three tabs, including clicking the map to place points.
- New reports.
- Discord summary with map image, update in place, and notice mode.
- Copy text and report image download.
- Apply and undo world map changes.
- Report links on Global Situation, and page help.
- Every updated report, its maps and its summary on Global Situation.
- The campaign clock and Date and Weather moving together: advancing, making a card current, editing the current card's date, setting the date back, and lining them up after they had drifted.
- The redesigned Global Situation page for a player and for Command Authority.
- The new page layout, news stream and Post news, the UNWS front pages, the H19 sector map, and the restyled symbols on the Campaign Map.
- Every page for both roles, and a 390 px phone width.

There were no page errors.
