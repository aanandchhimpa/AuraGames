# Phase plan and status

Version 1, 2026-12-26. Written by the Lead Engineer. Updated 2026-12-27: code exists. Tasks F-01 to F-04 are done.

**How to read this plan**
- The phases and gates come from `STUDIO_LOOP.md` section 6. The engine is Flutter. The structure is in `03_ARCHITECTURE.md` (called "03").
- "02", "05", "07", "08" and "10" are the other documents in this folder. `R7` and `R3` are in `research/`.
- Paths start at `D:\games\AuraGames\games\ghost_detective\`, if nothing else is said.
- **State** is `todo`, `doing`, `review`, `done` or `blocked`. The director changes it here and in `STATUS.md` in the same step.
- Phases 2 and 3 are planned task by task. Later phases are planned by milestone. They are split into tasks when we reach them.

## 1. Overview

| Phase | Goal | Tasks | Gate |
|---|---|---|---|
| 0 Research | Done, except the end of the art test (R6) | - | - |
| 1 Design | Nearly done. See section 2. | - | Gate 1: the owner reads the design |
| **2 Foundations** | Rules, studio tool, save, screenshot tool, first APK. Nothing pretty yet. | **40** | - |
| **3A Tutorial** | The haunted office, complete, with final look | **49** | Early look by the owner |
| **3B Chapter 1** | Story case 1, 20 house files, 25 parcels, 27 cabinet puzzles, 2 odd files | **63** | **Gate 2** |
| Paper test track | Real people test the case format, beside Phases 2 and 3A | **10** | Opens the generator |
| 4 Content | Chapters 2–12 | milestones | - |
| 5 Services | Sign-in, cloud save, ads, purchase | milestones | **Gate 3** |
| 6 Polish and QA | Whole game played, cheap phones, no serious bug | milestones | **Gate 4** |
| 7 Release | Store page, closed test | milestones | The owner publishes |

`STUDIO_LOOP.md` calls Phase 2 "Architecture" and counts the foundations inside Phases 2 and 3. Here, Phase 2 is the architecture plus the foundations. The gates do not change.

**The order in one picture**

```
 Phase 2: core rules --> studio checks --------------------------+
          app shell --> screenshot tool --> stage, tool painters |
          art bake                                               v
 Phase 3A: tutorial data + pictures + screens --> owner's early look
 Paper track: 12 hand-made files --> 5 real people --> decision
                                                         |
 Phase 3B:                          generator <----------+
           rooms, objects, new screens, seeds --> chapter 1 --> GATE 2
