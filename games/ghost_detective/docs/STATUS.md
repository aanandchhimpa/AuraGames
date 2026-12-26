# Status

**Phase:** 1 Design (Phase 0 research is done except the art test R6, which waits for free memory)
**Gate:** none waiting
**Last updated:** 2026-12-26 (iteration 1: Phase 0 research started)

## Owner inbox
Questions only the owner can answer. The owner writes the answer in the last column.

| # | Date | Question | Director's advice | Owner's answer |
|---|---|---|---|---|
| 1 | 2026-12-26 | Target age groups in Play Console: 13+ only, or include children under 13? (Needed at Gate 1. Facts: `research/R2_policies.md` section 2.) | 13+ only. Under 13 means no Play Games for a child-only app, an age screen for a mixed app, child-only ad sources, and ads that close after 5 seconds. With 13+ the detective must be a teen or adult and the store pictures must not look made for small children. | | **Answered 2026-12-26:** 13+ only. |
| 3 | 2026-12-26 | The competitor check found the gap is smaller than the first research said. Dark Dome's free "Ghost Case" is already a 2D ghost detective game with 1M+ installs. Small new games of this type have 5K–10K installs. Do you want to (a) keep version 1.0 as tutorial + 5 cases, or (b) release tutorial + 1–2 cases first, measure, then add cases as updates? (Needed at Gate 1. Facts: `research/R1_competitors.md`.) | (b). Same game and same design, but less work before we learn if players like it. Our difference from Ghost Case must be the ghost tools used for real deduction, and helping the ghost. | | **Answered 2026-12-26:** a full large release: about 6 months of play at 1 hour a day, nothing repeated, no update needed. |
| 4 | 2026-12-26 | Final name. "Ghost Detective" was already used by Wooga for a Netflix game, and Play search for it is full of ghost "radar" toy apps. (Needed at Gate 1.) | Choose a unique name. The designer will propose 5 with a search check. | |
| 5 | 2026-12-26 | Where does the art come from? Options with cost are in `research/R4_art_options.md`. Estimates: free or bought packs only (cheap, mixed styles, many haunted packs are AI-made); hire an artist for everything ($4,000–$40,600, about ₹3.7–37 lakh); rooms and items made by you in Blender plus one hired artist for characters and icon plus a bought UI kit ($1,100–3,300, about ₹1–3 lakh); the same with character packs instead of an artist ($120–420, about ₹11,000–39,000). (Needed at Gate 1.) | The Blender + one artist mix, but only after a small test: make one room in Blender on this PC first, which costs nothing. No AI art in the game or store. No money is spent without your approval. | | **Answered 2026-12-26:** no money for artists, packs or subscriptions. All art is made by the AI team with Blender (when the other session is not using it) and other free tools. Find the best solution within zero budget. |
| 6 | 2026-12-27 | The full game needs a long time: about 1,230 hours of art alone (estimate). Is "large, but later" right? | Yes, but build and test chapter 1 first. | Morning | |
| 7 | 2026-12-27 | The plan gives about 5.5 months (164 hours) for an average player, not 6. Enough? | Yes. More files would make it longer, not better. | Morning | |
| 8 | 2026-12-27 | Players see the same 48 houses about 7-8 times each, always with a new person, light and objects. OK? | Yes. It is the only way with in-house art. | Morning | |
| 9 | 2026-12-27 | Memory glass as a fourth tool from chapter 4? | Yes. | Morning | |
| 10 | 2026-12-27 | English only at first, or Hindi too? | English first. | Morning | |
| 11 | 2026-12-27 | Can you find 5 real people aged 13+ for a paper test of about 3 hours each? AI players cannot tell if month 4 is boring. | Please try. It decides the whole plan. | This month | |
| 12 | 2026-12-27 | One forced ad after a house file or longer case, never within 20 minutes of the last one (about 2 a day). OK? | Yes. | Morning | |
| 2 | 2026-12-26 | Do you have a website for the studio? AdMob needs an `app-ads.txt` file on the developer website before ads fully serve. (Needed before release, not now.) | A simple free site is enough. | |

