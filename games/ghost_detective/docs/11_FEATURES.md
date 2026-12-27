# Features

Every feature of the game, with its batch and state. Updated whenever a feature changes state.

**Batch** (10, section 11; 04, section 12)
- **systems:** rules, tools, screens and studio programs that work for every case. Built first.
- **batch 1:** tutorial and chapters 1–4, with the new things they need.
- **later:** chapters 5 and up.

**State:** **planned** (designed, not built), **building**, **built, tested**, **done** (built, tested, seen working in the game), **cut**.

"02" means `02_GAME_DESIGN.md`, and so on. If two documents differ: 02 is right for game rules, 07 for prices, amounts and ads, 08 for services, 09 for the look.

## Built so far

| Feature | Design | Batch | State | Evidence (`STATUS.md`) |
|---|---|---|---|---|
| Build script with lock (`tool/fl.sh`) | 03 §12.2 | systems | built, tested | `tool/test_fl.sh`: 61 passed. Known limit: after a hard kill, the guard tracks only Flutter's top process. |
| JSON reading (`case_core`) | 03 §5.1 | systems | built, tested | `dart test`: 55 passed, `dart analyze` clean (one run for these three rows) |
| Ids and small types (`case_core`) | 03 §2.2, §5.3 | systems | built, tested | As above |
| Conditions (`case_core`) | 03 §5.2 | systems | built, tested | As above |

Everything below is **planned**.

## Rooms and items

| Feature | Design | Batch | State |
|---|---|---|---|
| Rooms, doors, side arrows, tappable things, close-up views | 02 §4 | systems | planned |
| "Show what I can tap" (free) | 02 §4.3 | systems | planned |
| House map with 4 room marks | 02 §4.5 | systems | planned |
| Town map: a window lights up for each finished file | 02 §4.5 | systems | planned |
| Bag: pick up, use, examine, combine | 02 §5 | systems | planned |

## Ghost tools

