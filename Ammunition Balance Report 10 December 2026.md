# Ammunition Balance Report, 10 December 2026

**Scope:** missiles, rockets, bombs and the heavy cannons (127, 140 and 155 mm). The ordinary guns (20 to 120 mm cannons and shotguns) keep their original round values. Every UN-pattern round in scope was fired, with the real combat engine, at every BETA class and at six standard waves, before and after the rebalance. The test frame is an average one (accuracy and firepower 70, pilot marksmanship 60) in daylight on open ground unless a test says otherwise. Maker lines are the UN round plus their own small trait, so they follow the UN results.

## What was wrong

- **Armour barely mattered.** Destroyer armour 8 and Fort armour 10, against missile and heavy shell hits of 40 to 77, meant the factory load got through almost as well as anti-armour rounds. The Penetrator bomb killed Destroyers *more slowly* than the factory bomb, and AT missiles were only 8% better against them. In the source, a Destroyer's front carapace shrugs off anything but a proper anti-armour round.
- **Guided missiles lost almost everywhere.** They did 20% less damage in return for halving an evasion of 0 to 15 (8 points to hit at most), and did nothing in bad weather, which is what they're meant for.
- **Cluster loads were only about 10% better** than the factory load against the swarms they're for.
- **Negative pierce hurt soft targets.** Cluster and thermobaric loads lost 4 damage a hit against Soldiers, Tanks and Lasers, which have no armour.
- **Heavy-cannon HEAT was barely better than the factory shell** against Destroyers and Forts, the targets it's meant for (127 to 155 mm, 1.05 to 1.20 times).

## What changed

| Change | Before | After |
|---|---|---|
| Destroyer class armour (front; the rear stays 0 on the tactical map) | 8 | 18 |
| Fort class armour | 10 | 16 |
| Heavy Laser class armour | 3 | 6 |
| Negative pierce | counts against every BETA | counts only against armoured BETA |
| Guided rule | halves evasion | halves evasion and ignores weather and visibility |
| Missile and rocket AT/HEAT, Penetrator bomb: pierce | AT and Penetrator 14, rocket HEAT 8 | AT and Penetrator 18, rocket HEAT 12 |
| AT and Penetrator overkill carry | 30% | 40% |
| Cluster blast (missile, rocket, bomb) | 100% | 130% |
| Guided damage | ×0.8 | ×0.9 |
| 127–155 mm APFSDS pierce | 14 | 16 |
| 127–155 mm HEAT | ×1, pierce 8, carry 60% | ×1.1, pierce 12, carry 80% |

The armour values and the two engine rules are in the app. The round values are in `ammunition-catalogue.json`: 33 of the 124 rounds change. Re-import it with **Update only the fields in this file** to apply them.

**Effect on the ordinary guns.** Their rounds are unchanged, but the armour and the two rules apply to every weapon. Factory 36 mm now needs 5 hits to kill a Destroyer from the front (was 3) and still 2 from the rear, so flanking and bait-and-strike pay off, and 36 mm AP and 120 mm APFSDS earn their place against Destroyers. Gun HE and Canister no longer lose damage against unarmoured BETA. Tracer also got a rule change: it now cancels the dusk, night and smoke penalty to hit.

## Penetration: damage per hit after armour

One hit from a missile (damage 45), a rocket (38), a bomb (50) and a 140 mm cannon (58), with factory 36 mm for comparison. *+n* is blast damage to the rest of the group. Before → after.