## Tasks (current phase)
| ID | Task | Role | State | Evidence |
|---|---|---|---|---|
| R1 | Verify competitors on Google Play: rating, installs, links; is the gap real? Output `research/R1_competitors.md` | Researcher | done | Director read the full file. 3 listings re-checked in the browser on 2026-12-26 and they match: Ghost Case 4.6, 42.6K ratings, 1M+; Echoes 4.2, 153 ratings, 5K+; An Elmwood Trail 4.8, 722K ratings, 5M+. Install forecast in the file is the researcher's estimate, not a measured fact. |
| R2 | Current Google rules from official pages: Families, AdMob, Play Games, billing, release rules. Output `research/R2_policies.md` | Researcher | done | Director read the full file. 4 key rules re-checked on Google's own pages on 2026-12-26: 12 testers for 14 days; target API 36; Play Games not for child-directed apps, optional only for mixed audience; ads for children must close after 5 seconds. Other rules were read through a summarising tool: re-check before release. |
| R3 | How 3 top games handle start screen, tutorial, core loop, hints, rewards, ads, endings; UI style of hit games. Output `research/R3_game_teardowns.md` | Researcher | done | Director read the full file. Checked the Ghost Case store screenshots in the browser on 2026-12-26: landscape, flat comic art, bottom inventory row, bright rooms, as described. Limits: no game was played; hint windows, tutorials and forced-ad places were not seen. |
| R4 | Art options with cost and time. Output `research/R4_art_options.md` | Researcher | done | Director read the full file. Re-checked on 2026-12-26: the Kenney folder holds only Toon Characters (local listing); the Spiral Atlas pack is made in Blender, $12, credit needed (page); Haiku Games sends sketches to an outside art studio (their blog). Most prices come from search summaries or single sellers and all totals are estimates: get 3 real quotes before paying. |
| R6 | Art test at zero cost: one tutorial room, 8 items, the detective and one ghost, made in Blender and judged at phone size. Also model 2–3 props in Claude 3D Builds and compare them with the Blender ones. Record hours, memory use and render time. Output `research/R6_art_test.md` and images in `assets/art_test/` | Artist + UI reviewer | doing | Started in Claude 3D Builds on the owner's instruction (artifact "Detective office art test"). Detective and ghost wait for Blender. |
| R7 | Art direction research: style, Blender technique, characters at zero cost, free CC0 packs, screen shape. Output `research/R7_art_direction.md` | Art director | done | Director read the full file. Checked on 2026-12-26: graphics chip is Intel UHD 620 (local); Blender 5.0 API changes (release notes page); Agent A method (developer article). The style, shader and light values are untested proposals: R6 decides. |
| R5 | Director writes `01_RESEARCH.md` Part B from R1–R7 | Director | doing | B1–B5 written. B5 is a proposal until R6 passes. |
| D1 | `02_GAME_DESIGN.md`: full game design (core loop, ghost tools and deduction, hints, points, screens, tutorial) | Game designer | done | Read in full by the director. Follows the fixed decisions. Tools drive the deduction (worked example 7.7). Scope text still says 1–2 or 5 cases: update after D6. |
| D2 | `08_SERVICES.md`: Play Games, AdMob, consent, billing plan; and 5 original name ideas with search checks in `research/D2_names.md` | Designer (services) | done | Read in full by the director. Follows R2. Open: its ad placements (daily double, 5 free-point ads a day) differ from D1 section 14 (results screen, letter box); D4 economy must settle one list. India DPDP risk for under-18 players is unverified. |
| D3 | `05_STORY_BIBLE.md` and `06_CASES.md` (after D1) | Writer | todo | |
| D4 | `07_ECONOMY.md` with numbers and a first-week example (after D1) | Game designer | todo | |
| D5 | `09_UI_STYLE.md` (after R6) | UI designer | todo | |

States: todo, doing, review, done, blocked.

