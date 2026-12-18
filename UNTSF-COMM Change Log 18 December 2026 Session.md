# UNTSF-COMM Change Log 18 December 2026 Session

## Mission briefings

The Operation ZASLON briefing is now the standard for every mission briefing, built in the app.

| # | Change | Files |
| --- | --- | --- |
| 1 | **Full mission briefings.** A mission can carry a briefing document in the house style: classification banners, header, a mission box, numbered sections written like intelligence reports, numbered figures and a sign-off. It's shown on the mission's Briefing page in place of the old plain text | `site/app.js`, `site/index.html` |
| 2 | **Figures the app draws**: the theatre map (the live world map with the briefing's symbols, using the intelligence map engine), a sector map (terrain bands, phase lines with tags, unit symbols, BETA axes, laser zones, routes, places, a map break), phase panels on the same ground, a command chart from an indented list, a timeline that keeps its labels apart, a cross-section, the laser threat and AL window, and a cavern strike diagram | `site/app.js` |
| 3 | **Briefing editor** (Build the briefing / Edit briefing on the Briefing page and in the mission editor), with tabs for the document, theatre map, sector map, phases, chart and timeline, diagrams and a preview. Ground presets for river valley, coast, city, open plain and mountain pass. Symbols are added from presets and placed by clicking the map | `site/app.js`, `site/index.html` |
| 4 | **Discord, like intelligence reports.** For a mission with a briefing, Post to Discord sends the mission, a summary and the main engagement map, with a link that opens the full briefing in the app. Update the Discord post edits the same message. Missions without a briefing post the mission plan as before | `site/app.js` |
| 5 | Player mission cards show the briefing's mission statement | `site/app.js` |
| 6 | **Operation ZASLON**: the import (`operations/zaslon/zaslon-import.json`) now holds the full Kagaribi briefing as the first briefing, plus J2 Warning Report 12/011 and the console session. The mission type is `defence`. GM pack in `operations/zaslon/`, the warning report in `intelligence/2012-03-24 Yakutsk warning/` | `operations/`, `intelligence/` |
| 7 | SETUP.md (Mission briefings) and `operations/README.md` (the `brief` fields) | `SETUP.md`, `operations/README.md` |

## To deploy

1. Copy the files from the zip over the repository and push. There's no database change.
2. Load `operations/zaslon/zaslon-import.json` with System Administration → Restore from backup, keeping "Update only the fields in this file". If you loaded the earlier ZASLON file, this one updates the same mission and adds its briefing.
3. Open Operation ZASLON → Briefing page to check it, then assign Kagaribi and brief the mission or post it to Discord when you're ready.