| Load | Soldier (0) | Tank (0) | Grappler (2) | Destroyer (8→18) | Laser (0) | Heavy Laser (3→6) | Fort (10→16) |
|---|---|---|---|---|---|---|---|
| 36 mm factory load | 30 | 30 | 28 | 22 → **12** | 30 | 27 → **24** | 20 → **14** |
| missile factory load | 45 | 45 | 43 | 37 → **27** | 45 | 42 → **39** | 35 → **29** |
| missile AT | 50 | 50 | 50 | 50 | 50 | 50 | 50 |
| missile Cluster | 23+27 → **27+35** | 23+27 → **27+35** | 21+25 → **21+33** | 15 → **5** | 23+27 → **27+35** | 20+24 → **17** | 13 → **7** |
| missile Guided | 36 → **41** | 36 → **41** | 34 → **39** | 28 → **23** | 36 → **41** | 33 → **35** | 26 → **25** |
| missile Thermobaric | 32+14 → **36+14** | 32+14 → **36+14** | 30+12 | 24 → **14** | 32+14 → **36+14** | 29+11 → **26** | 22 → **16** |
| rocket factory load | 38 | 38 | 36 | 30 → **20** | 38 | 35 → **32** | 28 → **22** |
| rocket HEAT | 38 | 38 | 38 | 38 → **32** | 38 | 38 | 36 → **34** |
| rocket Cluster | 19+23 → **23+30** | 19+23 → **23+30** | 17+21 → **17+28** | 11 → **1** | 19+23 → **23+30** | 16+20 → **13** | 9 → **3** |
| bomb factory load | 50 | 50 | 48 | 42 → **32** | 50 | 47 → **44** | 40 → **34** |
| bomb Penetrator | 55 | 55 | 55 | 55 | 55 | 55 | 55 |
| bomb Cluster | 26+30 → **30+39** | 26+30 → **30+39** | 24+28 → **24+37** | 18 → **8** | 26+30 → **30+39** | 23+27 → **20** | 16 → **10** |
| 140 mm factory load | 58 | 58 | 56 | 50 → **40** | 58 | 55 → **52** | 48 → **42** |
| 140 mm APFSDS | 64 | 64 | 64 | 64 → **62** | 64 | 64 | 64 |
| 140 mm HEAT | 58 → **64** | 58 → **64** | 58 → **64** | 58 | 58 → **64** | 58 → **64** | 56 → **60** |

## Each load against the factory load

Kills per attack compared with the same weapon firing its factory load: 1.00 is equal, 1.50 is half as many kills again. A load passes if it does at least 1.25 against every class it's meant for, and at most 0.85 against every class it's poor against. Guided is tested in a storm, Thermobaric in a hive.

**Before: 3 of 16 loads passed against their own targets. After: 12 of 16.** Every load is poor where it should be.

| Weapon | Load | Meant for | Soldier | Tank | Grappler | Destroyer | Laser | Heavy Laser | Fort | Worst intended matchup, before → after |
|---|---|---|---|---|---|---|---|---|---|---|
| 127 mm | APFSDS | Fort, Heavy Laser, Destroyer | 0.41 | 0.45 | 0.70 | 1.43 | 0.45 | 1.02 | 1.78 | 0.96 → 1.02 ✗ |
| 127 mm | HEAT | Fort, Destroyer | 0.63 | 0.67 | 0.98 | 1.43 | 0.73 | 1.06 | 1.56 | 1.00 → 1.43 ✓ |
| 140 mm | APFSDS | Fort, Heavy Laser, Destroyer | 0.34 | 0.45 | 0.72 | 1.60 | 0.46 | 0.82 | 1.60 | 0.78 → 0.82 ✗ |
| 140 mm | HEAT | Fort, Destroyer | 0.52 | 0.62 | 0.94 | 1.32 | 0.69 | 1.03 | 1.42 | 1.00 → 1.32 ✓ |
| 155 mm | APFSDS | Fort, Heavy Laser, Destroyer | 0.28 | 0.37 | 0.71 | 1.24 | 0.46 | 0.67 | 1.34 | 0.64 → 0.67 ✗ |
| 155 mm | HEAT | Fort, Destroyer | 0.51 | 0.57 | 0.88 | 1.15 | 0.64 | 1.00 | 1.31 | 0.97 → 1.15 ✗ |
| rocket | Cluster | Soldier, Tank, Laser | 1.39 | 1.39 | 1.25 | 0.05 | 1.39 | 0.40 | 0.00 | 1.11 → 1.39 ✓ |
| rocket | HEAT | Fort, Destroyer | 0.47 | 0.49 | 0.83 | 1.50 | 0.53 | 1.02 | 1.67 | 1.07 → 1.50 ✓ |
| rocket | Thermobaric | swarms in a hive | 1.58 | 1.58 | 1.44 | 0.40 | 1.58 | 0.63 | 0.50 | 1.47 → 1.58 ✓ |
| missile | AT | Destroyer, Fort | 0.27 | 0.36 | 0.70 | 1.48 | 0.44 | 1.03 | 1.88 | 1.08 → 1.48 ✓ |
| missile | Cluster | Soldier, Tank, Laser | 1.38 | 1.38 | 1.26 | 0.19 | 1.38 | 0.43 | 0.25 | 1.11 → 1.38 ✓ |
| missile | Guided | anything in bad weather | 1.61 | 1.49 | 1.38 | 1.23 | 1.38 | 1.29 | 1.26 | 1.05 → 1.38 ✓ |
| missile | Thermobaric | swarms in a hive | 1.60 | 1.60 | 1.49 | 0.52 | 1.60 | 0.67 | 0.50 | 1.51 → 1.60 ✓ |
| bomb | Cluster | Soldier, Tank, Laser | 1.38 | 1.38 | 1.27 | 0.25 | 1.38 | 0.45 | 0.30 | 1.12 → 1.38 ✓ |
| bomb | Penetrator | Fort, Destroyer | 0.30 | 0.32 | 0.62 | 1.41 | 0.40 | 0.91 | 1.50 | 0.95 → 1.41 ✓ |
| bomb | Thermobaric | swarms in a hive | 1.60 | 1.60 | 1.50 | 0.56 | 1.60 | 0.68 | 0.60 | 1.52 → 1.60 ✓ |

