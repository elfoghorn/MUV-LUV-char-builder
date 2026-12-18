# UNTSF-COMM Change Log: 18 December 2026 Session, Part 2

## TSF specification sheets

Every frame in the catalogue now has its own specification sheet, built in the house style of the intelligence reports and mission briefings, with the prime manufacturer's colours and mark on the masthead.

| # | Change | Files |
| --- | --- | --- |
| 1 | **Specification sheet page** at `#tsf/<variant id>`: classification-style banners (green for open frames, amber for restricted, red for Command Authority issue), the manufacturer masthead with designation, a J2-style header and access stamp, a control strip (reference, variant, generation, role, origin, production, machines on the register), Figure 1 with the frame art, a performance box with base statistics and the base rating, then numbered sections for the development record, mounts and factory fit, and variants on record | `site/app.js`, `site/index.html` |
| 2 | **Frame art** comes from the Artwork library: the variant's own artwork, else a published sibling's, else "No artwork on file" | `site/app.js` |
| 3 | **Ways in**: Specification sheet on every frame drawer (Equipment Catalogue, TSF Directory, TSF Database model record), Frame specification on a machine's technical record, and links between variants on each sheet. Arrows step through the catalogue in order | `site/app.js` |
| 4 | **Print or save as PDF** (A4) and **Copy link** for Discord. Players see Request allocation on sheets they can request | `site/app.js` |
| 5 | **Manufacturer marks and colours**: preset marks for the ten canon makers, a monogram for the rest. Manufacturer Registry shows each maker's mark, and the maker's record has Mark and colour (brand colour, uploaded mark, reset to preset). Stored on the manufacturer record as `brandColour` and `logoAssetId`, no database change | `site/app.js`, `site/index.html` |
| 6 | Frame cards in the catalogues and TSF Database carry the maker's colour along the top edge | `site/app.js`, `site/index.html` |
| 7 | Help text for the new page, SETUP.md section (TSF specification sheets) | `site/app.js`, `SETUP.md` |
| 8 | Build number `e2a6c9f417` (was `d18e7b2c41`) | `site/index.html`, `site/sw.js` |

Visibility follows the catalogue exactly: every published frame shows, and restricted and Command Authority issue frames say so and can't be requested from the sheet.

## To deploy

1. Copy the files from the zip over the repository and push. There's no database change.
2. Hard-refresh (Ctrl+Shift+R), or close and reopen the app on a phone.
3. Open any frame in the Equipment Catalogue and choose **Specification sheet**.
4. Optional: open makers without a preset in **Manufacturer Registry** and set their colour or upload a mark.
