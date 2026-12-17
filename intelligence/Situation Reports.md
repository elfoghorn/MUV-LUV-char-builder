# Situation reports: master copy

Collected on 17 December 2026 (updated the same day with ten more reports from the project chats) from this project's chats, its published docs and the app repo. **Part A** goes in the app. **Part B** is Kagaribi's training reports. **Part C** is GM-only. **Part D** lists what still needs a decision or an update.

## Index

| # | Report | In-world date | Clearance | App |
| --- | --- | --- | --- | --- |
| 1 | Debrief: Blagoveshchensk (Volkova patrol) | 2011-09-19 | Confidential | Import file |
| 2 | Orbital Reconnaissance Summary ORS-11/212 | 2011-10-30 | Secret | Import file |
| 3 | J2 Assessment 12/014: The Silence and After | 2012-02-09 | Secret | Import file |
| 4 | Threat Bulletin 12-03: New BETA Strains | 2012-02-20 | Restricted | Import file |
| 5 | J4 Situation Report 12/07: The Starving War | 2012-02-24 | Restricted | Import file |
| 6 | Theatre Report, Part Two: Global Status | 2012-03-01 | Restricted | Import file |
| 7 | Theatre Report, Part One: Operation Rassvet and H19 | 2012-03-01 | Restricted | Import file |
| 8 | Soviet assault on the Blagoveshchensk Hive (H19) begins | 2012-03-03 | Unclassified | Import file |
| 9 | Threat Bulletin 12-03, Supplement A: The Gleaner | 2012-03-04 | Restricted | Import file |
| 10 | Kolyma road cut again (Rassvet corridor) | 2012-03-05 | Restricted | Import file |
| 11 | H19: BETA surface behind the Soviet assault | 2012-03-06 | Restricted | Import file |
| 12 | Soviet Alaskan Command declares about 30% losses at H19 | 2012-03-08 | Unclassified | Import file |
| 13 | San'in line: km 214–231 relaid | 2012-03-09 | Unclassified | Import file |
| 14 | The Lantern, No. 8: Kagaribi stands up | 2012-03-10 | Restricted | Import file |
| 15 | Threat Bulletin 12-03, Supplement B: The Borer | 2012-03-11 | Restricted | Import file |
| 16 | UN World Service, Far East edition, 12 March 2012 | 2012-03-12 | Unclassified | Import file |
| 17 | Operations Log: Lantern Train, San'in line | 2012-03-14 | Restricted | Import file |
| 18 | UN World Service: Tunnelling BETA blamed for rail collapses | 2012-03-14 | Unclassified | Import file |
| 19 | J2 Assessment 2012-0317: Soviet Losses in the Assault on H19 | 2012-03-15 | Top Secret | **Import file, hidden** (Top Secret) |
| 20 | Simulation 01: Convoy SD-114 | Not recorded | – | Not a sitrep |
| 21 | Spark flight JIVES session | Not recorded | – | Not a sitrep |
| 22 | Exercise FIRST LIGHT | 2012-03-05 | – | Belongs on its mission |

Everything in Part A is in `situation-reports-all-import.json`. The H19 J2 assessment comes in as Top Secret, so only Command Authority sees it. To release it, load `HOLD-j2-h19-assessment-import.json` or set it to Secret in the app.