```

---

## 2. What is still open from Phase 1

These are inputs. They have their own tasks in `STATUS.md`.

| Input | Needed by | Until then |
|---|---|---|
| R6 part 2: the office painted by code, judged at phone size | F-36, all art | No art task may start. If it fails twice, stop and tell the owner. |
| `06_CASES.md`: tutorial and story case 1 in full, six house-file seeds | V-01, K-03, PT-02 | Phase 2 uses the Ferry House from 02, 7.7 |
| `09_UI_STYLE.md`, with two free fonts | V-06 | Phase 2 uses grey boxes and the Roboto font from the Flutter folder |
| Owner's answers in the inbox | See section 3 | Our advice is used, as allowed for the night work |

---

## 3. Owner tasks

These are small steps that only the owner can do.

| ID | What to do | When | How long |
|---|---|---|---|
| **O-01** | Read 02, 05 and 07. Answer the inbox questions: Memory glass, English only, 20 minutes between ads, "large but later". | Now | 2–3 hours of reading |
| **O-02** | Find **5 people aged 13 or older** who are not game makers. Run the paper tests (section 6). If somebody is under 18, ask a parent first. | During Phase 2 | About 3 hours for each person, on several days |
| **O-03** | **Phone check 1.** Install two APKs. (a) Smoke app: tap the buttons for test ad, test full-screen ad and consent form. Say what you saw. (b) Game app: open the developer menu, tap **Self-run**, wait about 3 minutes, tap **Copy**, send the text. Move the wand and the UV circle for one minute. Is it smooth? Can you read the small text? Look at the office picture: does it look like a game that you would open? | F-39 | 20 minutes |
| **O-04** | **Play the tutorial** with sound. Do not read the design before. Send: where you were stuck, what looked cheap, if you want to open the next file. | V-49 | 30 minutes |
| **O-05** | **Gate 2.** Play story case 1, 5 house files, 3 parcels and 5 cabinet puzzles, on different days. Then answer yes or no: may we build chapters 2–12? | K-63 | 3–4 hours |
| **O-06** | Give the Gate 2 APK to at least 5 people of 13+, if possible the same people as in O-02. Watch them. Do not help. Write down where they stop. | After O-05 | 1 week |
| **O-07** | Choose the package name (application id). It can never change. | Before the first upload, best in Phase 3 | 10 minutes |
| **O-08** | The account steps of 08, section 8 | Phase 5 to 7 | See 08 |

If you have no cheap phone, use the phone that you have and tell us the model. Then we know what the numbers mean.

---

## 4. Rules for tasks

1. **One task, one agent, one sitting.** If an agent sees that a task is too large, it stops at a working point and asks the director to split it.
2. **Lanes.** Tasks in different lanes touch different files. So they can run at the same time. Tasks in the same lane run one after the other, in the order of "Needs".

| Lane | Files | Heavy? |
|---|---|---|
| **A** | `packages/case_core/` | No, only `dart test` |
| **A2** | One separate folder in `case_core`. May run beside A. | No |
| **B** | `app/` code and tests, `tool/` | **Yes.** Uses `fl.sh` and its lock. |
| **C** | `content/`, `studio/` in Phase 2, reports | No |
| **D** | `art/`, `app/assets/art/` | Middle. One Chrome at a time. |
| **E** | `studio/lib/src/generate/`, `gate/`, `economy/` in Phase 3B | No |
| **S** | Reviews and documents. Alone, no other work on the same files. | - |
| **O** | The owner | - |

3. **At most two agents at once**, and only one of them in lane B (PC limit). Good pairs: A with B, B with C, B with D.
4. A few files are lists that many tasks extend: `app/pubspec.yaml`, `app/lib/dev/scenes.dart`, the ARB file, the export file of `case_core`. Each task may add its own lines there. The two agents of a pair must not both do it. The one in lane B does it first.
5. Each task also writes its own tests, next to the code. The column "Files" does not repeat this.
6. **"Done means" is added to the general rule in 03, section 11.6:** tests pass, a different agent has reviewed, screens have a scene and goldens, documents are current. A builder never marks their own task as done.
7. Code tasks are made on a branch named by the task id. After the check they are merged, and the branch is deleted.
8. If the same task fails twice, the loop stops and tells the owner.
9. **What every brief must contain:** the row of this table, the sections of 02 and 03 that it needs, the files, and the command that proves it.

---

## 5. Phase 2: foundations

**Goal:** all rules work and are tested without pictures. The example case "The Lamp at the Ferry House" can be played by a program from start to end. One release APK has been built on this PC. A reviewer can look at a picture of any screen state.

**Entry:** the director has accepted `03_ARCHITECTURE.md` and this plan. The engine decision is made (it is).

**Exit, with evidence:**
- `tool/check_all.sh` is green. Its output is in `docs/evidence/phase_2.md`.
- `ferry_playthrough_test`, `solver_ferry_test`, `cr_test`, `merge_test` and `robots_ferry_test` pass.
- The report `studio/reports/ferry_house.md` shows the same valid pairs as 02, 7.7.
- Goldens of the stage and the three tools exist for three phones, and the UI reviewer has seen them.
- The services smoke test has passed (08, 1.2), also the points that need the owner's phone.
- One office picture has passed the measured checks of R7, section 9.
- The table in section 9 has real numbers.

| ID | Task | Role | Files it may touch | Needs | Lane | Done means (evidence) | State |
|---|---|---|---|---|---|---|---|
| F-01 | Repo clean-up for Flutter | Developer | `/.gitignore`, `/.gitattributes`, `/README.md`, game `README.md` | - | S | `.gitignore` covers `service_ids.local.json`, every `build/` and `builds/`. `.webp`, `.stl` go to Git LFS. The two READMEs say Flutter. Evidence: output of `git check-ignore -v` for 8 example paths. | done: check-ignore evidence, review fixes (eol=lf) |
| F-02 | Build script with lock | Developer | `tool/fl.sh`, `tool/test_fl.sh` | - | B | As in 03, 12.2. `test_fl.sh` proves with a fake command: two callers never run together, a dead owner is replaced, the lock is removed after an error, code 75 when busy. Evidence: its log. | done: test_fl 61 passed, reviewed, hard-kill lock and ADS_MODE guard added |
| F-03 | Package `case_core`: `JsonReader`, ids, small types | Developer | packages/case_core/ (new), `lib/src/model/basics.dart` | F-01 | A | `json_reader_test`: a missing field, a wrong type and an unknown key each give file and place. `ids_test`. `dart analyze` clean. | done: dart test 55 passed, analyze clean, reviewed |
| F-04 | Conditions | Developer | `packages/case_core/lib/src/condition/` | F-03 | A | `condition_test`: every kind, AND, OR, empty, JSON there and back. A test proves that only switches can turn from true to false. | done: condition_test in the 55, reviewed |
| F-05 | Case model 1: rooms, close-ups, hotspots, items, cards, readings, glass | Developer | `packages/case_core/lib/src/model/` | F-04 | A | `model_places_test`, `model_readings_test`: JSON there and back for each class of 03, 5.5 and 5.6. | done: dart test 525 passed, analyze clean, independent review and fixes |
| F-06 | Case model 2: puzzle shell, findings, panes, goals, triggers, Farewell, ending, `CaseFile` | Developer | `packages/case_core/lib/src/model/` | F-05 | A | `case_file_test`: JSON there and back. `case_links_test`: an id that points to nothing is reported with its place. | done: dart test 525 passed, analyze clean, independent review and fixes |
| F-07 | World and small content, economy numbers | Developer | `packages/case_core/lib/src/model/world/`, `lib/src/economy/`, `test/fixtures/economy.json` | F-06 | A | `world_test`, `economy_config_test`: the JSON of 07, section 10 loads. No amount is written in Dart. | done (with F-06b): dart test 767 passed, analyze clean, independent review and fixes |
| F-08 | The Ferry House as a data file | Writer | `content/cases/ferry_house.yaml`, `packages/case_core/test/fixtures/ferry_house.json` | F-06 | C | All 16 cards, 4 findings, 3 panes and all replies of 02, 7.7. Loads without error. Hotspot places are invented and marked. Never shipped. | done as JSON (YAML waits for F-20): both cases load, dart test 803 passed; gaps in docs/evidence/F-08_findings.md, follow-up F-08b |
| F-09 | Engine 1: start, moving, tapping, items, switches, triggers | Developer | `packages/case_core/lib/src/engine/step.dart`, `handlers/places.dart`, `state.dart`, `actions.dart`, `events.dart` | F-06, F-08 | A | `engine_places_test`: each action works, a not allowed action gives `Refused` and the same state. State has no setters. `hit_test_test`: the smaller area wins. | todo |
| F-10 | Reading maths: needle, hold, strip, UV layers, frame, radio wave | Developer | `packages/case_core/lib/src/readings/` | F-05 | A2 | The number tests of 03, 3.4. Beats 2–7 are counted back from the samples. Every feeling differs from every other by a fixed distance. | todo |
| F-11 | Engine 2: strips, photos, voice pieces, asking, stamping, comparing hands | Developer | `packages/case_core/lib/src/engine/handlers/tools.dart` | F-09, F-10 | A | `engine_tools_test`: the lamp strip with and without hum, the clean strip replaces the old one, 3 questions then quiet, quiet ends with a new card or room. | todo |
| F-12 | Engine 3: the table | Developer | `packages/case_core/lib/src/engine/handlers/table.dart` | F-09 | A | `table_test`: each row of the reply table in 02, 7.3 and every pair of 7.7. | todo |
| F-13 | Engine 4: the lantern | Developer | `packages/case_core/lib/src/lantern/`, `lib/src/engine/handlers/lantern.dart` | F-12 | A | `lantern_test`: every row of the four pane tables in 02, 7.7 gives the open plates and the try count written there. All 120+ pairs give exactly the 4, 3 and 4 valid pairs. | todo |
| F-14 | Engine 5: goals, map marks, hints, patience, skip | Developer | `packages/case_core/lib/src/engine/handlers/help.dart`, `derived/` | F-09, F-07 | A | `hints_test`, `patience_test` (07, section 4, rules 1–7, T12), `map_marks_test`: the eye never shows for a thing out of reach. | todo |
| F-15 | Engine 6: Farewell, seals, points, restart, replay | Developer | `packages/case_core/lib/src/engine/handlers/ending.dart`, `lib/src/economy/points.dart` | F-13, F-14, F-11 | A | `ending_test`, `points_test`: 07, T2 and T9. A restart never pays twice. Full Ferry House played by a written list of actions: `ferry_playthrough_test`. | todo |
| F-16 | Save text: case state, short form, envelope, versions | Developer | `packages/case_core/lib/src/save/` | F-15 | A | `case_state_json_test`, `short_form_test`, `envelope_test` (damaged byte is found). `save_size_test`: 933 finished items and 60 open cases are under 500 KB. | todo |
| F-17 | Profile engine: chapters, desk, letters, goods, dates | Developer | `packages/case_core/lib/src/profile/` | F-07, F-16 | A | `desk_test` (6 files, 4 finished, 4 new), `letters_test` (07, T13), `profile_balance_test` (T6 without merge). | todo |
| F-18 | Ad rules as pure code | Developer | `packages/case_core/lib/src/economy/ad_rules.dart` | F-17 | A | `ad_rules_test`: 07, T7, T10, T11, T14, one test for each rule of 07, section 5. | todo |
| F-19 | Merge of two saves | Developer | `packages/case_core/lib/src/save/merge.dart` | F-17 | A | `merge_test`: every row of 08, 2.3; both orders give the same; twice gives the same; 10,000 random orders keep T6 and T9. | todo |
| F-20 | Studio tool: commands, YAML, split text, pack | Developer | `studio/` (new) | F-07, F-08 | C | `dart run bin/studio.dart check content/cases/ferry_house.yaml` runs. `pack_test`: the packed file has no studio field. Errors name file and place. | todo |
| F-21 | Solver: S1–S4, S7, valid pairs | Developer | `studio/lib/src/solve/` | F-20, F-13 | C | `solver_ferry_test`: finds exactly the pairs of 02, 7.7. Ten broken copies of the case are each refused for the right reason. | todo |
| F-22 | Case-rule checks CR1–CR15, automatic parts | Developer | `studio/lib/src/check/` | F-21 | C | `cr_test`: for each rule one good and one bad case. The table of 02 "Without EMF / UV / radio" is reproduced for CR5. | todo |
| F-23 | Robots: careful, random, lazy. Case report. | Developer | `studio/lib/src/robots/`, `studio/lib/src/report/` | F-21, F-15 | C | `robots_ferry_test`: careful finishes with 0 counted tries; 200 random runs finish; lazy robots give a table. A report page in `studio/reports/ferry_house.md`. | todo |
| F-24 | Flutter project, `AppScope`, fakes, landscape, build switches | Developer | `app/` (new) | F-03, F-02 | B | `flutter analyze` clean. `boot_test`: starts with fakes. Android settings of 03, 12.3. Only our own look: no default Material screen. | todo |
| F-25 | First release APK on this PC | Developer | `app/android/`, `builds/` (not in git) | F-24 | B | `fl.sh` builds an arm64 APK. Written into 03, 12.3: time, lowest free memory, Gradle memory that worked, size. | todo |
| F-26 | Services smoke test | Developer | `spikes/services_smoke/` (new, throw-away) | F-25 | B | Every point of 08, 1.2 that needs no phone: AAB and split APKs build, lock file versions, 16 KB check, sizes. Exact versions go into 03, 10.5. The APK waits for the owner (O-03). | todo |
| F-27 | Test harness: fonts, three phones, golden compare | Developer | `app/test/flutter_test_config.dart`, `app/test/support/` | F-24 | B | A sample golden on `cheap_16x9`, `mid_18x9`, `tall_20x9` shows real letters. A changed pixel block fails. The reviewer has looked at the PNGs. | todo |
| F-28 | Scene list and screenshot tool | Developer | `app/lib/dev/scenes.dart`, `app/tool/shots/` | F-27, F-15 | B | `fl.sh shots all` writes PNGs and overview pictures to `builds/shots/`. `shots strip` writes 6 pictures. A wrong scene name gives a clear error. | todo |
| F-29 | Content loader and text loader | Developer | `app/lib/content/`, `app/test/content/` | F-24, F-20 | B | `content_catalog_test`: index first, one case on demand, missing text falls back to English. Ferry House loads as a test asset. | todo |
| F-30 | File store and save queue | Developer | `app/lib/save/`, `app/test/save/` | F-24, F-16 | B | `file_store_test`: stop at each step of a write, damaged file, both damaged, full disk. `save_queue_test`: 100 fast actions, the newest state is on disk, never two writes at once. | todo |
| F-31 | Controllers and router | Developer | `app/lib/state/`, `app/lib/router/`, `app/test/state/` | F-30, F-29 | B | `case_controller_test`: action, new state, save. `router_restore_test`: after a restart the same screens are open. `back_button_test`. | todo |
| F-32 | The stage: scale, layers, slots, frames | Developer | `app/lib/stage/`, `app/test/stage/` | F-28, F-29 | B | Goldens `stage_grey` on three phones, one 4:3 and one 21:9, with grey boxes: middle 1600 is free, hole respected, no hotspot moves away from its picture. | todo |
| F-33 | Painter: wand, needle, strip | Developer | `app/lib/paint/emf/`, `app/test/golden/emf/` | F-28, F-10 | B | The EMF goldens of 03, 3.4. A reviewer who does not know the answer names all 4 feelings and the beats from the PNGs. | todo |
| F-34 | Painter: UV light | Developer | `app/lib/paint/uv/`, `app/test/golden/uv/` | F-32, F-10 | B | The UV goldens of 03, 3.4. Average brightness of the view is at least 40. | todo |
| F-35 | Painter: dial, wave, pieces | Developer | `app/lib/paint/radio/`, `app/test/golden/radio/` | F-28, F-10 | B | The radio goldens of 03, 3.4. | todo |
| F-36 | Art bake: SVG to WebP, patches, masks, checks | Artist | `art/bake/`, `art/office/`, `app/assets/art/rooms/` | F-01 | D | Uses the result of R6 part 2. Office room with 3 states: base, patches, no overlap, brightness and contrast report (R7, section 9). Measured: painting time, bake time, file size. Writes to `art/out/` until F-24 has made `app/`. | built, 2 of 44 checks fail (lamp and open-drawer contrast): see docs/evidence/F-36_bake.md; follow-up F-36b |
| F-37 | House rules and `check_all.sh` | Developer | `app/test/house_rules/`, `tool/check_all.sh` | F-31, F-32 | B | Import test, forbidden widgets, manifest hashes. Each one fails on a planted fault. `check_all.sh` prints one result line. | todo |
| F-38 | Self-run and frame log in the developer menu | Developer | `app/lib/dev/` | F-31, F-32, F-34 | B | Plays the Ferry House in the grey room by itself. Shows frame times, load times and memory, with a Copy button. `self_run_test` passes. Not in a `store` build. | todo |
| F-39 | Owner phone check 1 | Owner | none | F-38, F-26, F-36 | O | O-03. The copied report and the answers are saved in `docs/evidence/phone_1.md`. | todo |
| F-40 | Phase 2 review | Lead Engineer (not the builder), QA | `docs/`, new tasks | F-39, F-37, F-19, F-18, F-22, F-23, F-35, F-33, F-17 | S | Review list with every finding closed or a new task. 03, 04, 11 and STATUS are current. The measured numbers of section 9 are filled in. | todo |

**How to start.** With two agents at once:

| Step | Agent 1 | Agent 2 |
|---|---|---|
| 1 | F-01 | F-02 |
| 2 | F-03 | F-36 (if R6 part 2 has passed) |
| 3 | F-04, then F-05 | F-24, then F-25 |
| 4 | F-06 | F-26 |
| 5 | F-07, F-09 after F-08 | F-08 (writer), then F-27 |
| 6 | F-10 to F-19 in order | F-20, F-21, F-22, or lane B |

F-25 and F-26 come early on purpose. If this PC cannot build the app, or the packages do not fit together, we must know it in the first days.

**The first task (F-01), so that a new agent can start now**
1. Read `/.gitignore`, `/.gitattributes`, `/README.md` and the game's `README.md`.
2. Add to `.gitignore`: `**/build/`, `**/service_ids.local.json`, `play_games.properties`, `.flutter-plugins-dependencies`, `*.iml`. Do not remove the Unity lines. Make sure that `/shared/library/` stays allowed.
3. Add to `.gitattributes`: `*.webp` and `*.stl` with Git LFS, `*.dart`, `*.yaml`, `*.frag` and `*.sh` as text with `eol=lf`. The `.stl` files that are already in git are not changed. Name this in the report.
4. In both READMEs: engine Flutter, folder names from 03, section 2. Status "Foundations".
5. Proof: `git check-ignore -v` for `games/ghost_detective/app/build/x`, `studio/build/x`, `builds/a.apk`, `app/config/service_ids.local.json`, `app/android/key.properties`, and three more. Then `git status` shows only the four changed files.

---

## 6. Paper test track

This track runs beside Phases 2 and 3A. It needs paper, not code. It is the cheapest way to learn if six months of cases can be fun. 10, section 7.2 explains the tests. P1 is the tests T2, T3 and T9 of 02, section 12.4.

**The rule:** the generator (from K-11 on) is not built before PT-10. The checks and the solver are built before, because hand-made cases need them too.

| ID | Task | Role | Files it may touch | Needs | Done means (evidence) | State |
|---|---|---|---|---|---|---|
| PT-01 | Printing kit: card sheets, strips and prints as simple drawings, answer sheet that shows the open plates, guide for the owner in one page | Designer | `content/paper/kit/` | - | The Ferry House is printed as PDF and looks right. The guide has every sentence that the owner must say. | todo |
| PT-02 | House files 1–3, by hand, by the rules of 10, section 3 | Writer | `content/paper/h001`–`h003` | `06_CASES.md` | Each has truth, cards, findings, panes, valid pairs. CR list filled. | todo |
| PT-03 | House files 4–6 | Writer | `content/paper/h004`–`h006` | PT-02 | As above | todo |
| PT-04 | House files 7–9. Two of them share a shape with files 1–6 (for P4). | Writer | `content/paper/h007`–`h009` | PT-03 | As above | todo |
| PT-05 | House files 10–12. Two of them share a shape with others (for P4). | Writer | `content/paper/h010`–`h012` | PT-04 | As above | todo |
| PT-06 | **P2: can we make them?** Check S1–S4 for all 12. With the solver if F-21 is done, else by hand. Second reader (CR13). | QA, Writer (not the author) | `docs/research/P2_result.md` | PT-05 | 12 of 12 pass. If not: which rule is the problem? | todo |
| PT-07 | Three small cases written freely, without the rules (for P3) | Writer (another one) | `content/paper/free1`–`free3` | PT-01 | Same length and look as the others | todo |
| PT-08 | AI players try all 15 files first | Player | `docs/research/P_ai_pass.md` | PT-06, PT-07 | Holes in the logic are repaired. This does not replace people. | todo |
| PT-09 | **P1, P3, P4, P5, P6 with 5 real people** (O-02) | Owner | Paper. Notes without names. | PT-01, PT-08 | One filled answer sheet for each person and file | todo |
| PT-10 | Result and decision | Designer, director | `docs/research/P_result.md`, 02, 10 | PT-09 | A table: goal, result, decision. If P4 or P5 fails, the owner decides on the size of the game. | todo |

**What the owner does in PT-09**

| Test | What you do | What you write down |
|---|---|---|
| **P1** Does the format work? | First day. Give the Ferry House cards. Read the short rules aloud. Then be silent. When a proof is refused, show the open answers on the sheet. | Wrong pairs for each finding (more than 5 means guessing). Tries for each question. "Was this refusal fair?" |
| **P3** Hand-made or built? | Give 3 free cases and 3 rule cases in mixed order. Do not say which is which. | 1–5 for "I cared" and "I had to think" |
| **P4** Do they feel the same? | Give 10 files on several days | "Were any two the same case?" Which? |
| **P5** Is the tenth still interesting? | After file 3, 6 and 10 ask: "One more?" | Yes or no, and the face |
| **P6** Lazy player | Tell **one** person: "Solve it without reading." | How often were they right? |

- P1 comes first. If P1 fails, stop there. Then we repair the heart of the game.
- Never help and never explain a joke. If somebody is stuck for 5 minutes, give the first hint from the sheet and write it down.
- Do not write names. Write "Person 1, 15 years". Nothing personal goes into git.
- The same files serve several tests. So one person needs about 3 hours or a little more, not five times 3 hours.

**If the owner finds no 5 people:** three are better than none. With nobody, the director must ask the owner before the generator is built. Chapter 1 can then be made with hand-made files. This is slower, but it wastes nothing.

---

## 7. Phase 3: tutorial, then chapter 1

### 7.1 Phase 3A: the tutorial

**Goal:** "The Quiet Clerk" is playable from the title to the first gift, with final pictures, words, sound, hints, points and save.

**Entry:** `06_CASES.md` has the tutorial. `09_UI_STYLE.md` is accepted. R6 has passed. **Screens start after F-40.** Case data, pictures, sounds and puzzle rules start earlier, when their "Needs" are done. So the work does not stop while F-39 waits for the owner.

**Exit, with evidence:**
- `tutorial_playthrough_test` and `kill_anywhere_test` pass.
- `studio/reports/t00.md` is green, with a second reader and an AI paper test.
- Every screen has goldens on three phones. The UI reviewer says "game", not "app", for each one.
- All four Players finish. No serious problem is open.
- The owner has played it on a phone (O-04).

| ID | Task | Role | Files it may touch | Needs | Lane | Done means (evidence) | State |
|---|---|---|---|---|---|---|---|
| V-01 | Tutorial case as data | Writer | `content/cases/t00.yaml` | F-22, F-23 | C | From `06_CASES.md`. `studio check` runs without a broken link. All cover-test fields and jobs are filled. | todo |
| V-02 | Second reader for the tutorial (CR13) | Writer (not the author) | `content/cases/t00.yaml` (reader list only) | V-01 | C | Every key sentence has its other meanings and how each is closed. Reader solved it from the reader sheet without answers. | todo |
| V-03 | AI paper playtest of the tutorial | Player | `docs/research/T4_tutorial_paper.md` | V-02 | C | Four personas (Riya, Sunita, Arjun, Dadaji) with only the reader sheet. Table of problems. | todo |
| V-04 | Repair the tutorial until the report is green | Writer | `content/cases/t00.yaml`, `studio/reports/t00.md` | V-03 | C | All solver, rule and robot checks pass. Each problem of the paper test has an answer. | todo |
| V-05 | First five minutes and teaching steps as triggers | Designer | `content/cases/t00.yaml` | V-04 | C | Each row of 02, section 2 and 12.2 has a goal or trigger. `tutorial_order_test`: only one new thing at a time. | todo |
| V-06 | UI kit 1: colours, text, brass buttons, paper panels | Developer | `app/lib/ui/basics/`, fonts | F-40 | B | Follows `09_UI_STYLE.md`. Goldens: each part normal, pressed, off, in 3 text sizes. Fonts and licences in `assets/README.md`. | todo |
| V-07 | UI kit 2: evidence card, stamps, goal tab, dialogue box, proof icons | Developer | `app/lib/ui/cards/` | V-06 | B | Goldens of each card kind and both stamps. Grey copy test: stamps and icons still differ. | todo |
| V-08 | Picture: office | Artist | `art/rooms/office/`, `app/assets/art/` | F-36 | D | Final base, state patches, slots, 3 light moods. All measured checks of R7, section 9 pass. UI reviewer: at least 4 of 5 judged checks. | todo |
| V-09 | Picture: back room | Artist | `art/rooms/back/`, `app/assets/art/` | V-08 | D | As above, and it fits beside the office. | todo |
| V-10 | Picture: stairs | Artist | `art/rooms/stairs/`, `app/assets/art/` | V-08 | D | As above. | todo |
| V-11 | Close-up pictures of the tutorial (4–5) | Artist | `art/closeups/t00/`, `app/assets/art/` | V-08, V-04 | D | Each clue is at least 100 px. Reviewer names each object at phone size. | todo |
| V-12 | Items and evidence objects of the tutorial | Artist | `art/objects/t00/`, `app/assets/art/` | V-08, V-04 | D | Each object is known in one second at 96 × 96 px by a reviewer who has no list. | todo |
| V-13 | UV traces of the tutorial | Artist | `art/uv/t00/`, `app/assets/art/` | V-11 | D | Fresh and old differ in grey. The lost line can be read at 40 px. | todo |
| V-14 | Ghost: Ambrose, 3 poses and mask | Artist | `art/ghosts/ambrose/`, `app/assets/art/` | V-08 | D | Reviewer names the three moods. Shape sign (collar, sleeve bands) is clear. Not frightening. | todo |
| V-15 | Portrait of Nora (3 faces) and 2 story pictures | Artist | `art/people/`, `art/story/`, `app/assets/art/` | V-08 | D | She looks adult. Reviewer compares with R3 pictures: not like another game's hero. | todo |
| V-16 | Icons and tool pictures | Artist | `art/ui/`, `app/assets/art/` | V-08 | D | Readable at 64 px. Each has its own shape in grey. | todo |
| V-17 | Room screen: columns, doors, arrows, taps, "what can I tap" | Developer | `app/lib/screens/room/` | V-06, F-32, F-31 | B | Goldens on three phones and mirrored. `room_screen_test`: taps send the right action. Areas are at least 150 px. | todo |
| V-18 | Bag and item view: use, turn, combine | Developer | `app/lib/screens/item/`, `app/lib/ui/bag/` | V-17, V-07 | B | `bag_test`: tap way and drag way, wrong use gives its line. Goldens with 0, 4 and 7 items. | todo |
| V-19 | Close-up view and what happens after a tap | Developer | `app/lib/screens/closeup/`, `app/lib/ui/moves/` | V-17, V-07 | B | Screenshot strip: item flies to the bag, card flies to the journal. Every tap gives an answer: `every_tap_answers_test`. | todo |
| V-20 | Dialogue, letters, story pictures | Developer | `app/lib/screens/dialogue/`, `app/lib/screens/story/` | V-07 | B | At most 2 lines in each text size, Next, Skip, history. Goldens with the longest text of the tutorial. | todo |
| V-21 | EMF screen | Developer | `app/lib/screens/tools/emf/` | V-17, F-33, V-07 | B | Drag way and tap way. `emf_screen_test`: hold, smear, print, stamp. Goldens. | todo |
| V-22 | UV screen with camera frame | Developer | `app/lib/screens/tools/uv/` | V-17, F-34, V-07 | B | `uv_screen_test`: old layer needs holding still; "The edge is missing". Screenshot strip of the old layer. | todo |
| V-23 | Radio screen 1: tune and join pieces | Developer | `app/lib/screens/tools/radio/listen/` | V-17, F-35, V-07 | B | `radio_listen_test` with knob and with arrows. Goldens. | todo |
| V-24 | Radio screen 2: ask with a card | Developer | `app/lib/screens/tools/radio/ask/` | V-23 | B | `radio_ask_test`: 3 questions, quiet, "I never saw this". The headline says "The ghost believes:". | todo |
| V-25 | Journal: case, people, evidence, findings, pins | Developer | `app/lib/screens/journal/` | V-07, F-31 | B | `journal_test`: filter, cross out a person, 4 pins, used cards at the end. Goldens with 12 cards, large text. | todo |
| V-26 | Handbook pages for the tutorial | Developer | `app/lib/screens/handbook/`, `content/text/handbook.yaml` | V-25, F-33 | B | Pictures come from the real strip painter. Goldens. No word without a plain label. | todo |
| V-27 | The table | Developer | `app/lib/screens/table/` | V-25 | B | `table_screen_test`: right, wrong stamp, known, seems to fit, no link. Screenshot strip of a CONFLICT, normal and calm. | todo |
| V-28 | The case lantern | Developer | `app/lib/screens/lantern/` | V-25 | B | `lantern_screen_test`: open plates, chalk, free first try, fold, spark. Goldens with 3 and 6 answers in large text. | todo |
| V-29 | House map | Developer | `app/lib/screens/house_map/` | V-17 | B | `house_map_test`: 4 marks, jump to a room, goal place. Grey copy: marks still differ. | todo |
| V-30 | Puzzle frame: back, reset, how it works, journal, hint, skip | Developer | `app/lib/screens/puzzle/` | V-07, F-31 | B | `puzzle_frame_test`: leave and return keeps the state. Goldens. | todo |
| V-31 | Puzzle type: torn thing (rules) | Developer | `packages/case_core/lib/src/puzzles/torn/` | F-15 | A | `torn_rules_test`: solved, not solved, save and load, 6 and 12 pieces. | todo |
| V-32 | Puzzle type: torn thing (view) | Developer | `app/lib/puzzles/torn/` | V-31, V-30, V-12 | B | Drag and tap ways. Goldens at start, half, done. | todo |
| V-33 | Hint window | Developer | `app/lib/screens/hint/` | V-07, F-31 | B | `hint_window_test`: free, points, "free soon", ad button hidden without ad, tutorial all free. Goldens. | todo |
| V-34 | Ghost and light mood on the stage | Developer | `app/lib/stage/ghost/`, `app/lib/stage/mood/` | V-14, V-08, F-32 | B | Goldens of 4 stages and 3 moods. Fades take at least 1 second. The ghost is the brightest thing. | todo |
| V-35 | Farewell and the candle gesture | Developer | `app/lib/screens/farewell/` | V-34, V-25 | B | `farewell_test`: wrong card never fails, soft edge after two. Screenshot strip of the whole scene. | todo |
| V-36 | Results screen, large and small | Developer | `app/lib/screens/results/` | V-07, F-31 | B | `results_test`: points one by one, seals with reasons, one button. No ad in the tutorial. | todo |
| V-37 | First office: Continue, case file, keepsake shelf, gift | Developer | `app/lib/screens/office/`, `app/lib/screens/case_file/` | V-17, V-20 | B | `office_test`: only what is open is shown. Goldens before and after the tutorial. | todo |
| V-38 | Title, first start, settings, pause | Developer | `app/lib/screens/title/`, `app/lib/screens/settings/`, `app/lib/screens/pause/` | V-06, V-20 | B | `first_start_test`: Play is the largest thing; no sign-in window. All settings survive a restart. | todo |
| V-39 | Sounds and two pieces of music | Artist | `art/sound/`, `app/assets/audio/` | F-01 | D | Made by our own scripts. List with length and loudness. Nobody here can hear them: the owner must judge. | todo |
| V-40 | Sound in the app | Developer | `app/lib/services/plugin/sound/`, `app/lib/state/sound_map.dart` | V-39, V-17 | B | `sound_map_test`: each event has its sound. Stops in a call and in the background. Mute works. | todo |
| V-41 | Comfort pass: text sizes, left-handed, easy hands, calm | Developer | `app/test/comfort/`, small fixes in `app/lib/screens/` | V-21, V-22, V-24, V-27, V-28, V-29, V-32, V-33, V-35, V-36, V-37, V-38, V-18, V-19, V-26 | B | All tests of 03, 11.3 for every tutorial scene. | todo |
| V-42 | Put the tutorial together | Developer | `app/lib/boot/`, `app/lib/dev/scenes.dart`, `app/assets/content/` | V-41, V-05, V-16, V-15, V-13, V-09, V-10, V-40 | B | The packed tutorial runs in the app with final pictures. 20 scenes in the screenshot tool. | todo |
| V-43 | App playthrough and stop-and-go test | QA | `app/test/play/` | V-42 | B | `tutorial_playthrough_test` taps through the whole tutorial. `kill_anywhere_test`: stop after each action, start again, same state. | todo |
| V-44 | QA: try to break the tutorial | QA | `docs/evidence/qa_tutorial.md` | V-43 | S | List of bugs with steps. No serious bug stays open. | todo |
| V-45 | UI review of every tutorial screen | UI reviewer | `docs/evidence/ui_tutorial.md` | V-42 | S | Looks at the PNGs only, beside the pictures of R3. Verdict for each screen: game or app? Too close to another game? | todo |
| V-46 | Four players play the tutorial | Player | `docs/evidence/play_tutorial.md` | V-43 | S | Four personas, screenshots only, questions of STUDIO_LOOP section 8. Table: problem, who, how bad, fix. | todo |
| V-47 | Repair round | Developer, Writer, Artist | As each new task says | V-44, V-45, V-46 | S | The director makes one new task (V-47a, b, c...) for each serious finding. The same persona plays again. | todo |
| V-48 | APK with the tutorial | Developer | `builds/` | V-47 | B | Build script checks pass. Size written down. | todo |
| V-49 | Owner plays the tutorial | Owner | none | V-48 | O | O-04. Answers in `docs/evidence/phone_2.md`. This is an early look, not a gate. Work on chapter 1 goes on. | todo |

### 7.2 Phase 3B: chapter 1

**Goal:** the first chapter is complete and made with the real tools. It shows if chapters 2–12 can be made in the same way.

**Entry:** V-04 is done for the content tasks. PT-10 is done for the generator. The other tasks start when their "Needs" are done. So chapter 1 starts while the tutorial is still being tested.

**Exit, with evidence:**
- Chapter 1 holds: story case 1, 20 house files, 2 odd files, 25 parcels, 27 cabinet puzzles, 14 letters, 1 second-hand object, 1 board step, 6 goods.
- `studio/reports/ch01/` is green: all checks, robots, similarity gate, economy.
- Chapter tests pass: `chapter_flow_test`, `ad_desk_test`, `packed_content_is_current_test`.
- QA, UI review and four Players: no serious problem is open.
- The real size, speed and hours are measured, and the plan for chapters 2–12 is calculated again.
- **Gate 2:** the owner has played it (O-05), and real people have played it (O-06).

The Gate 2 text in `STUDIO_LOOP.md` does not name the 2 odd files. 02 and 07 count them in chapter 1, so they are here.

| ID | Task | Role | Files it may touch | Needs | Lane | Done means (evidence) | State |
|---|---|---|---|---|---|---|---|
| K-01 | Variety plan for chapter 1 | Designer | `content/seeds/ch01/PLAN.md` | F-22 | C | For 20 house and 2 odd files: shape, trick, gap, knot, tone, house, key object. No shape and trick pair twice. At least 7 light or funny. Gate rules checked by hand. | todo |
| K-02 | Name search for chapter 1 | Researcher | `content/names/ch01.yaml`, `docs/research/` | K-01 | C | Every name searched, with result and date. Bad ones replaced. | todo |
| K-03 | Story case 1 as data | Writer | `content/cases/s01.yaml` | K-02, V-04 | C | From `06_CASES.md`. Loads, no broken link. | todo |
| K-04 | Second reader and AI paper test for story case 1 | Writer (not the author), Player | `content/cases/s01.yaml` (reader list), `docs/research/T5_s01_paper.md` | K-03 | C | CR13 list filled. Three personas solved it from the reader sheet. | todo |
| K-05 | Repair story case 1 until green | Writer | `content/cases/s01.yaml`, `studio/reports/s01.md` | K-04 | C | All checks pass. A person's name for the full reading is in the file. | todo |
| K-06 | Seeds: the 12 files of paper test P2 | Writer | `content/seeds/ch01/h001`–`h012` | K-02, PT-06 | C | The hand-made files of P2 become seeds. Each has a human detail. `studio check --seed` passes. | todo |
| K-07 | Seeds: house files 13–16 | Writer | `content/seeds/ch01/h013`–`h016` | K-01, K-02 | C | As above. Fit the house histories of 05, section 8. | todo |
| K-08 | Seeds: house files 17–20 | Writer | `content/seeds/ch01/h017`–`h020` | K-07 | C | As above. | todo |
| K-09 | Parcel seeds 1–13 | Writer | `content/parcels/ch01/` | K-02 | C | About 120 words each. One human detail each. | todo |
| K-10 | Parcel seeds 14–25 | Writer | `content/parcels/ch01/` | K-09 | C | As above. No sentence twice. | todo |
| K-11 | Generator 1: read the seed, play the events, what the ghost saw | Developer | `studio/lib/src/generate/world/` | F-22, PT-10 | E | `event_world_test`: prints, wipes and moved things of the Ferry House come out right. A lamp hum before the date of electricity is refused. | todo |
| K-12 | Generator 2: clues, facts, and the rules from facts to cross-outs | Developer | `studio/lib/src/generate/clues/` | K-11 | E | `fact_rules_test`: one test for each rule. For the Ferry House the rules give the same cross-outs as the writer's list. | todo |
| K-13 | Generator 3: questions and answers for the shapes of chapter 1 | Developer, Designer | `studio/lib/src/generate/shapes/` | K-12 | E | "Whose ghost?" and "The order of an evening". CR4 checks pass for 20 sample cases. | todo |
| K-14 | Generator 4: choose the clues and false leads | Developer | `studio/lib/src/generate/search/` | K-13 | E | `search_test`: finds a case that passes S1–S4 for at least 8 of 12 seeds. Says why for the others. Same input, same bytes. | todo |
| K-15 | Generator 5: rooms, objects, light, order of opening | Developer | `studio/lib/src/generate/places/` | K-14 | E | `placing_test`: slots fit, at most 8 taps in a room, at most 8 cards in a group, at least 4 changes on a second visit. | todo |
| K-16 | Generator 6: texts and templates | Developer, Writer | `studio/lib/src/generate/text/`, `content/text/` | K-15 | E | `text_test`: seed texts first, no empty place, card length, no repeated sentence. | todo |
| K-17 | Generator 7: hints, difficulty, closing bonus | Developer | `studio/lib/src/generate/finish/` | K-16 | E | `hints_test`: level 3 always names a valid pair. `closing_bonus_test`: 07, T2. | todo |
| K-18 | Similarity gate and chapter report | Developer | `studio/lib/src/gate/` | K-14, K-01 | E | `gate_test`: one planted fault for each rule of 03, 7.7. | todo |
| K-19 | Generator for parcels | Developer | `studio/lib/src/generate/parcel/` | K-16 | E | 5 sample parcels pass with 2 valid pairs or more. | todo |
| K-20 | Puzzle type: number lock, rules and view | Developer | `packages/case_core/lib/src/puzzles/lock/`, `app/lib/puzzles/lock/` | V-30 | B | `lock_rules_test`, goldens, tap way. | todo |
| K-21 | Puzzle type: circuit, rules and view | Developer | `packages/case_core/lib/src/puzzles/circuit/`, `app/lib/puzzles/circuit/` | V-30 | B | `circuit_rules_test`, goldens, tap way. | todo |
| K-22 | Puzzle type: compare, and the compare-hands view | Developer | `packages/case_core/lib/src/puzzles/compare/`, `app/lib/puzzles/compare/`, `app/lib/screens/compare/` | V-30 | B | `compare_test`. A reviewer finds the right pair from the PNGs. | todo |
| K-23 | Board maker: locks and circuits | Developer | `studio/lib/src/generate/cabinet/` | K-20, K-21 | E | 14 boards. Each has all solutions listed. Twist rules covered. | todo |
| K-24 | Board maker: torn things and compare | Developer | `studio/lib/src/generate/cabinet/` | K-23, K-22, V-32 | E | 13 boards. The split of easy, medium and hard follows 07 (about 1 : 2 : 1). | todo |
| K-25 | Make and read house files 1–10 | Writer | `content/accepted/ch01/`, `studio/reports/ch01/` | K-17, K-18, K-06 | C | 3 versions each, best one kept. AI reader solved each. For the P2 files: the built one and the hand-made one are compared, the better one is kept. | todo |
| K-26 | Make and read house files 11–20 | Writer | `content/accepted/ch01/`, `studio/reports/ch01/` | K-25, K-08 | C | As above. Gate report for all 20. | todo |
| K-27 | Make and read 25 parcels | Writer | `content/accepted/ch01/`, `studio/reports/ch01/` | K-19, K-10 | C | All pass. AI reader solved each. | todo |
| K-28 | Two odd files | Designer | `content/cases/o01.yaml`, `o02.yaml` | K-05, K-01 | C | Each uses one rule switch that is built. All checks pass. Read by a second person. | todo |
| K-29 | Letters 1–14, second-hand object 1, board step 1, goods of chapter 1 | Writer | `content/letters/`, `content/cases/g01.yaml`, `b01.yaml`, `content/catalogue.yaml` | K-05 | C | All pass. Prices from 07. | todo |
| K-30 | Economy checks for chapter 1 | Developer | `studio/lib/src/economy/` | K-26, K-27, K-29 | E | 07, T1–T5 and T8 for chapter 1 data. T4 with 4 players. | todo |
| K-31 | Kit rooms 1–2 (parlour, kitchen) | Artist | `art/kit/` | V-08 | D | Empty shells with 3 large, 4 medium and 10 small places. Two test dressings each differ in 4 of 5 points. | todo |
| K-32 | Kit rooms 3–5 (bedroom, workshop, hall) | Artist | `art/kit/` | K-31 | D | As above. | todo |
| K-33 | Dressed rooms: Kettle Lane 2 and 3 | Artist | `art/rooms/kl/`, `app/assets/art/` | K-32 | D | 4 rooms, each with 3 swap groups and state patches. Measured checks pass. Reviewer: two rooms of one shell do not look the same. | todo |
| K-34 | Dressed rooms: Kettle Lane 4 and 5 | Artist | `art/rooms/kl/`, `app/assets/art/` | K-33 | D | As above, 4 rooms. | todo |
| K-35 | Dressed rooms: Kettle Lane 6 and 7 | Artist | `art/rooms/kl/`, `app/assets/art/` | K-34 | D | As above, 4 rooms. | todo |
| K-36 | Dressed rooms: Kettle Lane 8 and 9 | Artist | `art/rooms/kl/`, `app/assets/art/` | K-35 | D | As above, 4 rooms. | todo |
| K-37 | Special room: the Lane Kitchen | Artist | `art/rooms/s01/`, `app/assets/art/` | K-31, K-05 | D | Best room of the chapter. All checks of R7, section 9. | todo |
| K-38 | Shared places: post office and records room | Artist | `art/rooms/shared/`, `app/assets/art/` | K-32 | D | All measured checks. If story case 1 names other places, those are made instead. | todo |
| K-39 | Evidence objects, first half of chapter 1 | Artist | `art/objects/`, `app/assets/art/` | K-15 | D | List comes from the seeds. 3 states each. Known in one second at 96 px. | todo |
| K-40 | Evidence objects, second half | Artist | `art/objects/`, `app/assets/art/` | K-39 | D | As above. | todo |
| K-41 | Close-ups of chapter 1 | Artist | `art/closeups/`, `app/assets/art/` | K-39 | D | About 10, with free places for clues. | todo |
| K-42 | Ghosts: Berta, and 3 bodies with signs | Artist | `art/ghosts/`, `app/assets/art/` | V-14, K-01 | D | 3 poses each. Reviewer names the sign of each ghost. | todo |
| K-43 | Decorations, keepsake, story pictures of chapter 1 | Artist | `art/office/`, `art/story/`, `app/assets/art/` | K-42 | D | 5 decorations with 3 colour sets, 1 second-hand object, 1 keepsake, 2 story pictures. | todo |
| K-44 | Desk and case shelf | Developer | `app/lib/screens/desk/`, `app/lib/screens/shelf/` | V-37, V-36 | B | `desk_screen_test`. Goldens with 6 files and with 300 finished files. | todo |
| K-45 | Town map, house history, register | Developer | `app/lib/screens/town/`, `app/lib/screens/history/`, `app/lib/screens/register/` | V-29, V-37 | B | `town_test`: windows become warm, a tap in a file never leaves it. Goldens with 0 and 5 warm windows. | todo |
| K-46 | Parcel table and workbench | Developer | `app/lib/screens/parcel/`, `app/lib/screens/workbench/` | V-28, V-21, V-22, V-24 | B | `parcel_play_test`: one parcel from start to paper note. No ad anywhere. | todo |
| K-47 | Locked cabinet | Developer | `app/lib/screens/cabinet/` | K-20, K-21 | B | `cabinet_test`. Goldens with 27 boards. | todo |
| K-48 | Letter box | Developer | `app/lib/screens/letters/` | V-37, F-33 | B | `letters_screen_test`: 3 wait, date moved back, A3 with a fake ad. | todo |
| K-49 | Catalogue and placing things | Developer | `app/lib/screens/catalogue/` | V-37, K-43 | B | `catalogue_test`: buy asks once, shows what is left, never below 0. | todo |
| K-50 | Big board | Developer | `app/lib/screens/board/` | V-27, V-37 | B | `board_test`: step 1 can be played. No red string. | todo |
| K-51 | Quick stamps, handbook notes, local achievements | Developer | `app/lib/state/mastery.dart`, `packages/case_core/lib/src/profile/mastery.dart`, handbook pages | V-26, V-21 | B | `mastery_test`: opens after 15 right strips, never for mixed strips, can be turned off. 30 achievements, those of chapter 1 can be earned. | todo |
| K-52 | Five shared goodbye gestures and Berta's lid | Developer | `app/lib/screens/farewell/gestures/` | V-35 | B | Each with drag and tap way. Screenshot strips. | todo |
| K-53 | Chapters and `AdDesk` in the app | Developer | `app/lib/state/ads/`, `app/lib/state/profile/`, `app/lib/screens/office/` | K-44, K-45, K-46, K-47, K-48, K-49, K-50, K-51, K-52 | B | `chapter_flow_test`: tutorial, story case 1, then files open. `ad_desk_test`: only four doors, all with fakes. | todo |
| K-54 | Pack chapter 1, scenes for all new screens | Developer | `app/assets/content/`, `app/lib/dev/scenes.dart` | K-53, K-26, K-27, K-28, K-29, K-24, K-30, K-36, K-37, K-38, K-40, K-41, K-42, K-43 | B | `packed_content_is_current_test`. `case_pictures_test`: no missing picture or text. One picture of each house file's first room. | todo |
| K-55 | All robots over chapter 1 | QA | `studio/reports/ch01/` | K-54 | C | Every item is finished by the careful robot and 200 random runs. No lazy robot is above 40%. | todo |
| K-56 | Measure size, speed, memory. Calculate again. | Lead Engineer | `docs/03_ARCHITECTURE.md` 8.3 and 11.5 | K-54 | S | Real MB for each part. New forecast for 12 chapters. Old-save samples are stored. | todo |
| K-57 | QA of chapter 1 | QA | `docs/evidence/qa_ch01.md` | K-55 | S | Two sessions of play by tests and scenes. No serious bug stays open. | todo |
| K-58 | UI review of chapter 1 | UI reviewer | `docs/evidence/ui_ch01.md` | K-54 | S | Every new screen. All 16 rooms on one page: do they look like different homes? Too close to another game? | todo |
| K-59 | Four players play chapter 1 | Player | `docs/evidence/play_ch01.md` | K-55 | S | Story case 1, 6 house files, 4 parcels, 6 puzzles. "Were any two the same?" | todo |
| K-60 | Repair round | Developer, Writer, Artist | As each new task says | K-57, K-58, K-59, K-56 | S | One new task for each serious finding. Same persona plays again. | todo |
| K-61 | Phase 3 review and documents | Lead Engineer (not the builder) | `docs/` | K-60 | S | 03, 04, 11, STATUS and progress page are current. The time estimate of section 9 is made from real numbers. | todo |
| K-62 | Gate 2 APK | Developer | `builds/` | K-61 | B | `dev` build, script checks pass, size under the forecast. | todo |
| K-63 | **Gate 2:** owner plays, then real people | Owner | none | K-62, V-49 | O | O-05 and O-06. The loop stops here. | todo |

**Which work can run side by side in 3B:** lane C (seeds and data), D (pictures), E (generator) and B (screens) touch different files. The best pairs are B with C, B with D, and D with E. The longest chain is: PT-10, then the generator (K-11 to K-17), then the house files (K-25, K-26).

---

## 8. Later phases, by milestone

These are not tasks yet. **The Lead Engineer splits a phase into tasks when we reach it,** with the measured numbers from Phase 3.

### Phase 4: chapters 2–12

**Entry:** Gate 2 is passed, with real people. **Exit:** all 12 chapters pass the same checks as chapter 1. The size forecast is under 200 MB. A person has played every story, cold and odd file.

| M | Milestone | New for the engine and tools | New puzzle types | Content besides 20 house files, 2 odd files, 25 parcels, 26–27 boards |
|---|---|---|---|---|
| 4.0 | Plan again | What Gate 2 taught us. Designer confirms the odd-rule switches. | - | - |
| 4.1 | Chapter 2 | Guilt, two tools at once, rings on the plan, "When was it?" | Put in order, rings on the plan | Story case 2, 8 addresses |
| 4.2 | Chapter 3 | Mixed strips, paths, first cold files | Overlay, who was where | Story case 3, 8 addresses, 4 cold files |
| 4.3 | Chapter 4 | **Memory glass, only if the owner says yes** | Symbol lock | Story case 4, 6 addresses, 4 cold files, end of part 1 of the big mystery |
| 4.4 | Chapter 5 | Two ghosts | Hum hunt | Story case 5, 6 addresses, 3 cold files |
| 4.5 | Chapter 6 | Light filters | Layers | Story case 6, 4 addresses, 4 cold files |
| 4.6 | Chapter 7 | A finding in the radio slot | Scales | Story case 7, 4 addresses, 3 cold files |
| 4.7 | Chapter 8 | Second wand | Codes | Story case 8, 4 addresses, 4 cold files, end of part 2 |
| 4.8 | Chapter 9 | "Nobody is here" | Linked levers | Story case 9, 3 houses in another age, 3 cold files |
| 4.9 | Chapter 10 | Long aerial | Wave ends | Story case 10, 3 houses in another age, 4 cold files |
| 4.10 | Chapter 11 | Cards from several houses | Small table logic | Story case 11, 3 houses in another age, 3 cold files |
| 4.11 | Chapter 12 | Changing beats, no label | All | Story case 12, 3 houses in another age, 4 cold files, the end |
| 4.12 | Whole-game checks | Gate over all 300 files, economy over 164 hours, 200 letters | - | - |

After chapters 3 and 6 the director asks again: do new players still want one more file? If not, we stop and ask the owner.

### Phase 5: services

**Entry:** chapter 1 is stable. The smoke test has passed. Phase 5 can start during Phase 4, because it touches only `services/plugin/`, `android/` and a few screens. **Exit:** steps 2 to 5 of 08, section 1.1 are done.

| M | Milestone | Evidence |
|---|---|---|
| 5.1 | Consent and ads with test ids | Every case of 08, section 3; airplane mode; `ad_desk_test` with the plugin |
| 5.2 | Remove ads | Buy, cancel, pending, refund, restore with test buyers |
| 5.3 | Sign-in and achievements | Test account, also late sign-in |
| 5.4 | Cloud save with our Kotlin bridge | Two-phone test, conflict test, restore on a new phone |
| 5.5 | **Gate 3** | The owner gives real ids and accounts (O-08) |

### Phase 6: polish and QA

**Entry:** Phases 4 and 5 are done. **Exit:** no serious bug is open, all budgets of 03, section 11.5 are met on a cheap phone.

| M | Milestone |
|---|---|
| 6.1 | Full play by all personas, by chapter |
| 6.2 | People read or play all story, cold and odd files, and at least 10% of house files and parcels |
| 6.3 | Speed, memory, battery and size on a cheap phone |
| 6.4 | "Too close to another game?" check for every screen and name |
| 6.5 | Old saves of every test version still work |
| 6.6 | **Gate 4:** the owner plays the whole game |

### Phase 7: release

**Entry:** Gate 4. **Exit:** the owner publishes. Milestones: store text, icon and pictures from the screenshot tool; privacy policy and forms; closed test with 12 or more testers for 14 days; repairs; release build; publishing by the owner. The list is in 08, section 7.

---

## 9. How much work is it?

| Part | Tasks in this plan |
|---|---|
| Phase 2 | 40 |
| Phase 3A | 49 |
| Phase 3B | 63 |
| Paper test track | 10 |
| **Together until Gate 2** | **162** |

- Repair rounds (V-47, K-60) will add more. My guess is 20 to 40 extra tasks. It is only a guess.
- For chapters 2–12, a chapter needs about 30–35 content and art tasks, if we make them like chapter 1. That would be 330–385 tasks, plus tools and services. This number will change after Gate 2.

**An honest statement about time.** No time estimate is reliable today. We have not written one line of this game. We do not know how fast agents finish these tasks, how often a review sends them back, or how long a good room picture takes. The 1,230 hours of art in 10 are a human estimate for another way of working. So this plan gives no dates.

**What we measure from the first task on.** The director writes one row for each finished task in `docs/evidence/task_log.csv`:

| Number | Why |
|---|---|
| Clock time from start to accepted | The real speed |
| Number of review rounds | Hidden extra work |
| Agent work used (tokens, if shown) | The real limit of each day |
| Minutes that a task waited for the lock or for memory | The cost of this PC |
| Time of `flutter test`, of one APK build, and lowest free memory | Can we test after every task? |
| Hours for one room, one close-up, one object, and rounds until accepted | The largest unknown |
| Hours for one house file: seed, reading, repair | 300 of them are planned |
| Part of the drafts that the checks refuse | Does the generator save work? |

**When we can estimate**

| After | We can say |
|---|---|
| F-10 (about 10 tasks) | How long Phase 2 takes, roughly |
| F-36 and V-08 | The time for the pictures of chapter 1 |
| PT-06 | The time for one hand-made house file |
| K-61 | The time for the whole game. **This is the first date that the owner should believe.** |

**Numbers to fill in during Phase 2**

| What | Value | Task |
|---|---|---|
| APK build time / lowest free memory | not measured | F-25 |
| APK size without pictures | not measured | F-25, F-26 |
| Time of the full test run | not measured | F-37 |
| One room: hours, bake time, size | not measured. A first try with an unfinished office: 6 seconds, 0.22–0.43 MB. | F-36 |
| Frame time and memory on the owner's phone | not measured | F-39 |

---

## 10. Dangers for this plan

| # | Danger | Early sign | What we do |
|---|---|---|---|
| 1 | Painted rooms look cheap | R6 or V-08 fails twice | Stop all screen work. Show the owner. Change the way of painting. |
| 2 | No real people for the paper test | O-02 has no names after Phase 2 | Ask again. Build chapter 1 by hand (section 6). |
| 3 | The PC has no memory for a build | `fl.sh` returns 75 again and again | Build at night. Ask the owner to close programs. Never close them ourselves. |
| 4 | The tasks are too large for one sitting | More than 1 of 4 tasks is split or fails | Split all open tasks of this lane again |
| 5 | The generator passes only a few seeds | K-14 finds fewer than 8 of 12 | More hand-made parts, fewer files. The owner decides. |
| 6 | Lane B is a bottleneck: 58 tasks use the same lock | Waiting time in the log | Split `app/` work into picture-only and logic-only tests. Run only the tests of the task, and all tests before a merge. |
| 7 | Chapter 1 is good, but nobody wants a tenth file | P5, O-06 | Fewer and better files. This is the owner's decision. |

## 11. Decisions that this plan needs

| Who | Decision | Before |
|---|---|---|
| Owner | Memory glass, English only, "large but later" (O-01) | Milestone 4.0. The first one before chapter 4. |
| Owner | 5 people for the paper tests (O-02) | PT-09 |
| Owner | Package name (O-07) | First upload |
| Director | May the paper track start now, before Phase 2 is done? My advice: yes. | Now |
| Director | Is this split right: 2 odd files in chapter 1, and an early owner test after the tutorial? | Now |
| Designer | The open points of 03, section 13.3 | F-13 for the half-findings, milestone 4.0 for the switches |

---

## 12. Batches: what is "systems", what is batch 1, what comes later

Added 2026-12-27 by the Game Designer. This section only adds. No task, state or gate above has changed. The full batch table, the hours and the rules for "finished and tested" are in 10, section 11.

**The owner's rule:** systems first. Then batch 1, about 50 hours. A new batch starts only when the one before is finished and tested.

| Step | What | Where in this plan |
|---|---|---|
| 1 | **Systems** | Phase 2, and parts of 3A and 3B |
| 2 | **Batch 1:** tutorial and chapters 1–4, about 53 hours | The rest of 3A and 3B, then milestones 4.0–4.3, then BM-1 |
| 3 | **Batch 2:** chapters 5–8, total about 108 hours | Milestones 4.4–4.7, then BM-2 |
| 4 | **Batch 3a:** chapters 9–12, total about 164 hours | Milestones 4.8–4.12, then BM-3a |
| 5 | **Batches 3b, 4, 5:** chapters 13–36, total about 218, 328 and 491 hours | Not planned yet. See 12.4. |

### 12.1 Systems

Systems are the rules, tools, screens and studio programs. They work for every case.

| Phase | Tasks that are systems | Count |
|---|---|---|
| 2 | F-01 to F-40, all | 40 |
| 3A | V-06, V-07, V-16, V-17 to V-38, V-40, V-41 | 27 |
| 3B | K-11 to K-24, K-30, K-44 to K-53 | 25 |
| **Together** | | **92** |
| 5 | Milestones 5.1–5.4: consent and ads, purchase, sign-in, cloud save | milestones |

- K-23 and K-24 are programs that also make the first cabinet boards. They count as systems.
- Some systems need a first picture or a first case to be tested. So the tutorial is built together with them. **The tutorial is the test of the systems.** The order of the tasks above stays right.
- The paper test track (PT-01 to PT-10) is neither. It decides if the generator is built, and how large the batches may be.
- **Systems of later chapters are not built now.** The filters, second wand, long aerial and new puzzle types are built at the start of the batch that needs them. For batch 1 these are: the Memory glass, and the puzzle types put in order, rings on the plan, overlay, who was where, and symbol lock.

### 12.2 Batch 1

| Part | Tasks or milestones | Count |
|---|---|---|
| Tutorial content and tests | V-01 to V-05, V-08 to V-15, V-39, V-42 to V-49 | 22 tasks |
| Chapter 1 content and tests, up to **Gate 2** | K-01 to K-10, K-25 to K-29, K-31 to K-43, K-54 to K-63 | 38 tasks |
| Plan again | 4.0 | milestone |
| Chapters 2, 3 and 4 | 4.1, 4.2, 4.3 | milestones |
| **BM-1: close batch 1** | See below | milestone |

Large amounts of content (K-25 to K-29 and K-31 to K-43) wait until the systems that they need are done. The column "Needs" already says this for each task. Writing seeds (K-01 to K-10) may run beside the systems.

**BM-1: close batch 1.** It comes after 4.3 and before 4.4. It has five parts:

| Part | What | Evidence |
|---|---|---|
| BM-1a | The two screens for the end of the built content, and the rules for hidden numbers (10, sections 11.3 and 11.4) | Goldens, and a test: no ad, no timer, case 5 opens at once when batch 2 is added |
| BM-1b | Economy, letters and achievements set to the last built chapter (10, section 11.7) | 07, T1–T14 for chapters 1–4 |
| BM-1c | Services with test ids (5.1–5.4) work with batch 1 | The evidence of Phase 5 |
| BM-1d | Whole batch played and measured: Phase 6, points 6.1–6.5, for chapters 1–4 | Real hours, play notes, no serious bug |
| BM-1e | **Batch check by the owner.** All 12 points of 10, section 11.5 are true. | Answer in the owner inbox |

The loop stops at BM-1e, as at a gate.

**One step before K-01.** The similarity gate may be too strict for chapters 1–3, because few case shapes are open there (10, section 11.6). The designer should first list all pairs of shape and trick that really work in chapters 1–4.

### 12.3 Batch 2 and batch 3a

| Milestone | Content | Story | Ends with |
|---|---|---|---|
| 4.4–4.7, **BM-2** | Chapters 5–8: 80 house, 14 cold, 8 odd files, 100 parcels, 108 cabinet puzzles, 18 addresses | Cases 5–8 | "Who is it?" is answered. The same five closing parts as BM-1. |
| 4.8–4.12, **BM-3a** | Chapters 9–12: 80 house, 14 cold, 8 odd files, 100 parcels, 104 cabinet puzzles, 12 houses in another age | Cases 9–12 | The end of the big mystery. The same five closing parts. |

After BM-3a, everything that is planned today is built.

### 12.4 Later batches (milestones only)

These are not designed. The amounts are guesses from 10, section 11.6.

| Milestone | Content | Must happen first |
|---|---|---|
| **BM-3b** (total about 218 hours) | Chapters 13–16: 4 story cases, 80 house, 12 cold, 8 odd files, 100 parcels, about 108 cabinet puzzles, 16 addresses | The owner says yes after BM-3a. A second big mystery is written. 2 new case shapes and 3 new tricks pass a paper test. |
| **BM-4** (total about 328 hours) | Chapters 17–24: 8 story cases, 160 house, 24 cold, 16 odd files, 200 parcels, about 216 cabinet puzzles, 32 addresses | 4 more shapes and 6 more tricks. New places for decorations. A new packing plan, because the app passes 250 MB. |
| **BM-5** (total about 491 hours) | Chapters 25–36: 12 story cases, 240 house, 36 cold, 24 odd files, 300 parcels, about 324 cabinet puzzles, 48 addresses | 4 more shapes and 9 more tricks. A third mystery. Real people who still want more after 300 hours. |

If a chapter needs 30–35 tasks (section 9), chapters 13–36 need about 720–840 tasks, plus new systems. This is a guess.

### 12.5 How to read the older sections with this rule

- **Phase 4, entry and exit:** they describe chapters 2–12 together. With batches, work stops at BM-1 and BM-2 on the way.
- **Phase 5** does not wait for all chapters. It must be done, with test ids, before BM-1 is closed. Gate 3 (real ids) can come later.
- **Phase 6** says "Phases 4 and 5 are done". Points 6.1–6.5 are now done for each batch. Gate 4 (the owner plays the whole game) stays at the end, before the release.
- **Phase 7:** the batches do not decide the release date. The fixed decision is a full release with about 6 months of play. **Only the owner can decide to publish earlier.**
- The question after chapters 3 and 6 ("do new players still want one more file?") stays.

---

## 13. Notes from the document clean-up (2026-12-27)

This section only adds. No task or state above has changed.

| Note | For | What |
|---|---|---|
| N-1 | F-26 | The smoke test must include `audioplayers` (08, sections 1.2 and 6.1). Check its version and licence, and write them into 08, section 6.1 and 03, section 10.5. |
| N-2 | New task needed, Writer, after K-29 | **Letters 15–72.** Batch 1 needs 72 letters (10, section 11.2). K-29 makes 14, so 58 have no task. Make them during milestones 4.1–4.3. They must be ready before BM-1b. Done means: all pass the rule check. |
| N-3 | New tasks needed, Writer, later | **Letters 73–200.** 128 letters for batches 2 and 3a also have no task. Plan them with BM-2 and BM-3a. Milestone 4.12 checks all 200. |