The four that fall short, and why I left them:

- **127, 140 and 155 mm APFSDS against Heavy Lasers:** one factory shell from these guns already kills a Heavy Laser, so APFSDS can't add much there. They're still 24% to 78% better against Destroyers and Forts, and the best load against a Destroyer charge.
- **155 mm HEAT against Destroyers (1.15):** a factory 155 mm shell already does 52 of a Destroyer's 60 health. It passes against Forts.

## Standard waves

Wave make-up follows the source: Grapplers are about 60% of the large classes in a main body, Destroyers lead the charge, and lasers sit behind a Tank screen. Four frames each fire one full magazine of the weapon, aiming each salvo where it takes away the most threat, lasers first. 200 runs each. The figure is the share of the wave's threat (threat × health) destroyed, before → after.

| Wave | Make-up | Conditions |
|---|---|---|
| Destroyer vanguard | 12 Destroyer | open, clear, day |
| Main body | 60 Tank, 18 Grappler, 10 Destroyer, 2 Fort | open, clear, day |
| Main body in a storm | 60 Tank, 18 Grappler, 10 Destroyer, 2 Fort | open, storm, day |
| Laser screen | 40 Tank, 16 Laser, 2 Heavy Laser | open, clear, day |
| Hive drift | 60 Soldier, 60 Tank, 10 Grappler | hive, clear, day |
| Fort and escort | 2 Fort, 12 Grappler | open, clear, day |

### Missile launcher (damage 45, 4 missiles, long range)

| Load | Destroyer vanguard | Main body | Main body in a storm | Laser screen | Hive drift | Fort and escort |
|---|---|---|---|---|---|---|
| Factory | 52% → 36% | 20% → 15% | 16% → 14% | 84% → 80% | 45% | 45% → 34% |
| AT | **57%** | **32%** | **28%** | 65% | 34% | **72%** |
| Cluster | 20% → 3% | 19% → 23% | 16% → 19% | 86% → 80% | 46% → 53% | 35% |
| Guided | 49% → 37% | 15% | 14% → 15% | 84% → **90%** | 47% → 51% | 34% |
| Thermobaric | 33% → 17% | 18% | 15% | 85% → 77% | 59% → **60%** | 32% → 34% |

### Rocket pod (38, 2 a salvo, 3 salvos, medium)