| Feature | Design | Batch | State |
|---|---|---|---|
| Tool bag and the common tool rules | 02 §6.1, §13.2 | systems | planned |
| EMF meter: hum, strips, feelings, beats, zero | 02 §6.2 | systems | planned |
| UV light and compare view | 02 §6.3 | systems | planned |
| Spirit radio: tune, join pieces, ask | 02 §6.4 | systems | planned |
| Quick stamps | 02 §6.1 | systems | planned |
| Chapter 2 skills: Guilt, two tools at once, rings, bells, "When was it?" | 02 §6.6 | batch 1 | planned |
| Chapter 3 skills: mixed strips, paths | 02 §6.6 | batch 1 | planned |
| Memory glass, chapter 4 (waits for the owner's yes) | 02 §6.7 | batch 1 | planned |
| Light filters (ch. 6), second wand (ch. 8), long aerial (ch. 10) | 02 §6.6 | later | planned |
| Two ghosts (ch. 5), ask about a finding (ch. 7), prove absence (ch. 9), cards from several houses (ch. 11) | 02 §6.6 | later | planned |

## Deduction and endings

No hook after case 4 until case 5 is built (10, section 11.3).

| Feature | Design | Batch | State |
|---|---|---|---|
| Evidence journal, pins and handbook | 02 §6.1, §7.1 | systems | planned |
| Table: MATCH and CONFLICT findings | 02 §7.3 | systems | planned |
| Case lantern: each answer needs two proofs of two kinds | 02 §7.4 | systems | planned |
| Open answers shown after a refusal | 02 §7.5 | systems | planned |
| Ghost comes closer in stages | 02 §9.1 | systems | planned |
| Farewell (the goodbye) | 02 §9.3 | systems | planned |
| Choice of kindness and kind truth (story and cold files) | 02 §9.4 | systems | planned |
| Results screen, large and small, with seals | 02 §9.5 | systems | planned |
| Hook to the next story case | 02 §9.6 | batch 1 | planned |
| Special rules of odd files (the list of switches is not confirmed) | 02 §7.4; 03 §5.14 | batch 1 | planned |

## Puzzles (16 types)

All 16 types are needed for the full release. There are 12 families and 4 types that use our own tools.

| Feature | Design | Batch | State |
|---|---|---|---|
| Puzzle screen: back, reset, how it works, journal, hint, skip | 02 §8.4 | systems | planned |
| Chapter 1 types: locks, torn things, circuits, compare | 02 §8.1 | systems | planned |
| Chapters 2–4: put in order, rings on the plan, overlay, who was where, symbol locks | 02 §8.1 | batch 1 | planned |
| Chapters 5–8: hum hunt, layers, scales, codes | 02 §8.1 | later | planned |
| Chapters 9–11: linked levers, wave ends, small table logic | 02 §8.1 | later | planned |

## Hints, points and office

| Feature | Design | Batch | State |
|---|---|---|---|
| Hints in 3 levels. Level 1 is free. Levels 2 and 3 cost points, or are free with patience | 02 §10; 07 §3, §4 | systems | planned |
| Puzzle skip: 100 points in files, 50 in parcels and cabinet puzzles, or free with patience | 07 §3.1, §4 | systems | planned |
| Points: about 10 for one minute of play | 07 §2 | systems | planned |
| Office as the home screen, with desk (up to 6 house files) and case shelf | 02 §3.3, §11.2 | systems | planned |
| Parcel table and workbench, locked cabinet | 02 §11.2 | systems | planned |
| Keepsakes, register of names, house histories | 02 §11.3, §11.5 | systems | planned |
| Catalogue, decorations, second-hand mysteries | 02 §11.3; 07 §3.2 | systems | planned |
| New colours (100 points), after everything is bought | 07 §7 | systems | planned |
| Big board: the linking mystery (12 steps) | 02 §11.4 | systems | planned |
| Letter of the day (10 points, up to 3 wait) | 02 §11.6 | systems | planned |

## Screens, look and comfort

| Feature | Design | Batch | State |
|---|---|---|---|
| Title, story pictures, dialogue, pause, settings | 02 §13 | systems | planned |
| Our own UI kit (enamel, leather, paper, brass), icons, fonts Laila and Mukta | 09 §2–§8 | systems | planned |
| Motion, calm mode, vibration (can be off) | 09 §6 | systems | planned |
| Sounds and music | 03 §10; 04 V-39, V-40 | systems | planned |
| Text sizes, left-handed, easy hands, nothing by colour or sound alone | 02 §15 | systems | planned |
| Screens at the end of the built content (no ad, no timer) | 10 §11.4 | batch 1 | planned |

## Services, ads and purchase

No other ad places. No banner. No ad in the tutorial.

| Feature | Design | Batch | State |
|---|---|---|---|
| Local save, saved after every action | 02 §15; 03 §9 | systems | planned |
| Cloud save with merge (our Kotlin bridge), and Android Auto Backup | 08 §2.3 | systems | planned |
| Play Games sign-in | 08 §2.1 | systems | planned |
| Achievements, local and in Play Games | 02 §11.7; 08 §2.2 | systems | planned |
| The 24 achievements of batch 1 (numbers 1–19, 21–25; 25 needs the Memory glass) | 10 §11.3 | batch 1 | planned |
| The other 6 achievements (20, 26–30) | 02 §11.7 | later | planned |
| Consent form and privacy options | 08 §4 | systems | planned |
| A1: rewarded ad that opens one hint level | 07 §5 | systems | planned |
| A2: rewarded ad on results: story 40, cold 30, odd 25, house 20 points; 5 a day | 07 §5 | systems | planned |
| A3: rewarded ad at the letter box: 20 points, 1 a day | 07 §5 | systems | planned |
| I1: one forced ad after a story, cold, odd or house file; 20 active minutes apart | 07 §5 | systems | planned |
| Remove ads: one purchase, USD 2.99 / INR 149 | 07 §5; 08 §5 | systems | planned |
| Privacy policy and data deletion | 08 §4 | systems | planned |

## Studio tools (not in the app)

| Feature | Design | Batch | State |
|---|---|---|---|
| Case generator for files and parcels | 10 §3; 03 §7 | systems | planned |
| Solver, case-rule checks, lazy robots, similarity gate, reports | 02 §16.4; 03 §7 | systems | planned |
| Art drawn by code (SVG), baked to WebP | 03 §1, §3.3; 04 F-36 | systems | planned |
| Screenshot tool and golden tests | 03 §11 | systems | planned |

## Content

| Content | Batch 1 | Later (up to chapter 12) | Full release | State |
|---|---|---|---|---|
| Tutorial | 1 | - | 1 | planned |
| Story cases | 4 | 8 | 12 | planned |
| House files | 80 | 160 | 240 | planned |
| Cold files | 8 | 28 | 36 | planned |
| Odd files | 8 | 16 | 24 | planned |
| Parcels | 100 | 200 | 300 | planned |
| Cabinet puzzles | 108 | 212 | 320 | planned |
| Second-hand objects | 4 | 8 | 12 | planned |
| Big board steps | 4 | 8 | 12 | planned |
| Daily letters | 72 made (52 counted) | 128 | 200 | planned |
| Addresses | 30 | 18 | 48 | planned |
| Hours of play (guess) | about 53 | about 111 | about 164 | - |

Source: 10, sections 1.2 and 11. Chapters 13–36 (up to about 500 hours) are not designed.