Not copied here: the archive's activation order, staff briefing, letters and track foreman's memo. They're background documents, and they're still in the [Starving War Archive](https://claude.ai/artifact/KQp6orGxsU66rJa9rx3vBv).

# Part A: Reports for the app

## 1. Debrief: Blagoveshchensk (Volkova patrol)

**Date:** 2011-09-19 · **Clearance:** Confidential · **Source:** Starving War Archive (Debrief: Blagoveshchensk)

Soviet Army, Siberian Front. Reconnaissance debrief, Snr Lt Volkova D. A., 41st Independent Reconnaissance Squadron. Obtained by UNFEC J2 through liaison. Translated.  

- Patrol reached 4 km from the H19 monument. No BETA seen, not even Soldier class. No laser fire. Monument cold, with frost on it.
- Two visible entrances closed, not collapsed: filled with fresh hive-wall material.
- A regular hum felt through the frame on landing, "like standing on top of a ship's engine room".
- Pilot's assessment: "It isn't empty. It's busy somewhere we can't see. I would not move the front up to it."

J2 note: Siberian Front command cited this patrol on 25 September as confirming H19 "inactive and approachable". Volkova's assessment was left out.  

## 2. Orbital Reconnaissance Summary ORS-11/212

**Date:** 2011-10-30 · **Clearance:** Secret · **Source:** Starving War Archive (Orbital Reconnaissance Summary)

UN Space Command, Orbital Reconnaissance Directorate. UN SECRET. Covers BETA inactivity from 9 February 2011. Sources: reconnaissance constellation, Deep Seismic Array (Britain, Rhineland, Korea, Japan, Taiwan, Alaska), long-range TSF patrols.  

- Feb: surface movement stops at every monitored hive within 48 hours.
- Mar: hive monument heat output falls 30–60%, most at the Successor (southern Urals).
- Apr–May: tunnelling below 4 km at the Successor, deeper than ever recorded.
- Jun: main halls of several European and Chinese hives partly empty. BETA mass near the surface down by more than half; the rest unaccounted for.
- Jul: low-frequency activity spreading outward from hives at 1–2 km depth on new routes.
- Aug: movement beneath the Sea of Japan and the Bohai Sea, confirmed by navy sonar.
- Sep: entrances sealed with fresh material at Blagoveshchensk and two sites in China.

Analyst comment: the July routes lead to no front line. They run beneath transport routes behind human lines, including two Compact rail corridors and the approaches to three ports. Recommend passing to logistics commands urgently.  
Directorate note: assessed as a probable artefact of the seismic model. Not forwarded. Review Q1 2012.  

## 3. J2 Assessment 12/014: The Silence and After

**Date:** 2012-02-09 · **Clearance:** Secret · **Source:** [Starving War Archive](https://claude.ai/artifact/KQp6orGxsU66rJa9rx3vBv)

UN Far East Command, J2 (Intelligence). UNFEC SECRET. Distribution: Commander UNFEC; CO 77th Tactical Evaluation Battalion; [redacted].  

### Key judgements

1. The cessation of BETA offensive activity between February and November 2011 was coordinated across every known hive and began within a 48-hour window. High confidence. This is not consistent with the post-2002 model of an uncoordinated hive network.  

2. Five previously unknown BETA strains have been confirmed since November 2011. All appear designed for attacks on infrastructure. None has been observed engaging TSF units by choice. High confidence.  

3. Deliveries under the Reconstruction Compact to the Eurasian front fell by approximately 55% between November 2011 and January 2012. In Japan, the San'in line has been cut on eleven separate occasions in the same period. High confidence.  

4. BETA target selection correlates with the operational value of a target rather than its exposure. Repeatedly, a lightly guarded site of low importance has been bypassed in favour of a better-guarded site on which more depends. Moderate confidence. J2 does not currently have an explanation for how the BETA are making this distinction.  

5. Several eishi reports describe a large BETA form, distinct from known classes, holding position away from engagements. J2 has designated it Conductor for reporting purposes. Low confidence. No photograph or remains exist.  

### Comment

J2 cannot rule out that BETA targeting is being informed by human sources, directly or otherwise. This line of inquiry was raised in Assessment 11/229 and has since been restricted at the request of [redacted]. J2 notes the restriction for the record.  

### Recommendation

A dedicated evaluation unit should be formed to engage the new strains under controlled conditions, recover specimens and develop counter-doctrine. Yokohama is the obvious location. See activation order UNFEC/OPS/2012/003.

## 4. Threat Bulletin 12-03: New BETA Strains

**Date:** 2012-02-20 · **Clearance:** Restricted · **Source:** [Starving War Archive](https://claude.ai/artifact/KQp6orGxsU66rJa9rx3vBv)

> **Note:** The archive post carries no classification. It is set to Restricted here to match its two supplements.

UNFEC Threat Bulletin 12-03. All sizes estimated from eishi reports and partial remains.  

The following strains have been confirmed since November 2011. Effective counter-tactics have not yet been established. All sightings are to be reported to Yokohama with gun-camera footage where available.  

- Gleaner (3 m; groups of 50–200): cuts rail, pipelines and cables at many points in one night. Too small and numerous for 120 mm fire. Disperses when engaged.
- Borer (25 m): tunnels beneath track beds and defended sites. Rarely surfaces. Tunnel collapses are usually the first sign.
- Hush (8 m): rhythmic ground-striking that masks seismic detection. Always found near Borer activity.
- Raider (6 m): fast attacks on road convoys; withdraws before reinforcements arrive. Faster than the Destroyer class over open ground.
- Siphon (15 m): consumes fuel, metal and stores at depots. Heavily armoured. Leaves nothing recoverable.
- Conductor (size unknown): reported holding position away from engagements. UNCONFIRMED. Designation for reporting purposes only.

## 5. J4 Situation Report 12/07: The Starving War

**Date:** 2012-02-24 · **Clearance:** Restricted · **Source:** Starving War Archive (The Starving War: Logistics Situation Report)

UN Far East Command J4 (Logistics). UNFEC RESTRICTED.  

Since 5 November 2011 the BETA have attacked the supply system behind every front in the theatre and not one fortified position. It is working.  

Pattern: rail undermined from below (Borer) and cut in many places at once (Gleaner), 3–6 days to repair a section; depots entered from below and emptied (Siphon); convoys hit at speed (Raider); BETA come ashore from the seabed at harbour approaches (3 ships lost at anchor in the Bohai Sea); substations and cables cut hours before a depot is struck.  

By theatre  
- Japan: San'in line cut 11 times, San'yō 4. Reclamation zones on reduced rations since January. Landings between Maizuru and Hamada.
- Korea: front intact. Rail from Busan at about 60%.
- Shandong pocket: sea supply only, 2 of 3 ports damaged, about 5 weeks of ammunition.
- Siberia: corridor cut repeatedly. Forces east of Yakutsk live on air supply. Soviet losses not shared.
- Europe: outside this command. EU reports rail attacks in France and on the Channel ports.

Effect: front-line units get about 45% of planned deliveries. Training flights down to two a week. Spares worst of all; frames kept flying by stripping damaged ones.  
Failed countermeasures: more escorts (arrive late), more seismic sensors (masked by Hush), decoy trains (ignored), air supply (limited by lasers and fuel).  
Forecast: units fall below minimum operating stocks by September 2012. New doctrine is needed; Lantern is the theatre's only dedicated effort.  

## 6. Theatre Report, Part Two: Global Status

**Date:** 2012-03-01 · **Clearance:** Restricted · **Source:** [Artifact review and change requests](https://claude.ai/chat/c1959468-641f-43c0-a4e8-4566f021eb16)

> **Note:** The original says only "March 2012". Dated 1 March here because it has to come before the Soviet assault on H19 on 3 March: it says no front has been attacked since the Silence.

UN Far East Command, J2: Operational Theatre Report.  

After the Original Hive fell in December 2001, the BETA withdrew into Russia. A subordinate controlling form near the ruins of Chelyabinsk grew into a full Reactor, confirmed in 2004 and designated the Successor (H27). J2 assesses that the order for the Silence came from there. Tunnelling below four kilometres was recorded under it in 2011. In the west, France, the Low Countries and Iberia have been retaken and the Lyon Hive destroyed, but most of the retaken land is empty. The Rhine and Saar line has held since 2005 and now has three defensive belts. Germany, Switzerland, Italy and Scandinavia remain occupied. The African Union holds the southern Mediterranean shore against occupied Sicily, Greece and Crete. Malta, Pantelleria and the canal crossings at El Qantara are the hottest points in that theatre. Bab-el-Mandeb remains the most dangerous transit at sea.  

In Asia the picture is worse. The BETA retook the Chinese interior a second time in 2006–07. The Unified Front now holds only Taiwan, the Fujian coast and the Shandong pocket. Shandong has been supplied entirely by sea since its railways were cut in November 2011. Two of its three ports are damaged, three supply ships have been lost at anchor, and it has about five weeks of ammunition. Korea holds the Pyongyang–Wonsan line, but rail freight from Busan is running at about 60 per cent. Japan has had its first coastal landings in ten years. Since November, BETA have come ashore from the seabed between Maizuru and Hamada, cutting the San'in line eleven times and the San'yō line four times. Izumo has been on reduced rations since January. At Yonago, the seismic sensors read quiet before each of the four collapses at km 214–231. The pattern is the same on every front: since the Silence ended, no fortified position has been attacked. The BETA are going under the lines, not through them, and they are going for supply routes.

## 7. Theatre Report, Part One: Operation Rassvet and H19

**Date:** 2012-03-01 · **Clearance:** Restricted · **Source:** [Artifact review and change requests](https://claude.ai/chat/c1959468-641f-43c0-a4e8-4566f021eb16)

> **Note:** Dated 1 March for the same reason as Part Two. The Soviet assault of 3–8 March has since overtaken it (see J2 assessment 2012-0317 below).

UN Far East Command, J2: Operational Theatre Report.  

Operation Rassvet was launched from Alaska in May 2011, during the Silence and against UN advice. Soviet forces landed at Magadan and retook Petropavlovsk-Kamchatsky, then pushed inland along the Kolyma road. The advance split in two. The western arm reached the Lena opposite Yakutsk, and the southern arm reached the Amur, within sight of the Blagoveshchensk Hive (H19). On the way they passed the Evensk Hive (H26) without making contact. H19 has been cold since the Silence, but it is not dormant. A Soviet patrol in September 2011 found its entrances sealed with fresh material and the ground humming underneath. J2 notes that the Olyokminsk (H23) and Verkhoyansk (H25) hives, on either side of the salient, have shown low surface activity while tunnelling goes deeper. This pattern matches every hive the BETA reinforced after falling back into Russia.  

Since 5 November 2011 the salient has not been attacked at the front. It has been bled from behind instead. The corridor down the Kolyma road has been cut again and again. Forces east of Yakutsk now live on the air bridge from Alaska through Anadyr, and the Amur positions have been supplied entirely by air through the winter. The Kamchatka line in the north has been quiet since November. Its risk is to the sea lanes behind it, which the Soviet Bering Squadron is stretched to cover. Moscow does not share its figures, but Alaska's population is visibly strained by the effort. Command's assessment is that the Rassvet salient is in the same position as every other Allied front since the Silence ended. The line itself is intact, but it is overextended and depends on a supply route the enemy has already learned to find. Its threat rating is 72, the highest of any Allied-held line.

## 8. Soviet assault on the Blagoveshchensk Hive (H19) begins

**Date:** 2012-03-03 · **Clearance:** Unclassified · **Source:** J2 assessment 2012-0317, public outline (Campaign Timeline: Public)

> **Note:** Player-facing outline of the H19 assault, so the app has something on it before the J2 assessment is released. None of these four give the 60% figure.

Operation Rassvet. Soviet forces attack out of the Amur Positions, at the southern tip of the Rassvet salient, on two axes towards H19. Air support is held back behind the start line because of laser cover. The attack follows the Siberian Front's September 2011 report that the hive was "inactive and approachable".  

## 9. Threat Bulletin 12-03, Supplement A: The Gleaner

**Date:** 2012-03-04 · **Clearance:** Restricted · **Source:** [Lantern battalion insignia](https://claude.ai/chat/32401144-4ec1-48aa-a1a2-9a8d06e909fd)

UN Far East Command, J2 (Intelligence). UNFEC RESTRICTED. Compiled from eishi reports, gun-camera footage and two partial specimens recovered in Shandong.  

Designation: Gleaner. Field slang: "lice", "termites", and on the San'in line "rats".  
First confirmed: November 2011, Shandong corridor.  
Threat to TSF units: Low. Threat to infrastructure: Severe.  

### Appearance

A low, flat-bodied BETA, about 3 m long and 1 m high at the back. The body is pale grey-white, almost the colour of dry bone, with a dull, slightly waxy surface that shows up poorly on night-vision optics.  

It has eight legs, short and jointed close to the body, which keep it low to the ground and let it move in a fast, skittering run. The front pair of limbs is different from the rest: longer, folded under the head, and tipped with hard, serrated cutting edges like shears. Eishi reports agree they can cut through rail steel in a few seconds and through signal cable almost instantly.  

The head is small and blunt, with no eyes anyone has identified. Two short sensory stalks project forward and are constantly moving. When a Gleaner is working, the stalks press flat against whatever it's cutting.  

### Behaviour

Gleaners attack in groups of 50 to 200 and appear all at once, usually out of tunnels dug beforehand by Borer-class BETA. They don't fight. They spread out along a target, such as a rail line, pipeline, cable run or depot fence, and cut it at as many points as they can, as fast as they can.  

A swarm typically works for between two and six minutes. In that time it can sever a rail line in thirty to forty places over a kilometre, cut every signal and power cable in the section, and disable couplings on any train standing on the track.  

When engaged, they scatter. They don't retreat as a group. Each one runs in a different direction, and most disappear back into the tunnels or into rough ground. Several reports describe them regrouping and returning to the same target within ten minutes of TSF units moving on.  

They don't attack TSFs, infantry or vehicles unless those are directly in their way. Eishi have reported Gleaners crawling past a stationary TSF's feet to reach the rails behind it.  

### Working with other strains

Gleaners are almost never seen alone. The usual pattern is:  
1. A Borer tunnels under the target and weakens the ground.  
2. Hush strike the ground rhythmically nearby, masking the tunnelling from seismic sensors.  
3. The ground collapses, and the Gleaners come up through the breach.  

By the time anything appears on sensors, the damage is already happening.  

### Engaging Gleaners

- Don't use 120 mm. There are too many targets, each too small, and the rounds are wasted.
- Use short 36 mm bursts, aimed low along the line. Scatter or canister ammunition is effective where available.
- Guard the target, not the enemy. Chasing scattering Gleaners pulls units away from what they're protecting.
- Melee is effective but slow. Blades and halberds kill a Gleaner in one stroke, but there are always more.
- Watch the ground behind you. A second breach is common.

### Remains

A dead Gleaner collapses flat and dries out quickly, leaving a brittle, chalky shell. The cutting limbs survive best and are the most commonly recovered parts. Intact specimens have not yet been recovered. Any eishi able to recover a whole Gleaner, alive or dead, is to secure it and report to Yokohama at once.

## 10. Kolyma road cut again (Rassvet corridor)

**Date:** 2012-03-05 · **Clearance:** Restricted · **Source:** J2 assessment 2012-0317, public outline (Campaign Timeline: Public)

The Kolyma road, the Rassvet salient's main land route, has been cut again far from the fighting at H19. It fits the pattern since November of BETA striking supply rather than fronts. The southern end of the salient depends on the air bridge through Anadyr.  

## 11. H19: BETA surface behind the Soviet assault

**Date:** 2012-03-06 · **Clearance:** Restricted · **Source:** J2 assessment 2012-0317, public outline (Campaign Timeline: Public)

Soviet lead units reach their furthest point, about 25 km from H19 at the edge of the heavy-laser belt, and report the hive entrances still sealed. From 04:00, BETA surface from tunnels 10–30 km behind both Soviet axes. This is the first BETA attack on a fighting force in the Far East since the Silence ended.  

## 12. Soviet Alaskan Command declares about 30% losses at H19

**Date:** 2012-03-08 · **Clearance:** Unclassified · **Source:** J2 assessment 2012-0317, public outline (Campaign Timeline: Public)

Surviving Soviet units are back on the Amur Positions. No ground was held. Soviet Alaskan Command has declared losses of "about 30%" of the committed force, with no breakdown. The figures have not been passed to UN liaison.  

## 13. San'in line: km 214–231 relaid

**Date:** 2012-03-09 · **Clearance:** Unclassified · **Source:** Operations Log and UNWS 12 March (Ishida's floodlights, the San'in correction)

Imperial Railways, Western District. The San'in section between km 214 and km 231 west of Yonago has been relaid after its fourth undermining since November. Floodlights have now been fitted along the section. The line between Yonago and Izumo is not yet open to regular traffic.  

## 14. The Lantern, No. 8: Kagaribi stands up

**Date:** 2012-03-10 · **Clearance:** Restricted · **Source:** [Kagari squadron formation and frames arriving](https://claude.ai/chat/2d795447-bf10-4199-b15b-f0b5f6524625)

> **Note:** Rebuilt from that chat's summary: the four-page bulletin itself is an image set in that chat, so check the details against it.

77th TEB adjutant's office bulletin.  

- Kagaribi Squadron has been forming under Capt. Tōdō Akari since 15 January, with eishi arriving from several theatres. Its flights are Flare, Ember, Wick and Spark.
- The battalion holds 36 frames: Kagaribi 16, Shade Company 12 and the HQ Flight with spares 8. Frames are still arriving and in acceptance, including two HX-41s for field evaluation.
- The Lantern Train is running loading drills.
- Exercise FIRST LIGHT was flown on 5 March in JIVES Simulator Bay 3. Exercise EMBER BLADE is scheduled for 19 March.

## 15. Threat Bulletin 12-03, Supplement B: The Borer

**Date:** 2012-03-11 · **Clearance:** Restricted · **Source:** [TSF document review](https://claude.ai/chat/d62e0f9c-8abb-4a91-a3c3-10aa98f301c4) and the [Borer doc](https://claude.ai/artifact/HFQjokCRKqd2cHMmqz5LP6)

> **Note:** One correction: the original put the km 88 cut on the San'in line. Convoy SD-114 was lost at km 88 in Shandong, so it now reads Shandong.

UN Far East Command, J2 (Intelligence). DTG 110600I MAR 2012. UNFEC RESTRICTED. Distribution: all TSF units, engineer companies, rail security. Supplement A (Gleaner) remains in force. Read both.  

### Summary

The Borer is a 25 m tunnelling BETA that undermines track beds and defended positions from below. It is rarely seen on the surface. In most attacks, the first sign of a Borer is the ground giving way.  

Field slang: "moles", "worms"; engineers call it "the landlord".  
Size: about 25 m long, 6 m across.  
First confirmed: November 2011, Shandong corridor.  
Threat to TSF units: Moderate (indirect: ground collapse). Threat to infrastructure: Severe. Threat to defended sites: Severe.  

J2 assessment: the Borer is the opening move of the Starving War. Without it, Gleaner swarms cannot reach protected lines. Every confirmed Gleaner attack since January 2012 began in a Borer tunnel.  

### Appearance

A long, segmented body roughly the width of a double-track rail cutting. Dark, mottled grey-brown hide, heavily scarred, soil packed between the segments. On the surface it looks less like a creature than a length of overturned earth.  

- Head: a blunt, armoured cone ringed with three rows of grinding teeth that rotate in opposite directions. Gun-camera footage from Linyi shows it shearing a reinforced concrete culvert in under a minute.
- Body: rows of stiff spurs along the flanks and underside, braced against the tunnel walls to drive it forward in waves. No legs. No eyes anyone has identified.
- Rear: softer and paler. Packs loose spoil into the tunnel walls behind it, which is why Borer tunnels leave almost no spoil on the surface.

### Behaviour

Works alone or in pairs, 8–15 m below ground, at roughly 150–300 m per hour through soil. A single Borer can cut several kilometres of tunnel over a few nights.  

- Track beds and pipelines: tunnels under the line and hollows out a chamber, leaving the surface on a thin crust. Then it waits for the rest of the attack to arrive.
- Defended sites: depots, firebases and relay stations are approached from below, past wire, mines and sentries. The chamber stays sealed until the attack begins.

It surfaces only when flooded out, driven out by charges, or when it breaks into a cellar or culvert by mistake. On the surface it is slow, clumsy and almost defenceless, and it will try to dig back in at once.  

It does not target TSFs. It still kills eishi. A frame standing over a chamber can drop up to 10 m when it gives way. Several eishi have been killed or injured this way since January.  

### The attack sequence

J2 has rebuilt the same pattern from eleven incidents, including the km 88 cut on the Shandong line:  
1. Preparation (1–3 nights before): a Borer tunnels to the target, hollows out a chamber beneath it, and lies still.  
2. Masking (minutes before): one or more Hush strike the ground nearby in a steady rhythm. Seismic sensors read it as traffic or artillery.  
3. Breach: the Borer collapses the chamber. The line or perimeter drops, and Gleaners pour up through the breach.  
4. Withdrawal: Gleaners scatter back into the tunnel. The Borer backfills the mouth behind them. Engineers often find no way in.  

Tunnels are reused. At least two sites have been hit a second time, through the same tunnel, within a week.  

### Warning signs

- Settling ground: small dips, cracked ballast, track slightly out of level after a quiet night.
- Water: puddles that drain too fast; new seepage in cuttings and culverts.
- Animals: livestock and dogs refusing to cross a stretch of ground.
- A Hush starts up near your line: the chamber is already dug. You have minutes.

### Countermeasures

1. Survey before you stand. Do not hold position on rail embankments or over culverts. Stand on rock, hardstanding or ground engineers have checked.  
2. Listen at night. Ground-listening posts and buried geophones beat surface sensors.  
3. Strike the chamber, not the hole. Once located, collapse it with demolition charges or 120 mm fired into the ground before the Gleaners arrive. This has trapped and killed a Borer twice.  
4. Flood it. Flooding forces the Borer to the surface, where 120 mm or close-combat weapons can finish it.  
5. On the surface, kill it fast. The head is armoured; the rear third is not. You have about a minute before it digs back in.  

### Remains

A dead Borer underground collapses its own tunnel and is usually lost. The only partial specimen (front cone and four segments) was dug out of a flooded bore near Weifang by an Imperial Army engineer company in February 2012. It is held at Yokohama Base. The grinding teeth survive best and are harder than any BETA tissue examined to date.  

STANDING ORDER: any unit locating an intact tunnel, a surfaced Borer or a fresh chamber will mark the site, keep all personnel off the surface above it, and report to Yokohama immediately.

## 16. UN World Service, Far East edition, 12 March 2012

**Date:** 2012-03-12 · **Clearance:** Unclassified · **Source:** [UN media outlet for war coverage](https://claude.ai/chat/bd054dcb-1759-4f1e-af5a-38dc973785d7)

> **Note:** A summary of the front page and notices, not the full edition. The full page is in that chat.

Public news, cleared by the UN Information Office.  

- UN logistics says deliveries are "steadying" and that "not one fortified position has been lost".
- Shandong's ports are reported "open and working".
- A convoy for the Izumo and Hamada resettlement districts is expected later this week.
- Evacuation drills this week: Tottori (Wed 10:00), Matsue (Thu 14:00), Hamada (Sat 10:00).
- Rumour check: the office of the deputy chief of staff at Far East Command denies that the BETA could be reading train timetables. A "conductor" BETA is listed as unconfirmed.
- Correction: UNWS wrongly reported on 5 March that the San'in line between Yonago and Izumo had reopened. It had not.

## 17. Operations Log: Lantern Train, San'in line

**Date:** 2012-03-14 · **Clearance:** Restricted · **Source:** [Starving War Archive](https://claude.ai/artifact/KQp6orGxsU66rJa9rx3vBv)

Lamplighter (Lantern Train command car) duty log, 14 March 2012. San'in line, westbound approach to Izumo. Escort task: 40 supply cars for the Izumo and Hamada resettlement districts. All times JST.  

23:40 (13 Mar): Passed Yonago. Track section km 214–231 relaid 9 March; crossed without incident. Speed 40 km/h.  
00:15: Kagaribi Squadron at 30 minutes' notice. Spark Flight on standby in hangar cars 3 and 4.  
01:02: IJN patrol craft Kiyonami reports sonar contact on the seabed, 6 km offshore, moving south-east. Size and number unknown. Passed to UNFEC.  
01:20: UNFEC acknowledges. No further information.  
01:47: Seismic network on this section shows a drop in background readings across sensors 31 to 38. Engineering confirms sensors are functioning.  
01:49: Readings on 31–38 now show a regular low-frequency pattern. Not consistent with known BETA movement.  
01:51: Train halted at km 252. Convoy cars held.  
01:52: Lamplighter to all Kagaribi: readiness one. All frames to launch positions.

## 18. UN World Service: Tunnelling BETA blamed for rail collapses

**Date:** 2012-03-14 · **Clearance:** Unclassified · **Source:** [TSF document review](https://claude.ai/chat/d62e0f9c-8abb-4a91-a3c3-10aa98f301c4) and the [news page design](https://claude.ai/artifact/AdMCScDpAm3u4RmMiZYxbS)

> **Note:** The page's "Latest" strip is left out: it has Shandong convoys "rerouted inland", but Shandong has been supplied only by sea since November 2011.

UN World Service, Far East edition, No. 11,404. From the UNWS Yokohama bureau. Cleared for public release, PIO/FE/12-0314.  

YOKOHAMA: UN Far East Command has confirmed that a tunnelling BETA strain is behind the track collapses that have closed sections of the San'in line and the Shandong corridor since the winter.  

The creature, codenamed "Borer" and roughly 25 metres long, digs beneath rail lines over several nights and leaves the ground above hollow. When the attack comes, the track gives way and smaller BETA emerge through the breach. A command spokesman called it "the reason the lines keep breaking in the same places."  

"It is not a threat to anyone who keeps clear of the tracks and reports what they see," the spokesman said. Further details of the strain and of countermeasures were withheld for operational reasons.  

Rail security units, including the 77th Tactical Evaluation Battalion, have been reassigned to patrol the most affected lines.  

### Signs to report

- Dips or cracks along a railway embankment
- Puddles that drain away unusually fast
- Animals refusing to cross a stretch of ground
- A steady thudding from underground at night

Keep away from the spot and report it to the nearest military post or the coastal alert line.

## 19. J2 Assessment 2012-0317: Soviet Losses in the Assault on H19

**Date:** 2012-03-15 · **Clearance:** Top Secret until released, then Secret · **Source:** the app repo, `intelligence/2012-03-14 Rassvet H19 assessment/`

> **Note:** Shortened from the full report. Your timeline issues it at 03:00 JST on 15 March and keeps it GM-only until you release it after the opener.

> **GM only until released.**

UN General Staff, J2 Far East Assessment Cell. UNGS/J2/FE/2012-0317, 141800Z MAR 12. SECRET. Not releasable to Soviet Alaskan Command. Period covered: 3–14 March 2012.  

### Bottom line

The Soviet assault on H19 was launched from the Amur Positions and failed by D+5. No ground was held. Soviet Alaskan Command has declared losses of about 30%. J2 assesses about 60% (range 52–68%). The hive's entrances stayed sealed. The BETA counter-attack came from tunnels behind the assault, not from the hive.  

### Key judgements

1. Losses are about double the declared figure. Four separate collection streams point to it. High confidence.  
2. The under-reporting is almost certainly deliberate. Moderate confidence.  
3. H19 is intact and its entrances remain sealed. The assault halted about 25 km out, at the edge of the heavy-laser belt. High confidence.  
4. The BETA answered from below ground, 10–30 km behind both axes. This is the first BETA attack on a fighting force in this theatre since the Silence ended. Moderate confidence. A link to the undermining of the San'in line: low confidence.  
5. A Soviet request for UN support is highly likely within 4–6 weeks. It would draw on the stocks that hold Shandong, the San'in coast and Korea. Moderate confidence.  

### Losses (committed / Soviet declared / J2 assessed)

- TSF: 432 frames / 130 / 235–290
- Armour and mechanised: about 420 vehicles / 113 / 220–265
- Personnel: about 18,500 / 5,550 / 9,600–12,300

### Chronology

3 March (D+0): assault begins from the Amur Positions on two axes.  
5 March (D+2): the Kolyma road is cut again, far from the assault.  
6 March (D+3): furthest advance, about 25 km from H19. From 0400, BETA surface behind both axes.  
7 March (D+4): two TSF regiments merged into one. Withdrawal begins.  
8 March (D+5): surviving units back on the Amur Positions. Soviets declare "about 30%".  
10 March (D+7): casualty flights through Anadyr peak.  
14 March (D+11): positions hold on the air bridge. Offensive operations assessed as suspended.  

### Outlook, next 30 days

- Highly likely (80–90%): the Amur Positions hold on the air bridge, and a formal request for UN frames, ordnance and spares follows.
- Unlikely (25–35%): an early second assault on H19.
- Highly unlikely but most dangerous (10–20%): BETA surface inside the Amur Positions or across the corridor near Svobodny.

### For Lantern

J2 recommends that UNTSF-COMM seek Soviet TSF data logs from 6 March, for the 77th to compare with seismic records from the San'in coast.

# Part B: Training reports

## 20. Simulation 01: Convoy SD-114 (reconstructed)

**Source:** [Lantern battalion insignia](https://claude.ai/chat/32401144-4ec1-48aa-a1a2-9a8d06e909fd)

JIVES reconstruction of Capt. Tōdō's December 2011 convoy, diverted over km 88 in Shandong and hit by Gleaners out of a Borer breach. Flown by Kagaribi 01 (Tōdō), Flare 3 (Chén), Spark 2 (Martinelli) and Spark 4 (Nakajima).

| | December 2011 | Kagaribi |
| --- | --- | --- |
| Cars lost | 9 | **4** (4, 5, 39, 40) |
| Train personnel lost | 14 | 0 |
| Frames lost | 0 | 0 |
| Gleaners killed | Not recorded | About 95 |

| Scenario time | Situation |
| --- | --- |
| 03:17 | Ground opens at km 88. Cars 4–5 derailed, train stopped. About 150 Gleaners between cars 3 and 12 |
| 03:19 | Convoy split in three and the line south is cut. About 25 Gleaners killed. Rhythmic contact under the tail, not showing on seismic |
| 03:21 | Second breach behind car 40; a Borer is seen briefly. Cars 4, 5 and 40 lost, 39 hanging. About 45 Gleaners killed |
| 03:23 | Flare 3 fires 120 mm into the fallen tanker and seals the breach. Car 39 lost. Convoy secure, scenario ends |

- **Logged for review:** unauthorised ordnance release near a friendly unit (Flare 3, 15 m from Spark 4).
- **Martinelli:** two salvos and no rounds on the train.
- **Chén:** the idea worked, but he has to call it on the net first.
- **Nakajima:** good report and good fire discipline. She didn't carry out the order to cut the coupling and didn't say "unable".

## 21. Spark flight JIVES session

**Source:** [Pilot training debrief](https://claude.ai/chat/86163944-92b3-4021-98f3-b4a3ba1b3f33) · **Status:** no final result recorded. The thread stopped at Nakajima's 01:55 post.

1st Lt. Zettour ran an Eastern Laserjagd scenario: six BETA pockets with Laser and Heavy Laser class, to be cleared before the ground forces are overrun. She put casualties in the real operation at around 60%.

- **Nakajima (Spark 4):** charged the Destroyers first, as IJA doctrine teaches. Once corrected she adapted at once and hit a battery of about 10 Laser class.
- **Martinelli (Spark 2):** the only one to go for the Laser class early, but he went alone and was drawing their fire.
- **Blackridge (Flare 1):** accurate and controlled. As senior lieutenant he didn't take command or coordinate the two junior pilots.
- **Zettour (Spark 1):** stopped the exercise because nobody had attacked a laser pocket as a team, then showed them how.

**For the squadron leader:** Laserjagd clashes with IJA training; Blackridge didn't lead; Martinelli and Blackridge were lax on courtesy; a 60%-casualty scenario is hard on a first session.

## 22. Exercise FIRST LIGHT: current position

**Source:** [Pilot maneuvering mission briefing](https://claude.ai/chat/37ffb7f0-0818-4447-b49c-61db76cbf84a) · **In-world date:** 5 March 2012 · **Now:** Stage 4 Turn 1 is complete. The Turn 2 opening is written, but the chat doesn't show whether it has been posted.

| Eishi | Stage 1 | Stage 2 | Stage 3 | Stage 4, Turn 1 |
| --- | --- | --- | --- | --- |
| Kagaribi 01 (Tōdō) | Satisfactory | Satisfactory | Reached DELTA alone; **grade not recorded** | Satisfactory |
| Spark 1, Argent (Zettour) | Excellent, commended | Satisfactory | **Outcome not recorded** | Satisfactory |
| Spark 2, Sparkplug (Martinelli) | Satisfactory | Satisfactory | Reached DELTA alone; **grade not recorded** | Sim-kill |
| Spark 4, Nyx (Nakajima) | Satisfactory | Sim-kill | Sim-kill | Satisfactory |
| Flare 3, Short Fuse (Chén) | Excellent | Sim-kill | Sim-kill | Excellent, commended |
| Ghost 1 (simulated, no XP) | – | – | Satisfactory | Satisfactory |

- **Flare 1, Ridge (Blackridge):** withdrawn after Stage 0. Ghost 1 fills his slot.
- **Enemy left for Turn 2:** 2 Destroyer, 4 Grappler, 8 Laser. Kagaribi 01 killed one Destroyer and Short Fuse killed two Grapplers.
- **Still to run:** Stage 4 Turn 2 (Sparkplug is out), then the Stage 5 debrief.

# Part C: GM only

**Do not copy this part into the app or a player channel.**

## Gleaner

- **The alloy:** the cutting limbs contain traces of metal alloys that only exist in human manufacture. J2 hasn't noticed, because nobody has examined a complete limb. Whoever recovers an intact specimen in Act 1 will find out.
- **Why they target what matters:** Gleaners are directed. The Conductor passes on what the faction feeds the hive, so they go for the sections that matter most that day.
- **Scene:** a Gleaner walks past an eishi's frame to reach the rails.

## Borer

- **The tunnels follow the plans:** routes avoid every buried obstacle and reach the weakest point under a track bed. That needs civil engineering survey maps. The faction at Yokohama passes them on and the Conductor relays them.
- **The Weifang specimen:** signed out twice by an officer with no reason to see it, with incomplete paperwork.
- **Timing:** chambers are dug under the sections carrying that week's priority convoys.
- **Scenes:** the floor gives way on patrol; escorting engineers to flood a tunnel; infantry going into an intact tunnel.

## H19

- **Volkova's warning:** her September 2011 assessment was cut from the report that justified the assault.
- **Still unknown:** what is under H19, whether the emergence was directed, and whether it shares a method with the San'in undermining.

# Part D: Needs a decision or an update

| Item | What's wrong |
| --- | --- |
| FIRST LIGHT tracker | `Campaign Timeline.md` and timeline post 4 still say Stage 1 is open with 48-hour windows. It's Stage 4 with 24-hour windows |
| FIRST LIGHT Stage 3 | Grades for Kagaribi 01 and Sparkplug, and Argent's outcome, weren't found in the chats |
| Staff briefing, February 2012 | The archive says the Unified Front "leads reclamation of the Chinese interior". Later lore has it holding only Taiwan, Fujian and Shandong |
| *The Lantern* No. 8 | Rebuilt from its chat's summary (report 14). The bulletin images are in that chat if you want the exact wording |
| German front | The archive's *Decade After Sakura* and staff briefing still put the front through central Germany. The map and the Theatre Report have it on the western border (Rhine and Saar), which you confirmed |
| Rassvet front threat | The Theatre Report rates the salient at 72 on 1 March. The import sets `front-kolyma` to 80 after the failed H19 assault |