## Iteration log
One line per loop iteration, newest first: date, what was done, what was verified, what is next.
- 2026-12-26, iteration 1: committed the repo setup. Started R1 and R2. Next: verify them, then R3 and R4.
- 2026-12-26, iteration 1 (cont.): R2 verified and done. R3 started. R1 still running. Next: verify R1 and R3, then R4 (art options).
- 2026-12-26, iteration 1 (cont.): R1 verified and done. R4 started. R3 still running. Next: verify R3 and R4, then write Part B (R5).
- 2026-12-26, iteration 1 (cont.): R4 verified and done. R3 still running. Next: verify R3, write Part B (R5), then start Phase 1 design.
- 2026-12-26: owner decided the budget is zero and all art is made in-house with Blender and free tools. STUDIO_LOOP.md section 2 updated. Task R6 (art test) added.
- 2026-12-26, iteration 2: Blender test (R6) could not start: Unity from another session is running and only 0.5 GB of memory is free. Started R7 (art direction research) instead. Wrote Part B sections B1–B3. R3 still running. Next: verify R3 and R7, run R6 when memory is free.
- 2026-12-26: owner said to use Claude 3D Builds when Blender is busy. Added to STUDIO_LOOP.md section 2 and to task R6.
- 2026-12-26, iteration 2 (cont.): R3 verified and done. Part B section B4 written. R7 still running. R6 waits for free memory.
- 2026-12-26: owner requires everything to be original: no copying, no copyright or branding risk. Added as a fixed rule in STUDIO_LOOP.md section 2.
- 2026-12-26, iteration 2 (cont.): R7 verified and done. Part B section B5 written. R6 still waits: Unity from another session is running, 0.7 GB free.
- 2026-12-26, iteration 2 (cont.): Phase 1 started. D1 (game design) and D2 (services plan and names) assigned.
- 2026-12-26: progress page created for the owner (see `progress/README.md`). The loop updates it in step 6.
- 2026-12-26: owner answered question 1: target ages 13+ only. Added to the fixed decisions.
- 2026-12-26: owner said to run the art test in Claude 3D Builds now. Room and props started there. A third agent is running for this, by the owner's instruction.
- 2026-12-26 (night): owner answers. Work may continue past Gate 1 tonight. Scope changed to a full large release (6 months of play). Four design rules approved. Car game stays open; use Unity and Blender only when free. D1 and D2 reported and wait for my check. D6 (content scale plan) added.
- 2026-12-26 (night): D1 and D2 read and accepted. T1 paper playtest of the deduction started (AI personas, cards only). Blender is free (owner); Unity still open, 0.8 GB free.
- 2026-12-26 (night): T1 paper playtest done (`research/T1_paper_playtest.md`, AI personas, not real players). All three solved the example case, but it found 3 serious faults which I confirmed against section 7.7 of the design: (1) one paper card names the ghost and tells the whole event; (2) wrong answers have no tempting evidence, so answers can be guessed; (3) no answer needs the EMF meter. New task D7: add case-writing rules that prevent these and rewrite the worked example. Assign after D6 reports.
- 2026-12-27 (night): D6 `10_CONTENT_SCALE.md` read in full and accepted. Plan: 12 story cases + tutorial, 240 house files, 36 cold files, 24 odd files, 300 parcels, 320 cabinet puzzles, 200 letters; about 164 hours (5.5 months), all start values. Cases are built by a studio generator and proved fair by a solver; a writer writes every person. Cost estimate: about 1,230 hours of art and 282,000 words. Director decisions: build and test chapter 1 complete before chapters 2-12 (added to Gate 2); player persona Riya is now 13; the forced-ad gap is 20 minutes until the owner decides; `02` is updated now (task D7). Seven owner questions added to the inbox. Started D7 (design update) and D3 (story bible).
- 2026-12-27 (night): owner asked why Unity and not Flutter. Honest answer: Unity was chosen for GameKit reuse, which turned out small. New task A0 before any architecture: compare Unity and Flutter+Flame for this game on this PC (memory, headless tests and screenshots, shaders for the UV light, AdMob / Play Games / billing plugins, app size, owner's AuraLink experience), with a small measured test of each. The owner decides. Network dropped once; the 3D art agent and the story bible agent were resumed.
- 2026-12-27 (night): D7 done. `02_GAME_DESIGN.md` is version 2: 12 binding case-writing rules (CR1-CR12, section 7.8), the example case rewritten so each pane needs a tool, and all changes from `10_CONTENT_SCALE.md` 8.1. I read sections 7.7 and 7.8 in full; the proof tables are consistent. Not yet played: second paper playtest T2 started with a different agent. Known follow-up: `08_SERVICES.md` still says a 10-minute ad gap and the old achievement list.