| Load | Destroyer vanguard | Main body | Main body in a storm | Laser screen | Hive drift | Fort and escort |
|---|---|---|---|---|---|---|
| Factory | 66% → 43% | 28% → 17% | 21% → 14% | 91% | 52% | 62% → 39% |
| HEAT | 70% → **66%** | 33% → **35%** | 27% → **29%** | 73% | 44% | **76%** |
| Cluster | 21% → 0% | 23% → 27% | 20% → 24% | 95% → 87% | 56% → 66% | 35% |
| Thermobaric | 37% → 15% | 21% | 18% | 91% → **93%** | 70% → **72%** | 35% |

### Bomb rack (50, 2 bombs, long)

| Load | Destroyer vanguard | Main body | Main body in a storm | Laser screen | Hive drift | Fort and escort |
|---|---|---|---|---|---|---|
| Factory | 29% → 22% | 12% → 8% | 9% → 5% | **62%** | 27% | 26% → 19% |
| Penetrator | 29% → **32%** | 12% | 9% | 43% | 18% | **33%** |
| Cluster | 10% → 0% | 11% → **14%** | 9% → **11%** | 66% → 54% | 29% → 35% | 25% → 30% |
| Thermobaric | 17% → 10% | 10% | 9% | 62% → 58% | 38% → **39%** | 23% |

### 140 mm cannon (58, 4 shells, extreme)

| Load | Destroyer vanguard | Main body | Main body in a storm | Laser screen | Hive drift | Fort and escort |
|---|---|---|---|---|---|---|
| Factory | 80% → 64% | 36% → 32% | 30% → 26% | **97%** | **59%** | 78% → 72% |
| APFSDS | **98%** | 38% | 29% | 74% | 45% | 84% |
| HEAT | 80% → 84% | 39% → **43%** | 33% → **37%** | 75% → 85% | 44% → 51% | 79% → **88%** |

Bold is the best load for that wave.

What the waves show:

- **Every wave now has a right answer.** AT missiles and HEAT rockets are the anti-armour loads, and they lead against the Destroyer charge, the main body and Forts. Cluster is the best bomb against a main body and good against any swarm. Thermobaric owns the hive. Guided missiles are best against a laser screen. The factory load is only the best pick for a 140 mm cannon or a bomb rack against a laser screen, and a 140 mm cannon in a hive.
- **Destroyer charges punish the wrong load.** Cluster missiles, rockets and bombs now do almost nothing to a Destroyer line (0% to 3% of it), where before they took 10% to 21%. The factory missile fell from 52% to 36%; AT holds at 57%.
- **140 mm:** APFSDS stops a Destroyer charge almost completely (98%). HEAT is now the best all-round heavy shell (main body 43%, Forts 88%).
- **Storms:** the guided rule lifts Guided missiles past the factory load in a storm, but AT is still the better missile against a main body there. Guided earns its place against lasers and swarms in bad weather.
- **Bombs are the weak family:** a rack of two at long range does least of anything. Penetrator is now the right bomb against Destroyers and Forts (it was no better than the factory bomb).
- **Laser screens with Heavy Lasers need a mix:** Cluster clears the Laser class but can't hurt a Heavy Laser (armour 6 stops blast), so pair it with AT or a factory load.

## GM quick reference: what to load

| Facing | Missiles | Rockets | Bombs | Heavy cannon |
|---|---|---|---|---|
| Destroyer charge, head-on | AT | HEAT | Penetrator | APFSDS |
| Main body (mixed) | AT, with Cluster in a second launcher | HEAT or Cluster | Cluster | HEAT |
| Forts | AT | HEAT | Penetrator | HEAT |
| Swarms in the open | Cluster | Cluster | Cluster | factory |
| Hive drifts | Thermobaric | Thermobaric | Thermobaric | factory |
| Laser screen | Guided, or AL to draw fire first | Thermobaric | factory | factory |

## Not changed, worth a look

- **Ordinary gun rounds** (20 to 120 mm, shotguns) keep their old values by choice. Against their own targets, 120 mm Canister and shotgun Slug are no better than the factory load, and gun HE is about 22% better. Worth a pass later if you want them to matter more.
- **AL and Smoke** do no damage, so these tests can't score them; their worth is in drawing and blocking laser fire.
- **Saved rule sets:** if Command Authority saves its own BETA values under Rules and Balancing, they replace the new armour. Nothing is saved at the moment.
