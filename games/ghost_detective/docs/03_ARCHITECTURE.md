# Architecture

Version 1, 2026-12-26. Written by the Lead Engineer. Updated 2026-12-27: code exists. Tasks F-01 to F-06 are built. F-06b (the gaps of the case model) and F-07 (world, economy numbers) are built. The fixes of their first review are in.

**How to read this document**
- `STUDIO_LOOP.md` section 2 is fixed. This document follows it.
- "02", "05", "07", "08" and "10" are the numbered documents in this folder. "R2" and "R7" are in `research/`.
- **(SV)** means *start value*: a guess that we measure and then change.
- **(pin)** means: to pin in the smoke test (task F-26), and then written into section 10.5. Versions of ad, store and Play Games packages are in 08, section 6.1.
- Card numbers such as C4 and W2 come from the example case in 02, section 7.7.
- When code changes, this file changes in the same step.

**The architecture in one minute**
1. There are three parts of code: a **pure Dart core** (data and rules), a **Flutter app** (pictures and touch), and a **studio tool** (makes and checks cases).
2. The core is shared. The real game, the simulated players and the solver all use the same rules. So a case that passes in the studio behaves the same on the phone.
3. Cases are data. There is no code for a single case.
4. The game is drawn with normal Flutter widgets and canvas painting. **We do not need Flame in version 1.0** (section 3.1).
5. Rooms are painted by code in the studio and shipped as finished pictures. The tools, light and ghosts are drawn live on the phone.
6. After every action, one small file is saved in the background.
7. Everything is in the first download. No content is fetched later.

---

## 1. Overview

```
 WRITERS' FILES (YAML)             ART SCRIPTS (Python -> SVG)
 seeds, histories, story cases     rooms, objects, close-ups
          |                                   |
          v                                   v
 +---------------------+            +--------------------+
 | STUDIO TOOL         |            | ART BAKE           |
 | pure Dart           |            | SVG -> WebP        |
 | generator, solver,  |            | patches, slots,    |
 | robots, gate, pack  |            | brightness checks  |
 +---------------------+            +--------------------+
     |  uses    \                             |
     v           \  writes                    |  writes
 +-----------+    \                           v
 | CASE_CORE |     +----> app/assets/content + app/assets/art
 | pure Dart |                         |
 | data model|                         v
 | rules     |<------- uses ---- +-----------------------------+
 +-----------+                   | APP (Flutter)               |
                                 | screens, painters, save     |
                                 | files, services             |
                                 +-----------------------------+
                                       |            |
                                    fakes      real services (08)
```

| Part | What it is | Runs with | Needs a phone? |
|---|---|---|---|
| `case_core` | Data classes, conditions, rule engine, puzzle rules, points, save format, merge | `dart test` | No |
| `studio` | Generator, solver, checks, lazy robots, similarity gate, packer, reports | `dart run`, `dart test` | No. No Flutter engine. |
| `app` | The game | `flutter test`, `flutter build` | Only for the gates |
| `art` | Scripts that paint and bake pictures | `python` and the installed Chrome | No |

**What the app and the tool share:** everything in `case_core`. That is the data model, the engine, the lantern logic, the puzzle rules and the points. The solver must never have its own copy of a rule.

**Where the shared package lives:** `games/ghost_detective/packages/case_core/`. It does **not** go into the repo folder `shared/`. The repo rule says that code moves there only when a second game needs it.

### 1.1 What we reuse from AuraLink

I read AuraLink only as a reference. We copy ideas, no ids and no secrets.

| AuraLink pattern | What we do |
|---|---|
| Puzzles are JSON packs with a manifest. One `LevelCatalog` class loads them. Nothing else knows the format. | Same, with one `ContentCatalog`. AuraLink loads all packs at start (under 1 MB). We load an index at start and one case when it opens. |
| `core/` has no Flutter imports, so `tool/` runs with plain Dart | Same idea, but stronger: a separate package. The compiler stops a wrong import. |
| `AppServices.boot()` creates every object in one place. Tests give it fakes. | Same: `AppScope.boot()` |
| `ChangeNotifier` and `ListenableBuilder`, no state package | Same (section 4) |
| `KeyValueStore` on `SharedPreferences` | **Different.** Our saves are larger and need safe file writes (section 9). |
| Screenshots of real screens made by a file in `tool/` with `flutter test`, fonts loaded by hand | Same, extended into the screenshot tool (section 11.4) |
| Cloud read has three results: found, none, failed. A failed read is never treated as "no backup". | Same |
| Play Games app id and signing key are read by Gradle from files outside git. Without them the app still builds. | Same |
| Android: Java 17, R8 defaults, `flutter.minSdkVersion`, Gradle daemon off | Same start, but minimum SDK is set to 24 (08) and Gradle memory is much smaller (section 12.3) |

---

## 2. Repo layout

```
AuraGames/games/ghost_detective/
├─ app/                      Flutter project. Package name: ghost_app
│  ├─ lib/
│  │  ├─ main.dart           starts AppScope, nothing else
│  │  ├─ boot/               AppScope (composition root), build config
│  │  ├─ router/             screen list, Navigator, back button
│  │  ├─ state/              controllers (ChangeNotifier) around case_core
│  │  ├─ content/            ContentCatalog, picture loader, text loader
│  │  ├─ save/               file store, save queue
│  │  ├─ services/           interfaces; fake/ and plugin/
│  │  ├─ stage/              room picture, layers, ghost, light mood, screen shape
│  │  ├─ paint/              UV, EMF, radio, paper and brass painters
│  │  ├─ ui/                 buttons, panels, cards, dialogue box, text sizes
│  │  ├─ screens/<name>/     one folder for each screen of 02, section 13.1
│  │  ├─ puzzles/<type>/     the view of one puzzle type
│  │  ├─ l10n/               words of the buttons and settings (ARB files)
│  │  └─ dev/                scene list, self-run, frame log (never in a store build)
│  ├─ assets/content/        packed data, written only by the studio tool
│  ├─ assets/art/            baked pictures, written only by the art bake
│  ├─ assets/audio/  assets/fonts/
│  ├─ config/                service ids (example in git, local not in git)
│  ├─ test/                  unit, widget and golden tests
│  ├─ tool/shots/            screenshot tool
│  └─ android/
├─ packages/case_core/       pure Dart. Package name: case_core
│  ├─ lib/src/model/  condition/  engine/  readings/  lantern/
│  │         puzzles/  economy/  profile/  save/
│  └─ test/  test/fixtures/
├─ studio/                   pure Dart. Package name: ghost_studio
│  ├─ bin/studio.dart        one command line program
│  ├─ lib/src/load/  generate/  solve/  check/  robots/  gate/  pack/  report/
│  ├─ test/
│  └─ reports/               reports of accepted content, in git
├─ content/                  what people and writers edit (YAML)
│  ├─ town/  histories/  names/  text/  catalogue.yaml
│  ├─ paper/                 printed test cases, never shipped
│  ├─ seeds/ch01/  cases/  parcels/ch01/  cabinet/ch01/  letters/
│  ├─ economy.yaml  gate_rules.yaml  difficulty.yaml
│  └─ accepted/ch01/         frozen cases that passed everything
├─ art/                      Python scripts, palettes, room and object recipes
├─ tool/                     fl.sh (build lock), check_all.sh
├─ spikes/services_smoke/    throw-away app for the package test (F-26)
├─ docs/                     also docs/evidence/: QA, UI and phone reports
├─ progress/  assets/  marketing/
└─ builds/                   APK, AAB, logs, screenshots. Never in git.
```

### 2.1 Who may import what

```
app  ------> case_core
studio ----> case_core
case_core -> only the Dart SDK and `meta`
```

| Rule | How it is checked |
|---|---|
| `case_core` and `studio` never use Flutter | Their `pubspec.yaml` has no Flutter |
| `screens/`, `puzzles/` and `stage/` never import `services/plugin/` or an ad, store or Play Games package | Test `import_rules_test.dart` reads all imports |
| Only `services/plugin/` imports those packages | Same test |
| Only `save/` writes files | Same test (`dart:io` is allowed only there, in `services/plugin/` and in `dev/`) |
| Only the studio tool writes `assets/content/`, only the bake writes `assets/art/` | Each folder has a `manifest.json` with a hash of every file. A test compares them. |
| A screen never changes `CaseState` itself | `CaseState` has no public setters |

We do **not** use a Dart workspace. The three packages point to each other by path. So the studio tool never waits for Flutter packages.

### 2.2 Names

- Files and folders: `snake_case`. Classes: `UpperCamelCase`. JSON keys: `lowerCamelCase`, the same as the Dart field.
- The game title is not final. So no code, file or package uses a title. `ghost_app` is an inner name that players never see.
- Tests end with `_test.dart`. Golden pictures are named `<scene>__<phone>__<text size>.png`.

**Ids of content** (they never change after release, and are never used again for something else)

| Item | Id | Item | Id |
|---|---|---|---|
| Tutorial | `t00` | Cabinet puzzle | `z001`–`z320` |
| Story case | `s01`–`s12` | Letter | `l001`–`l200` |
| House file | `h001`–`h240` | Second-hand object | `g01`–`g12` |
| Cold file | `c001`–`c999` | Board step | `b01`–`b12` |
| Odd file | `o01`–`o24` | Address | `kl2` (Kettle Lane 2) |
| Parcel | `p001`–`p300` | Room picture | `r_kl2_parlour_a` |

Inside a case, ids are short: `C4`, `M2`, `V1`, `W2`, `F3`, `P1` (pane), `Z1` (puzzle). Outside, the full id is `h017/C4`.

**What the code checks** (`case_core/lib/src/model/ids.dart`)
- Every id in a data file has only letters, digits and `_`. Reading refuses anything else: `f.json: id is not a valid id: "a b"`.
- `ContentIdKind` knows the numbered ids of the table: one letter and a fixed count of digits. `h017` is a house file. `h17` and `h0017` are not.
- A cold file has three digits. 10, section 11.6 plans 108 of them, so two digits are not enough.
- An address is small letters and then digits: `kl2`. A room picture is `r_`, the address, one or more words, and one letter: `r_kl2_back_room_b` (`isRoomPictureId`).
- **A room picture without an address** has a second form: `r_`, a group word without digits, one or more words, and one letter: `r_town_records_a` (`isSharedRoomPictureId`). The group is `town` for a place that many cases share, `story` for the special room of one story case, and `office` for the office and the workbench. An address always has a digit and a group never has one, so the two forms cannot be mixed up. These pictures are listed in `World.sharedRooms` (section 5.13).
- A full id is two ids with one `/` between them.

**Ids in tests.** A case that exists only for tests has a word as its id, not a number: `ferry_house` (the example case of 02, section 7.7) and `small_case` (`packages/case_core/test/fixtures/small_case.json`). Such an id is valid in a data file and in a full id (`ferry_house/C4`). But `ContentIdKind.of` gives null for it, so it can never be taken for released content. A test case is never shipped. In tests of error messages the file is named `f.json` or `h017.json`. These files do not exist. The name is only there to prove that the message carries it.

---

## 3. Drawing

### 3.1 Flutter widgets or Flame?

**Decision: all screens of 02, section 13.1 are Flutter widgets. The moving parts are `CustomPainter` with one `Ticker`. We do not add Flame now.**

Reasons:
1. Our game is still pictures, cards, papers and slow light. Nothing collides, nothing falls, there are no crowds.
2. The busiest screen (a room with the UV light and a ghost) has fewer than 15 moving things. A `Ticker` is enough.
3. Flutter widgets give us text sizes, screen-reader labels, tap areas and golden tests for free. In Flame we would build these again.
4. One way of drawing means one kind of test.

This fits the fixed decision "Flame only where a game loop helps". Today no screen needs it. **When we would add it:** a screen needs more than about 50 moving sprites, or physics. Then only this screen uses it, inside a `GameWidget`. The Lead Engineer decides, with a measurement.

| Screen group (02, 13.1) | Drawn with |
|---|---|
| Title, story picture, dialogue, results, letters, settings, shop, register, history | Widgets with our paper and brass style |
| Office, room, close-up, item view, Farewell | `Stage` (3.2) with widgets on top |
| EMF, UV, radio, Memory glass, compare view | `Stage` plus one painter for each tool |
| Journal, table, lantern, desk, parcels, cabinet, catalogue | Widgets, cards as painted widgets |
| House map, town map, big board | Widgets on a painted background |
| Puzzles | One painter or widget group for each of the 16 types |

"It looks like an app" was a complaint about earlier games. So no screen uses a Material widget with its normal look. `ui/` has our own buttons, panels and cards. A test searches `screens/` for `ElevatedButton`, `AppBar`, `Card`, `ListTile`, `Dialog` and `SnackBar` and fails if one is found.

### 3.2 The stage: one picture space for all rooms

- Every room is designed in a space of **2400 × 1080 stage pixels** (R7). All positions in the data use these pixels.
- Scale = screen height ÷ 1080. The picture is centred.

| Screen shape | What is seen |
|---|---|
| 20:9 (2400 × 1080) | The whole picture |
| 18:9 to 19.5:9 | The middle part |
| 16:9 | The middle 1920 pixels |
| Wider than 20:9 | The whole picture, with a paper border left and right |
| 4:3 tablets and unfolded phones | The middle 1920 pixels fill the width, inside a paper frame |

- All clues and doors are in the middle 1600 pixels. The studio tool refuses a hotspot outside of it.
- The game is locked to landscape, in both directions. It runs in full screen, without the system bars.

### 3.3 How a room is drawn

```
 top
 11  tap areas and screen-reader labels (invisible)
 10  "show what I can tap" outlines
  9  tool layer: EMF wand, UV circle, glass plate
  8  glow of lamps (added light)
  7  ghost
  6  front object (moves a little for depth)
  5  light mood (colour change of the layers below)
  4  evidence objects in their slots, with a soft contact shadow
  3  state patches: drawer open, snow at the window, covered mirror
  2  swap patches: which furniture groups are on
  1  base picture
 bottom
```

| Layer | Form | Notes |
|---|---|---|
| Base picture | WebP, 2400 × 1080, no transparency | One for each dressed room |
| Swap and state patches | WebP rectangles with x and y | Made by comparing two full pictures (R7, 4.6). So shadows are always right. Two patches that can be on together must not overlap. The bake refuses overlaps. |
| Evidence objects | WebP with transparency, 512 × 512 at most | Placed in one of the slots of the room. Not baked in, because they change in every file. |
| Light mood | Numbers in data: a colour matrix, 1–3 soft lights, glow strength | 3 moods from one picture: evening, night with lamps, early morning. **We never ship 3 full pictures.** |
| Ghost | 3 poses, solid picture plus an edge mask. The painter adds see-through, mist and slow movement. | Above the light mood, so it stays the brightest thing |
| Hint outline | The outline comes from the object picture or from a patch mask | |

**Tap areas.** A hotspot is a rectangle of at least 150 × 150 stage pixels. When two areas overlap, the smaller one wins. The tap is tested in stage pixels by one function, `hitTest(area list, point)`, in `case_core`. So a robot and a finger use the same function.

**Where the pictures come from.** The fixed tools are Claude 3D Builds and code. The first art test showed that a 3D Builds picture is a flat technical drawing. It is good for shapes and layout, not as game art. So:
1. 3D Builds gives shapes and proportions where they help (tools, furniture).
2. A Python script paints the final room as vector art (SVG): colour steps, plum outline, patterns, shadows, light.
3. The **bake** opens the SVG in the installed Chrome without a window, takes a picture of 2400 × 1080, compares states, cuts the patches and saves WebP.

*Measured on this PC on 2026-12-26 with the unfinished office drawing of the art test:* one bake took about 6 seconds. The WebP was 220 KB at quality 80, 309 KB at 88 and 432 KB at 94. This is one picture. It is not proof for all rooms.

**Why we do not paint the SVG on the phone:** the drawing has many blurs and "multiply" layers. They are slow on a cheap phone, and each phone could draw them a little differently. A finished picture is always the same. The cost is download size (section 8.3).

If the art test chooses another way to paint, only the bake changes. The files that the app reads stay the same.

### 3.4 The tools

The *logic* of each tool is pure Dart in `case_core/readings/`. The painter only shows the result.

| Tool | Logic (pure Dart, tested with numbers) | Picture | Decision |
|---|---|---|---|
| **EMF** | `needleAt(point)`: strongest source, falling with distance. `HoldTimer`: 1 second still. `stripSamples(strip)`: a list of heights from feeling, height, beats and hum. | Wand, needle, paper strip | `CustomPainter`. The strip is one path. |
| **UV** | Circle radius 240 stage px, 260 px above the finger (SV). Fresh marks at once. Old marks fade in after 2 seconds still. `frameCheck`: is the trace inside the frame? | Blue room colour, traces only in the circle | `CustomPainter`. Draw the trace picture, then cut it with a soft circle (`BlendMode.dstIn`). The layer is only as large as the circle, so it is cheap. **No shader.** |
| **Radio** | `waveAt(dial)`: fuzz, station or voice. `clarity(dial)`: how mixed the letters are. Wave ends: a number shape that fits one partner. | Dial, wave window, letters | `CustomPainter` |
| **Memory glass** (waits for the owner) | Position of the plate. Second picture of the room. | Second picture cut by the plate | `CustomPainter` |
| Mist and ghost edge | Time only | Slow waves | `CustomPainter` first. A fragment shader is allowed as an extra, with the painter as fallback. |

**Why painters and not shaders.** They work in the same way on every phone and in every test. A fragment shader needs loading, and Flutter's page does not say how it behaves in tests. `ImageFilter.shader` works only on the Impeller engine and throws an error elsewhere, so it is forbidden.

**Two limits we accept.** `flutter test` draws with a software engine on Windows. A phone uses the graphics chip. So a golden test proves shape, position and text. It does not prove speed or the exact colour on a phone. The owner's phone does that.

**How each tool is tested**

| Tool | Number tests | Golden scenes |
|---|---|---|
| EMF | Each feeling has its own sample list. Beats can be counted back from the samples. A hum adds teeth. A move smears. | `emf_hum`, `emf_longing_2`, `emf_mixed`, `emf_zero`, all 4 feelings side by side |
| UV | Nothing is visible outside the circle. The old layer is at 0% before the time and 100% after. | `uv_empty`, `uv_fresh`, `uv_old_half`, `uv_old_full`, `uv_frame_cut` |
| Radio | Text is readable only near the voice. Each wave end fits exactly one partner. | `radio_fuzz`, `radio_station`, `radio_voice`, `radio_join` |

Time is never read from the clock in a painter. It is given as a number. So each golden picture is always the same.

### 3.5 Side columns, safe areas, text, comfort

**Columns.** Left: journal, map, tool bag, last tool, back. Right: settings, 4 bag slots, hint (02, 13.2). Each button is 150 stage pixels. On a 16:9 phone each column has only 160 pixels outside the free middle. This is tight. Golden tests check it on all sizes.

**Safe areas.** The picture goes under the camera hole. The columns do not. A column moves inwards by the size of the hole, on that side only.

**Text sizes.** Three sizes in Settings: body text 40, 48 and 58 stage pixels (SV). At the first start, the game takes "large" if the phone's own text setting is 1.3 or more. After that only the game setting counts, so text never becomes larger than its paper. All text boxes grow or scroll. No text is cut. Text is never part of a picture, except as decoration.

**Left-handed mode.** One flag, `mirrorControls`. It exchanges the two columns and moves the wand and the light to the other side of the finger. The room itself is not mirrored.

**Calm mode.** One flag, `calm`. The painters read it: no flicker, no shaking, fades twice as long, softer sounds.

**Easy hands.** One flag. A tap places the wand, the light or the dial. The hold is done by itself. Every drag in the game must have this tap way. A test plays the tutorial with taps only.

All flags are in one class, `ComfortSettings`. It is given to widgets from above. No widget asks the phone directly.

---

## 4. State, navigation, and the main rule

### 4.1 The main rule

**Game logic is pure Dart in `case_core`. It imports no widget.** A widget shows a state and sends an action. It never decides if something is right, open, free or paid.

### 4.2 State management

**Decision: `ChangeNotifier` and `ListenableBuilder`, the same as AuraLink. No state package.**

- AuraLink uses this for 640 boards, saves, a shop and cloud backup, and it works.
- Our real state is one immutable object (`CaseState`) from a pure function. A package like Riverpod or Bloc would mostly repeat what the engine already does.
- It is part of Flutter. No version can break it.

| Controller | Holds | Lives |
|---|---|---|
| `CaseController` | `CaseState`, sends actions to the engine, gives events to the screen, asks for a save | While a file is open |
| `ToolController` | Position, hold time, dial. Changes in every frame. Not saved. | While a tool is out |
| `ProfileController` | `ProfileState`: chapters, desk, points, goods, letters | Always |
| `SettingsController` | Comfort, sound, language | Always |
| `AdsController`, `StoreController`, `CloudController` | See section 10 | Always |

Screens listen only to the part that they show, with a small `Select` widget. So a needle that moves does not rebuild the bag.

`AppScope` creates all of these once. It is an `InheritedWidget`. There are no global variables and no singletons.

### 4.3 Navigation

- One `Navigator` and one list of screens (`enum Screen`). Each screen gets its arguments as a small class.
- Tools, close-ups and the bag are **modes of the room**, not new screens. Journal, table, lantern, map, puzzle and hint are screens above the room.
- Where the player is inside a case is part of `CaseState`. After a restart, the router builds the same stack again.
- The Android Back button is handled in one place (`router/back_rules.dart`): close the top screen; in a room, open the pause menu; never quit without asking; never an ad.
- We do not use `go_router`. We have no web links.

---

## 5. The case data model

### 5.1 Rules for all data files

1. Writers edit **YAML** in `content/`. The app reads **JSON** in `app/assets/content/`. The packer translates.
2. In the YAML, text stands next to its card, because this is easy to write. The packer moves all player text into text files (section 8.4).
3. **The Dart classes below are the schema.** The JSON key is the field name. A field with `?` may be missing. A list or map that is empty may be missing. A true-or-false field that is `false` may be missing. A number that the classes below mark with "default 0" may be missing if it is 0 (only `closingBonus`). Everything else is required, also a condition that is `{}`. An unknown key is an error. **Missing is not the same as `null`:** a `null` for a list, a map or a true-or-false field is an error. A `null` for another optional field (`?`) is read like a missing field.
4. Reading is written by hand with a small `JsonReader`. No code generator. Every error names the file and the place: `h017.json: panes[1].answers[2].id is missing`.
5. Every class has `static read(JsonNode)` and `toJson()`. `toJson()` leaves out what may be missing: an empty list, an empty map, a `null`, a `false`, and a 0 of a "default 0" field. So a file that is read and written again does not grow. A list that is a set (`oddRules`, `mainTools`) is written in the order of its enum, whatever order the file had. So the same set is always written the same. Every other list keeps its order.
6. The classes extend `ModelData`. All fields are `final`. **What cannot be changed:** everything that `read` gives back. That is the object, every list, map and set in it, at every depth, also the parts of `all` and `any` in a condition and the inside of a puzzle `layout`. **What can be changed:** a list that a caller hands to a constructor in Dart code is not copied. If the caller keeps it and changes it, the object changes too. Only tests build objects this way. The app and the studio tool always use `read`.
   Two objects are equal (`==`) if they are of the same class and are written the same. This writes both as JSON text, so it is slow. It is for tests and tools. **The engine never uses `==` on a whole model object.** It compares ids, and it uses `pair.sameAs(other)` for pairs.
7. Studio-only data (truth, jobs, reader list) is in separate classes. The packer removes it. A test proves that it is not in the app.

### 5.2 Conditions

```dart
sealed class Cond {}
class Always extends Cond {}
class AllOf extends Cond { final List<Cond> of; }
class AnyOf extends Cond { final List<Cond> of; }
class HasItem extends Cond { final String id; }        // ever picked up
class HasCard extends Cond { final String id; }
class HasFinding extends Cond { final String id; }
class PaneLit extends Cond { final String id; }
class PuzzleDone extends Cond { final String id; }     // solved or skipped
class SwitchIs extends Cond { final String id; final bool on; }
class RoomVisited extends Cond { final String id; }
class TriggerFired extends Cond { final String id; }
class FarewellStep extends Cond { final int atLeast; }  // step n has been reached: it has started
class FarewellDone extends Cond {}                     // the whole Farewell is over: the gesture is done
class FindingsAtLeast extends Cond { final int atLeast; }   // so many findings of the case, whichever
class FileFinished extends Cond { final String id; }
class ChapterOpen extends Cond { final int number; }
class FinishedAtAddress extends Cond { final String address; final int atLeast; }
class HasEquipment extends Cond { final Equipment id; }
class CardStamped extends Cond { final String id; }    // the player stamped this card, right or wrong
class HotspotTapped extends Cond { final String id; }  // tapped once while active. For a lock or door: opened.
```

```json
{"all": [{"paneLit": "P1"}, {"hasCard": "W2"}, {"hasFinding": "F4"}]}
{"any": [{"switchIs": ["wall_light", false]}, {"puzzleDone": "Z1"}]}
{}
```

`{}` means always. **There is no NOT.** Everything except a switch only grows. So a thing that was open never closes again, and a player cannot lock themself out. A switch can always be moved back.

**The exact JSON.** A condition is an object with exactly one key, or `{}`.

| Class | JSON | The value is |
|---|---|---|
| `Always` | `{}` | - |
| `AllOf` | `{"all": [ ... ]}` | a list of conditions |
| `AnyOf` | `{"any": [ ... ]}` | a list of conditions |
| `HasItem` | `{"hasItem": "small_key"}` | an id |
| `HasCard` | `{"hasCard": "W2"}` | an id |
| `HasFinding` | `{"hasFinding": "F4"}` | an id |
| `PaneLit` | `{"paneLit": "P1"}` | an id |
| `PuzzleDone` | `{"puzzleDone": "Z1"}` | an id |
| `SwitchIs` | `{"switchIs": ["wall_light", false]}` | a list of two: the id, and on or off |
| `RoomVisited` | `{"roomVisited": "hall"}` | an id |
| `TriggerFired` | `{"triggerFired": "t1"}` | an id |
| `FarewellStep` | `{"farewellStep": 2}` | a whole number: this step has been reached, or a later one |
| `FarewellDone` | `{"farewellDone": true}` | always `true` |
| `FindingsAtLeast` | `{"findingsAtLeast": 1}` | a whole number, 1 or more |
| `FileFinished` | `{"fileFinished": "h017"}` | an id |
| `ChapterOpen` | `{"chapterOpen": 3}` | a whole number |
| `FinishedAtAddress` | `{"finishedAtAddress": ["kl2", 4]}` | a list of two: the address, and at least this many files |
| `HasEquipment` | `{"hasEquipment": "uv"}` | a name of `Equipment` |
| `CardStamped` | `{"cardStamped": "M1"}` | an id |
| `HotspotTapped` | `{"hotspotTapped": "desk_lamp"}` | an id |

- Two keys in one object are an error. An unknown key is an error. So is a list that does not have exactly two values, for `switchIs` and `finishedAtAddress`.
- `CardStamped` and `HotspotTapped` were added for the written cases (06): "the back room opens after M1 is stamped", "the desk is active after the lamp was tapped". Both only grow, like all others. 02, section 16.2 lists them.
- **`farewellStep` n means: step n has been reached.** A step is reached when it starts, not when it is done. So `{"farewellStep": 5}` is true as soon as step 5 begins. "The Farewell is finished" is its own condition: `{"farewellDone": true}`, true when the gesture is done. `{"farewellDone": false}` is an error of reading, because it would be a NOT. Both only grow. The link check refuses both in a case without a Farewell.
- **`findingsAtLeast`** counts the findings of this case that the player has, whichever they are. "After the first finding" is `{"findingsAtLeast": 1}`. It only grows. A number below 1 is an error of reading. A number above the number of findings of the case is a problem of the link check. The state answers through `CondFacts.findingsCount`; `CondFacts.farewellDone` answers the other.
- **Empty lists.** `{"all": []}` is always true, the same as `{}`. `{"any": []}` is never true. Both load without an error. A writer should use `{}` for "always".
- `all` and `any` may hold each other, to any depth.
- Two conditions are equal if they are written the same. `{"all": [a, b]}` and `{"all": [b, a]}` are not equal, but they hold in the same cases.
- A condition does not read the state of the game itself. It asks the interface `CondFacts`: `holds(facts)`. The engine, the solver and the tests each give their own `CondFacts`.
- A test (`condition_test`) proves with random trees that only a `switchIs` can go from true to false.
- **NOT was asked for again, and is still refused** (task F-06b). The written cases have a meter source that "falls to 0 after the goodbye", and a board card that is made from this silence. Neither needs a NOT:
  - *The meter after the goodbye is one rule of the engine, not data* (02, section 9.4). When the gesture of the Farewell is done, a source reads 0 if it is tied to a ghost (`EmfSource.ghost`) or is the `sevenBeatSource`, **and its strip is already printed** (the player has its `card`). A source whose strip was never printed keeps its old reading until the player prints it once. So no evidence is lost by saying goodbye: the case file stays open, and a seal that is found later still pays (07, section 2.2). Strips that are printed stay as they are. The hum of the house (a source without a ghost, and every `humCircuit`) is never silenced. The whole rule is off in a file with the odd rule `goodbyeFirst`. The rule reads only things that grow (the Farewell step, the cards), so it is no NOT in the data.
  - *A source that goes silent in the middle of a case* is a hidden circuit. The case has a `Circuit` that no hotspot switches. The source has `activeWhen: {"switchIs": ["bench_live", true]}`. A `Trigger` turns it off with `setSwitch`. A switch is the one thing that may go from true to false, so this is inside the rule.
  - *The board card is a card of the board step, not of the case.* A `BoardStep` has its own file with one room (section 5.13). The step does not measure the silence again. What the player brings from the story case, such as the finding F3 of story case 1, is written there as a card with `startsKnown`. `world_test` has a step with a silent thing (`height` 0) as an example of the form.

### 5.4 The case

```dart
class CaseFile {
  final int format;              // of the file layout
  final String id;               // never changes
  final int rev;                 // goes up with every content fix
  final CaseKind kind;
  final int chapter;             // 0: in no chapter. Only for kind tutorial.
  final String? address;         // none for a parcel
  final int year;                // age of the house
  final Mood mood;
  final int minutes;             // length label
  final Cond opensWhen;
  final List<ToolId> mainTools;  // CR5. A set: each tool once.
  final bool showBeats;
  final List<GhostInfo> ghosts;  // 0, 1 or more
  final Set<OddRule> oddRules;
  final Cond askingOpens;        // start, or after pane 1
  final String startRoom;
  final List<Person> people;
  final List<Room> rooms;
  final List<CloseUp> closeUps;
  final List<Item> items;
  final List<EvidenceCard> cards;
  final List<Circuit> circuits;
  final List<EmfSource> emf;
  final List<UvTrace> uv;
  final List<RadioMessage> voices;
  final List<RadioAnswer> answers;
  final List<GlassView> glass;
  final List<Puzzle> puzzles;
  final List<Finding> findings;
  final List<PairNote> pairNotes;
  final List<Pane> panes;
  final List<Goal> goals;
  final List<Trigger> triggers;
  final List<HandbookPage> handbookPages;   // pages that this case adds to the handbook
  final Farewell? farewell;      // none for a parcel
  final Ending ending;
  final int closingBonus;        // default 0. Written by the studio tool (07, 10)
  final List<Retired> retired;   // section 5.12
}

class GhostInfo { final String id; final String personId;
                  final int beats;                  // 0: the case shows no beats
                  final String look;
                  final String? falseBeliefCard; }  // the radio card with the one thing it has wrong
class HandbookPage { final String id; final Cond opensWhen; }   // {} = from the start of the case
class Person { final String id; final PortraitKind portrait; final List<PersonFact> facts; }
enum PortraitKind { photo, silhouette, painting, letter, voice }   // letter, voice: known only by that
class PersonFact { final String id; final String shownBy; }   // a card or a finding
class Circuit { final String id; final bool startsOn; }
class Retired { final String id; final String? becomes; }    // section 5.12
```

- `format` is 1 now (`CaseFile.currentFormat`). A file with another number is refused, with a clear message.
- `CaseFile.parse(text, file: 'h017.json')` reads the text of a whole file.
- `oddRules` and `mainTools` are lists in JSON. An entry that is listed twice is an error. They are written in the order of the enum. The values of `OddRule` are in section 5.14.
- **The one false belief of a ghost** is a fact about the ghost: `falseBeliefCard`. It is a card that a voice or an answer of this ghost gives. In the tutorial it is the card of a voice (W1). In the Ferry House two answers give it (W3). So it cannot be a mark on one answer.
- **A fact of a person** is shown when the player has `shownBy`: a card or a finding. Story case 1 has "Carried the copper pot (F1)".
- **`falseBeliefCard` may be missing.** 02, section 6.5 says that each ghost *can* be wrong about one thing: at most one. Every case has a gap (02, section 9.2), but the belief is not always a radio card of the file. A house file needs only two main tools, and an odd file or a parcel only one (02, CR5), so a file can be without the radio. The odd rule `radioSilent` says the same. A parcel has no ghost at all. If the field is given, the link check still wants a voice or an answer of this ghost that gives the card. **If the radio is in `mainTools` and the case has a ghost, at least one ghost must have a `falseBeliefCard`.** The link check refuses the file otherwise. With two ghosts, one of them may be right about everything.
- A switch and a circuit are the same thing. `switchIs`, `setSwitch`, `humCircuit` and the target of a `switchKind` hotspot all name a `Circuit.id`.
- **Fields that a case may not have.**
  - `GhostInfo.beats` is required, but it may be 0: the ghost has no beats, as in the Ferry House. The link check refuses 0 together with `showBeats: true`. A number below 0 is an error of reading.
  - `chapter` may be 0 only if the kind is `tutorial`: the tutorial is in no chapter (section 5.13). For every other kind 0 is an error of reading, and so is a number below 0 for all kinds.
  - `closingBonus` may be missing and is then 0. A 0 is not written.
- **The handbook.** `handbookPages` lists the pages that this case adds to the handbook of the journal: `{"id": "silence", "opensWhen": {"any": [{"hasCard": "M2"}, {"hasCard": "M4"}]}}`. A page can be read from the moment `opensWhen` holds; `{}` means from the start of the case. Title and text are in the text file: `handbook.<id>.title` and `handbook.<id>.body`, both required (section 8.4). The ids differ inside one case. The handbook is not a thing to get: there is no `handbook` in `gives`, and `Equipment` has no such name. The effect `openHandbook` (section 5.10) only opens the journal at a page; it does not make a page readable.
- `startRoom` must be a room of the case. **A parcel has exactly one room: its workbench** (section 5.13).
- A complete small example is `packages/case_core/test/fixtures/small_case.json`. It has every field at least once.

A person's name is text, so it is in the text file. **"Is this the ghost" is only in `ghosts`.** No screen may read it before pane 1 is lit. Only the engine gives it out.

### 5.5 Rooms, dressings, hotspots, items

```dart
// In the world data. Used by many cases.
class RoomPicture {
  final String id;               // r_kl2_parlour_a
  final String shell;            // kit room
  final int age;                 // 1900, 1930, 1960, 2005
  final bool mirrored;
  final String base;             // picture file
  final List<Patch> swaps;       // 3 furniture groups
  final List<Patch> states;      // drawer_open, snow, covered_mirror
  final List<Slot> slots;        // places for objects
  final Map<Mood, MoodLight> moods;
}
class Patch { final String id; final String group; final String file; final int x, y; }
class Slot { final String id; final Area area; final SlotSize size; final Area tapArea; }
enum SlotSize { small, medium, large }
class MoodLight { final List<double> matrix; final List<SoftLight> lights; final double glow; }
class SoftLight { final int x, y, radius; final String colour; final double strength; }

// In the case.
class Room {
  final String id;
  final String picture;          // RoomPicture.id
  final int mapX, mapY;
  final String? left, right;     // rooms for the side arrows
  final Cond opensWhen;
  final Mood? mood;              // the light of this room. Null: the mood of the case.
  final List<String> swapsOn;
  final List<StateRule> statesOn;     // patch id + condition
  final List<PlacedObject> objects;   // object + slot + state + condition
  final List<Hotspot> hotspots;       // at most 8
}
class StateRule { final String patch; final Cond when; }
class PlacedObject { final String object; final String slot; final String? state; final Cond when; }
class CloseUp { final String id; final String picture; final String parentRoom;
                final List<Patch> states;          // drawer_open, key_gone. A close-up has no RoomPicture.
                final List<StateRule> statesOn;    // patch id + condition, like a room
                final List<Hotspot> hotspots; }

class Hotspot {
  final String id;
  final Area area;               // at least 150 x 150
  final HotspotKind kind;        // story, item, container, lock, machine, switchKind, door, screen
  final String? target;          // close-up (container), puzzle (lock, machine), room (door),
                                 // circuit (switchKind) or office screen (screen).
                                 // None for story and item: a target there is a link problem.
  final Cond activeWhen;
  final Cond needs;              // with a text for "not yet"
  final String? needsItem;
  final List<Gain> gives;
}
class Gain { final GainKind kind; final String id; }
enum GainKind { item, card, equipment }   // equipment: id is a name of Equipment, such as "uv"

class Item {
  final String id; final String picture;
  final List<String> usedAt;     // hotspot ids. Leaves the bag after the last one.
  final String? opensPuzzle;     // used at one of usedAt, it opens this puzzle
  final String? combinesWith; final String? makes;
  final List<Gain> examineGives;
  final bool isEvidence;
}
```

Notes on the JSON of these classes:
- The keys of `moods` are the names of `Mood`: `{"evening": {...}, "night": {...}}`. Another key is an error.
- `MoodLight.matrix` has exactly 20 numbers: 4 rows of 5. `SoftLight` is in stage pixels. Its `colour` is exactly 6 hex digits, such as `ffd9a0`. Anything else is an error.
- **The light of one room.** `Room.mood` is one of the names of `Mood`, like the mood of the case: `"mood": "night"`. If it is missing, the room has the mood of the case. The tutorial uses it for the back stairs (06, 1.4).
- **A tap that does something** (06, 1.5: the first tap on the desk lamp turns the light on). A hotspot has no `effects`. The writer makes a `Trigger` with `when: {"hotspotTapped": "<hotspot>"}` and the effects (section 5.10). A hotspot of kind `story` or `item` has no `target`. If one is given, the link check refuses it, so a target is never ignored in silence.
- **A lock** opens in one of three ways: a puzzle (`target`), a key (`needsItem`), or something that happened (`needs` is not `{}`). A key lock has no `target`. A lock with none of the three is an error of the link check. A `machine` always needs its puzzle.
- **A tool in a box:** `{"kind": "equipment", "id": "uv"}` in `gives`. Reading refuses an id that is not a name of `Equipment`.
- `PlacedObject.object` is the picture of the object. `slot` is a slot of the room picture. `state` is the form that is shown, such as `open`. The object is seen while `when` holds.
- `StateRule.patch` is a state patch of the room picture. It is on while `when` holds.
- **A close-up has its own state patches.** It has no `RoomPicture`, so the patches are in the case: `states`. `statesOn` turns them on, as in a room. Examples of 06: the drawer is open, the lid is lifted and the key is gone, the candle is gone, the tag shows its back. The link check wants every `statesOn[].patch` to be a patch of the same close-up, and each patch id once. Two patches of one `group` are two pictures of the same thing; the last rule that holds wins.
- **A box that gives a thing without a close-up** (tutorial H13) is a hotspot of kind `item`, not a `container`. A `container` always opens a close-up. The words "box" or "tin" in a written case do not choose the kind. What the tap does chooses it.
- The model does not check sizes and counts (150 x 150, at most 8 hotspots, height 0–5). The studio tool does that (section 7.5, S10).

**An item that opens a puzzle** (tutorial: the torn paper on the round table). The table is a `container` and stays one: a tap opens its close-up. The item names the table in `usedAt` and the puzzle in `opensPuzzle`. Used there, it opens the view of the puzzle. The puzzle has `opensWhen: {"hasItem": ...}`. Such an item leaves the bag when the puzzle is solved or skipped, not at the use. The link check wants a puzzle, and at least one hotspot in `usedAt`. The written "close-up K5" has no entry of its own: its only content is the puzzle.

**An item that the Farewell uses** (a candle, a lid, a spoon) is listed in `Farewell.items` (section 5.11). It may have no `usedAt` at all.

**A reading on a thing that goes into the bag** (story case 1: the ribbon on the spoon). A reading is always at a place: a room or a close-up. So the trace is in the close-up where the thing lies, and the hotspot that gives the item has `needs: {"hasCard": ...}` with the card of the trace. The photo comes first, then the pocket. No field is needed.

**A hotspot has one kind for its whole life.** What looks like a change of kind in the written cases is one of these forms. `written_cases_test` has each of them.

| The writer says | In the file |
|---|---|
| "Locked until pane 1, then a machine" | A `machine` with `needs: {"paneLit": "P1"}`. Before that the tap gives its "not yet" text. |
| "A story thing first, a door later" | A `door` with `needs`. The "not yet" text is what the story thing says. |
| "A door and an EMF source" | A `door`, and an entry in `emf` at the same place of the picture. A source is never a part of a hotspot. |
| "A lock, and a close-up behind it" | A `container` with `needs` or `needsItem`. The lock with its puzzle is a hotspot inside the close-up. What lies behind it has `activeWhen: {"puzzleDone": ...}`. |
| "The table is a container, and the torn paper opens a puzzle on it" | `Item.opensPuzzle`, see above |

**A lock or machine whose puzzle is done takes no more taps.** This is a rule of the engine, for every case. `Hotspot.closedByPuzzle` is the puzzle of a `lock` or `machine` with a `target`. `Hotspot.takesTaps(facts)` is false when that puzzle is solved or skipped. From then on a tap on the area goes to the thing behind it. So a lock and the drawer behind it may lie on one area, without a NOT: the lock stops by a rule that only grows, and the drawer starts with `activeWhen: {"puzzleDone": ...}`.

**Two hotspots on one area are an error of the link check**, in the same room or the same close-up. The only exception is this pair: a lock or machine with a puzzle, and a hotspot that is *behind* it. `Hotspot.isBehind(other)` says so: its `activeWhen` can hold only when that puzzle is done (`Cond.requires`: the condition itself, an `all` with it, or an `any` whose parts all need it). A lock with a key and no puzzle hides nothing, so nothing may lie on it. Areas that only touch do not overlap. A room and its close-up are two pictures, so their areas are not compared.

**`needsItem` and `usedAt` say the same thing twice, and must agree.** If a hotspot has `needsItem`, that item must name the hotspot in `usedAt`. The link check refuses the file otherwise, because the item would leave the bag too early or never.

A **dressing** is one row in `content/town/rooms.yaml`: shell, wallpaper, floor, furniture for the places, window, door, mirror, age. The bake turns it into one `RoomPicture`. A check says that two dressings of the same shell differ in at least 4 of 5 points (10, 4.2).

### 5.6 Cards and readings

```dart
class EvidenceCard {
  final String id;
  final CardKind kind;
  final ProofKind proof;
  final String? picture;
  final String? room;
  final List<When> when;         // none, one, or more. JSON: one object, or a list of them.
  final int group;               // CR11
  final String? replaces;        // the old view moves to the back
  final String? nameChange;      // card or finding that changes the name and text of the card
  final bool startsKnown;        // the call
  final bool optional;           // kind truth, seven beats
}

class EmfSource {
  final String id; final String place; final int x, y, reach;
  final int height;              // 0-5. 0 is a silent thing.
  final Feeling? feeling; final String? ghost;
  final int? beats;              // if not those of the ghost. The seven-beat thing has 7 and no ghost.
  final String? humCircuit;      // square teeth while this circuit is on
  final int? humHeight;          // height while the hum is on. Null: the same.
  final String? card;            // the clean strip. Null: the needle moves, but there is no card.
  final String? humCard;         // the strip with hum
  final Cond activeWhen;
}

class UvTrace {
  final String id; final String place;
  final List<UvLayer> layers;    // bottom to top
  final Area frame;              // must be inside the photo
  final String card;
  final Cond activeWhen;
}
class UvLayer { final UvForm form; final bool old; final String? person; final String file; final UvStuff stuff; }
enum UvForm { print, glove, wipe, cleanShape, glue, ink, footprint, smoke, ring, drops, writing }   // 02, 6.3; 06
enum UvStuff { hand, ink, glue, soap, dust, sugar, wax, pencil, chalk, smoke, flour }   // used by the light filters

class RadioMessage {
  final String id; final String? ghost;     // a voice has a ghost. A station has none.
  final List<String> rooms;      // clear here. Only here it becomes a card.
  final List<String> weakRooms;  // weak here: the same pieces, words with gaps, no card
  final bool isStation;          // the same in every room
  final List<VoicePiece> pieces;
  final List<int> order;         // every piece id, exactly once
  final List<SoundSign> behind;  // bells x 7, train, rain
  final String? card;            // a voice has a card. A station may have none.
  final int? askLimit;           // 1 or more: questions answered in one visit, then a rest. Null: no limit.
  final Cond activeWhen;
}
class VoicePiece { final int id; final int dial; final int leftEnd, rightEnd; }   // all three: 0-100
class SoundSign { final String sound; final int? times; }    // {"sound": "bells", "times": 7}

class RadioAnswer {
  final String ghost; final String about;   // card or finding
  final Question question;
  final String? card;            // null: only a line of text. Two answers may give the same card.
                                 // But one ghost, one `about` and one question have one answer.
  final Cond activeWhen;
}

// Memory glass. The tool waits for the owner (section 13.2). The data has its place.
class GlassView {
  final String id; final String place;   // room or close-up
  final String picture;          // the second picture of the place
  final Area frame;              // the part that is different. The plate must cover it.
  final String card;
  final Cond activeWhen;
}
```

**A card with more than one time** (tutorial, C0: 3 October 2005, and a Friday in June 1968). In JSON `when` is one object, `{"day": "1934-03-02", "hour": 21}`, or a list of such objects. `toJson()` writes one time as the object and two or more as the list. An empty list is read as no time and is not written.

**The unit of the dial.** `VoicePiece.dial`, `leftEnd` and `rightEnd` are whole numbers from 0 to 100 (`VoicePiece.dialMax`), in every file: a case, a letter, a parcel. Another number is an error of reading. For a wave end 0 is the flat end; an end fits the partner with the same number.

**The radio needs a rest** (06, 1.10). `askLimit` on a voice says how many questions it answers in one visit of a room. After that the voice says its line `voices.<v>.rest` (required when `askLimit` is set, section 8.4) and answers again when the player has a new card or comes into the room again. The count itself is state of the engine. A number below 1 is an error of reading. A station answers no questions, so `askLimit` on a station is a problem of the link check. A letter has none either.

Rules that the link check holds (section 5.16):
- `nameChange` may name a card or a finding. In the tutorial M2 is "An apron" until card C1 is read.
- A voice (`isStation` false) must have a `ghost` and a `card`. A station must not have a `ghost`.
- `humCard` and `humHeight` need a `humCircuit`. Tutorial lamp: `height` 3, `humHeight` 5.
- A `feeling` needs beats: a `ghost`, or `beats` of its own.
- A strip card has one truth. Two sources may give the same card if their truth is the same: the same feeling and the same beats (those of the source, or of its ghost). Story case 1 has this: card M3 comes from a thing in the room and from the same thing in its close-up. Two sources with another truth, or `card` and `humCard` together, must not name the same card. `sourceTruth` in `model/strips.dart` is the truth of one source.
- A strip of a ghost shows a feeling: a source with a `ghost`, a `card` and a height above 0 must have a `feeling`. A silent thing (height 0) has no feeling.
- **A weak voice** (story case 1: clear in the store room, weak in the kitchen). `weakRooms` lists the rooms where the voice is weak. The pieces and their places on the dial are the same. The words are shown with gaps, and joining the pieces gives no card. How many letters are left (the writer says two thirds) is a number of the radio maths (F-10), not of the case. A room is in `rooms` or in `weakRooms`, never in both, and only once. A voice with `weakRooms` is clear in at least one room. A station has no `weakRooms`.
- **The hum strip is its own `EvidenceCard`.** The clean strip names it with `replaces`. So the Ferry House file has 17 card entries for the 16 cards of the design. A rule such as "all evidence found" must skip a card that another card replaces.

**Where "the stamp was right" lives.** Three places, and only one of them is stored:

| What | Where | Example |
|---|---|---|
| The truth of the strip | The case file: `EmfSource.feeling`, and `EmfSource.beats` or the `beats` of its ghost | Promise, 5 beats |
| The stamp of the player | The state: `CaseState.stamps[card]` (section 6.2) | Promise, 4 beats |
| "The stamp is right" | **Nowhere.** It is asked each time: `stripTruth(caseFile, card).isRight(...)` in `model/strips.dart` | false |

- `stripTruth` gives the feeling and the beats that a right stamp has. A hum strip and a silent strip have no feeling and no beats. For a card that no source gives, it gives null.
- The beats count only if the engine asks the player for them (`withBeats`).
- A wrong stamp is never refused (02, section 7.2). So `cardStamped` is true for a right and for a wrong stamp. When a wrong stamp matters, at the table or in the lantern, the engine asks `isRight` and shows the standard line `strip.again` ("Let me look at this strip again").
- Because it is not stored, a content fix that changes the beats of a source judges an old save by the new truth (section 5.12).

A question without a `RadioAnswer` gets one of the standard lines ("I never saw this"). The lines rotate. They are never chosen at random.

Example, card V1 with its trace:

```json
{"cards": [{"id": "V1", "kind": "uvPhoto", "proof": "light", "room": "waiting",
            "picture": "uv_lamp_key", "group": 1}],
 "uv":    [{"id": "V1t", "place": "closeup_lamp_key", "frame": {"x": 900, "y": 380, "w": 420, "h": 360},
            "layers": [
              {"form": "print", "old": true,  "person": "nell", "file": "print_small", "stuff": "hand"},
              {"form": "print", "old": false, "person": "ivo",  "file": "print_patch", "stuff": "hand"},
              {"form": "smoke", "old": false, "file": "lamp_smoke", "stuff": "dust"}],
            "card": "V1", "activeWhen": {}}]}
```

### 5.7 Puzzles: 16 types as data

```dart
class Puzzle {
  final String id;
  final PuzzleType type;
  final String? twist;           // a named extra rule of this type
  final PuzzleLevel level;       // easy, medium, hard
  final Map<String, Json> layout;   // an object. Read by the class of this type.
  final List<Json> solutions;    // written and proved by the solver
  final List<String> clueCards;  // cards that hold the clue
  final List<String> clueHotspots;   // or things in a room, such as three clocks on a wall
  final Cond opensWhen;
  final List<Gain> gives;
}

typedef Json = Object?;          // any JSON value
enum PuzzleLevel { easy, medium, hard }
enum PuzzleType { numberLock, symbolLock, ... }    // the 16 names of the table below

// Not built yet. It comes with the first puzzle type.
abstract interface class PuzzleRules<L, S, M> {
  L readLayout(Json j);
  S start(L layout);
  S? apply(L layout, S state, M move);     // null: not allowed
  bool isSolved(L layout, S state);
  Iterable<M> moves(L layout, S state);    // for the solver
  Json writeState(S state);
  S readState(Json j);
}
```

| # | `PuzzleType` | Layout holds | A move is |
|---|---|---|---|
| 1 | `numberLock` | wheels, signs on each wheel, code | turn wheel |
| 2 | `symbolLock` | rings, pictures, code | turn ring |
| 3 | `putInOrder` | cards, order rules | move card to place |
| 4 | `tornThing` | pieces with outline, place and angle | move, turn |
| 5 | `circuit` | switches, wires, joints, lamps, wanted lamps | tap switch, turn joint |
| 6 | `scales` | things with hidden weight, number of weighings, question | put on side, weigh, answer |
| 7 | `overlay` | picture, sheet, right place, angle, flip | move, turn, flip |
| 8 | `code` | text in code, key, what is known | turn wheel, type letter |
| 9 | `compareShapes` | target shape, choices | choose, turn |
| 10 | `whoWhere` | people, places, statements, number of false ones | put token |
| 11 | `levers` | levers, parts, which lever moves which part, goal | pull lever |
| 12 | `planRings` | plan, rooms, distance for each room, hum rooms | measure, mark a place |
| 13 | `humHunt` | wires, shared switches, ghost pulse | tap wire |
| 14 | `layers` | marks, "covers" pairs | put in order |
| 15 | `waveEnds` | pieces with ends, speakers | join |
| 16 | `tableLogic` | cards, stories, what crosses out what | place card, cross out |

The class `Puzzle` does not look inside `layout` and `solutions`. It only keeps them, and it makes them unchangeable. `layout` must be an object. A solution may be any JSON value, such as `[4, 1, 7]`.

One folder in `case_core/puzzles/` and one in `app/puzzles/` for each type. A new type never changes the engine. Each twist is a named rule inside its type. Codes are fixed for each case in 1.0 (decided by the director, 02, section 17.2), so a hint can be fixed text and is still checked against `solutions`. Codes that change for each player are a later idea (02, section 17.4).

### 5.8 Findings and the table

```dart
class Finding {
  final String id;
  final StampRule stamp;
  final List<Pair> pairs;        // all accepted pairs. The first is the normal one.
  final bool mainConflict;
  final bool optional;
}
class Pair { final String a, b; }     // order does not matter. May hold finding ids.
class PairNote { final Pair pair; final PairResult result; final String? line; }   // line: key in the text file
enum PairResult { knownAlready, seemsToFit, toLantern, ownLine }
```

A `Pair` is a list of two ids in JSON: `["M4", "C8"]`. The file keeps the order that the writer wrote. So `Pair('M4', 'C8') == Pair('C8', 'M4')` is false. Code that compares two pairs uses `pair.sameAs(other)`, where the order does not matter.

**The four replies of the table** to a pair that is not a finding:

| `PairResult` | What the table does |
|---|---|
| `knownAlready` | Says that this is known. `line` may give other words. |
| `seemsToFit` | Says that it seems to fit, but is no finding. `line` may give other words. |
| `toLantern` | Says "Take these two to the lantern". |
| `ownLine` | Says the line `pairs.<line>` and nothing else: "Two silent things. The apron was worn every day. Was the cap?" The pair is not folded away and nothing is opened. `line` is required; the link check refuses a note without it. |

The kinds of proof of a finding are the kinds of its two parts. All pairs of one finding must give the same kinds. If they do not, the writer makes two findings. This is a new check. Without it, the same finding could be a valid proof for one player and not for another.

### 5.9 The lantern

```dart
class Pane {
  final String id;
  final Cond opensWhen;
  final List<Answer> answers;    // 3-6, in the shown order
  final String right;
  final String? firstProof;      // already lies in the first proof place when the pane opens (tutorial)
  final ProofKind? onlyKind;     // board step only: both proofs may be of this one kind
  final List<CrossOut> crossOuts;
  final List<Pair> validPairs;   // written by the solver
  final List<NaturalPair> natural;    // CR15
}
class Answer { final String id; final String? personId; final bool needsWitness; }
class CrossOut { final String answer; final List<String> needs; }   // 1 or 2 card or finding ids
class NaturalPair { final Pair pair; final String forAnswer; }
```

Reading refuses a `CrossOut` whose `needs` has 0 or more than 2 ids. The link check refuses a `CrossOut` of the right answer.

**Two rules of 02, version 2.4, and their fields**
- **One more witness** (02, section 7.5). Some wrong answers can only be crossed out by one more witness, for example "only the ghost knows if it asked for help". The case file marks them: `"needsWitness": true` on the `Answer`. If such an answer is the only wrong answer that is still open, the lantern shows one fixed line that names the missing point. This refusal **never** counts as a try, also not the second time. So the Clear Mind seal is safe.
- **One kind of proof on the board** (02, section 7.4). Two proofs must cover two kinds of proof. There is one exception: a step of the big board may use proofs of one kind only, and the case file names the kind: `"onlyKind": "meter"` on the `Pane`. `isValid` then accepts two proofs of this kind. The link check refuses `onlyKind` in a file that is not the puzzle of a `BoardStep` (section 5.16).

`firstProof` is for the tutorial: pane 1 opens with M2 already in the first place.

**This is the heart of the deduction.** A `CrossOut` says: "with these proofs in the two places, this answer is impossible." Two needs are for proofs that work only together, such as V1 with W2 in pane 2.

```dart
Set<String> openAnswers(Pane p, String a, String b)
//  = all answers, minus each CrossOut whose needs are inside {a, b}

bool isValid(CaseFile c, Pane p, String a, String b)
//  = openAnswers == {p.right}  and  a and b together have 2 kinds of proof
//    (or both are of p.onlyKind, if the pane has one)
```

The phone, the solver and the robots call these two functions. The open plates in 02, section 7.5 are exactly `openAnswers`. So check 33 (every pair has a known list) is true by design.

Example, pane 1:

```json
{"id": "P1", "opensWhen": {"hasFinding": "F1"},
 "answers": [{"id": "ivo", "personId": "ivo"}, {"id": "nell", "personId": "nell"}, {"id": "tobin", "personId": "tobin"}],
 "right": "nell",
 "crossOuts": [
   {"answer": "tobin", "needs": ["M4"]}, {"answer": "tobin", "needs": ["F1"]},
   {"answer": "ivo",   "needs": ["C8"]}, {"answer": "ivo",   "needs": ["V2"]}],
 "validPairs": [["M4","C8"], ["M4","V2"], ["F1","C8"], ["F1","V2"]]}
```

(The real opening rule of a pane is "has at least one valid proof". The tool turns this into conditions.)

**Order of the checks after "Light it":**
1. The same try as before: not possible.
2. The two halves of one finding: fold them. Free.
3. Only one kind of proof: say which icon is missing. Free.
4. The proofs cross out the chosen answer: show the card. Counts as a try.
5. More than one answer is open: show the open plates. Free the first time in this pane, then it counts. If the only wrong answer left has `needsWitness`: show its fixed line. Always free.
6. Otherwise the pane is lit.

**The line of a pair** (02, section 7.7: "Ivo locked up on Friday. But Tobin landed at 11.40 at night."). A line that is true only for two proofs together is not the line of an open answer and not the note of one card. It has its own optional text key, `panes.<p>.pairs.<a>_<b>` (section 8.4). In step 5 it stands in place of the open-answer line. In step 2 it is the case's own words for the fold. The case file has no field for it: the key follows from the ids, and `pairLineKey` gives it.

*One gap in the design:* what if the player puts the two halves of a finding into the lantern before they made this finding on the table? Folding would give it away. **Decision:** if the finding is unknown, the lantern says "Take these two to the table first." It is free. The big CONFLICT is then never lost. The designer should confirm this.

### 5.10 Goals, hints, triggers

```dart
class Goal {
  final String id;
  final Cond activeWhen, doneWhen;
  final GoalFor about;           // room, hotspot, card, puzzle, finding, pane, belief, farewell
  final String? aboutId;         // an id of that kind. None for farewell.
  final String? placeRoom;       // shown on the map if known
  final bool optional;           // an open question, not a must
}
// The three hint texts are in the text file: goals.G3.hint1, hint2, hint3.
// A puzzle or a finding may have hints without a goal: puzzles.Z3.hint1, findings.F4.hint1.

class Trigger {
  final String id;
  final Cond when;               // fires once
  final List<Effect> effects;
}
sealed class Effect {}           // a fixed list, no scripts
// GiveCard, GiveItem, SetSwitch, ShowDialogue, Say, ShowStoryPicture, OpenHandbook,
// GhostSign(room, sign), OpenScreen, GiveEquipment, LimitTaps(hotspot ids), FreeTaps
```

In JSON an effect is an object with exactly one key, like a condition:

| Class | JSON | The value is |
|---|---|---|
| `GiveCard` | `{"giveCard": "C4"}` | a card |
| `GiveItem` | `{"giveItem": "small_key"}` | an item |
| `SetSwitch` | `{"setSwitch": ["wall_light", false]}` | a circuit, and on or off |
| `ShowDialogue` | `{"showDialogue": "first_step"}` | a key in the text file |
| `Say` | `{"say": "silence_answers"}` | the id of a free line: `lines.silence_answers` in the text file |
| `ShowStoryPicture` | `{"showStoryPicture": "story_lamp"}` | a picture |
| `OpenHandbook` | `{"openHandbook": "strips"}` | a page of the handbook |
| `GhostSign` | `{"ghostSign": ["hall", "cold_breath"]}` | a room, and a sign from the library of signs |
| `OpenScreen` | `{"openScreen": "journal"}` | a screen |
| `GiveEquipment` | `{"giveEquipment": "uv"}` | a name of `Equipment` |
| `LimitTaps` | `{"limitTaps": ["clock", "coat"]}` | hotspot ids |
| `FreeTaps` | `{"freeTaps": true}` | always `true` |

No key, two keys or an unknown key is an error.

**Hints without a goal line** (story case 1: puzzle P3 on an optional path, findings F4, F7 and FK). This is a naming rule, not a field. The text file may have `puzzles.<z>.hint1`–`hint3` and `findings.<f>.hint1`–`hint3`. The Hint button uses them in this order: (1) inside a puzzle, the hints of that puzzle, if it has them; (2) at the table, the hints of the first finding in the order of the file that the player does not have yet and whose `hint1` exists; (3) else the hints of the active goal. A goal about a puzzle or finding that has its own `goals.<g>.hint*` keeps them; the keys of the goal win. Prices and patience are those of the file (section 5.17). **Left to S10:** if one of the three keys exists, all three exist.

`GoalFor.hotspot` and `GoalFor.card` are for goals of the written cases such as "Switch on the light" (a thing to tap) and "Measure the lamp" (a card to get). A goal about a puzzle, finding, pane or belief must have an `aboutId`.

**A goal about the whole Farewell** (tutorial G16) has `about: farewell` and no `aboutId`: a case has one Farewell. An `aboutId` there is a problem of the link check, and so is such a goal in a case without a Farewell. It is normally done at `{"farewellDone": true}`. In the Farewell the Hint button uses the hints of the belief that is open, so all beliefs are reached. The goal may have its own `goals.<g>.hint1`–`hint3` for the time before the first belief; they are optional.

**An optional goal** (tutorial G7b: "an open question, not a must") has `optional: true`. **The goal line shows the first active goal, in the order of the file, that is not optional.** A goal is active while `activeWhen` holds and `doneWhen` does not. An optional goal never stands in the goal line. It shows only in the journal, with its line and its hints. So two goals may be active together, and the file says which one leads.

**A free line** (`Say`) is one line of the case that belongs to no card, hotspot or pane: Nora's "Silence is also an answer." after the goodbye. It has no speaker in the data; the text says who speaks. `showDialogue` is for lines of talk on the dialogue screen, `say` is for one line where the player stands. The text file has it as `lines.<id>`. A `lines.*` key that no `say` names is refused, and so is a `say` without its key (`findTextProblems`, section 8.4).

Triggers make small events: a lamp that goes out, a door that opens, the guided steps of the tutorial. Every effect works for every case. `LimitTaps` is allowed only in the tutorial. A check looks for this.

### 5.11 Farewell and ending

```dart
class Farewell {
  final String room;
  final String? livingPerson;        // a Person.id. Only when the case has no ghost (02, section 9.3).
  final String? ghost;               // the ghost that speaks. Needed only with two or more ghosts.
  final List<String> items;          // items that the scene uses. They stay in the bag for it.
  final List<SetupStep> setup;       // choose place, light, object. Not in house files.
  final List<Belief> beliefs;        // 0-3
  final List<KindChoice> choices;    // 0 or 2. Story and cold files only.
  final String gesture;              // id from the gesture library
}
class SetupStep { final String id; final SetupKind kind; final List<String> options; final String right; }
enum SetupKind { place, light, object, window, door }
class Belief { final String id; final String? ghost; final List<String> rightCards; final ShowWith showWith; }
enum ShowWith { hand, emf, uv, radio, glass }
class KindChoice { final String id; }      // both are right. The words are in the text file.
class Ending { final String? keepsake; final bool hasKindTruth; final Cond kindTruthWhen;
               final String? sevenBeatSource; final String? housePage; final String? registerLine; }
```

A Farewell is with a ghost or with one living person. With a living person, the screen shows the person, without mint light or fading. The rules for steps, cards and wrong cards are the same.

The link check (section 5.16) refuses a case with a Farewell that has no ghost and no `livingPerson`, and a case that has a ghost and a `livingPerson`.

- A `SetupStep` is one thing that the player sets: `{"id": "lamp", "kind": "light", "options": ["lamp_on", "lamp_off"], "right": "lamp_off"}`. It has at least 2 options. `right` is one of them.
- **Two ghosts.** `Farewell.ghost` names the ghost that speaks. A `Belief` may name another one with its own `ghost`. With one ghost both may be missing. With two or more ghosts every belief must have a ghost, its own or that of the Farewell. With a `livingPerson` none may be given.
- `rightCards` may hold cards and findings. The first is the main one.
- **Items of the Farewell.** `items` lists every item that the scene uses: in a set-up step (a lid, a salt box), in an answer (a spoon) or in the gesture (a candle). The engine keeps such an item in the bag until the Farewell, also after its last hotspot, and takes it out after the gesture. The model does not say *where* in the scene the item is used. The set-up options, the gesture widget and the text do that. **Left to S10:** every item of the list can be got before the Farewell opens.
- `sevenBeatSource` is the id of an `EmfSource`. `keepsake`, `housePage` and `registerLine` point out of the case.

Each gesture (turn down, close, ring, open, lift...) is one small widget in `app/screens/farewell/gestures/`. About 20 shared ones, plus one for each story case. A gesture gets only pictures and texts from data.

### 5.12 Fixes after release must not break a save

1. An id is never changed and never used again.
2. A content fix raises `rev`.
3. A card, item or finding that is removed goes into `retired`: `{"id": "C7", "becomes": "C8"}` or without `becomes`. A player who has C7 then has C8, or nothing.
4. A lit pane stays lit. A finished file stays finished. Points are never taken back.
5. For each released case we keep some half-played saves of the old version, made by a robot. **The test `old_saves_finish_test` loads them with the new version and plays to the end.** If one gets stuck, the fix is refused.
6. An unknown id in a save is ignored and written to the log. It never crashes.

### 5.13 The world and the small content

```dart
class Chapter { final int number; final String storyCase; final List<String> houseFiles, coldFiles, oddFiles,
                parcels, cabinet; final List<String> addresses;
                final List<AgedAddress> otherAges;   // old addresses that come back in another age
                final List<Equipment> gives; }
class AgedAddress { final String address; final int age; }
class Address { final String id; final String street; final int number; final int built; final int electricSince;
                final List<String> rooms; final Map<int, List<String>> otherAges;
                final int plannedFiles;              // house files when the house is complete (10, BR4)
                final List<String> houseFiles; final String? coldFile; }
class Letter  { final String id; final EmfSource? strip; final UvTrace? trace; final RadioMessage? wave;
                final List<String> answers; final String right; }
class SecondHand { final String id; final int chapter; final int price; final CaseFile mystery; }   // kind parcel, 1 pane
class BoardStep  { final String id; final String storyCase; final CaseFile puzzle; }   // kind parcel, 1 pane
class CabinetPuzzle { final String id; final int chapter; final Puzzle puzzle; }
class Decoration { final String id; final int chapter; final DecorationKind kind; final String place;
                   final List<String> colourSets; final int price; final bool isGift; }
enum DecorationKind { small, lamp, rug, wallpaper }   // the classes of 07, section 3.2
class World { final int format; final List<Chapter> chapters; final List<Address> addresses;
              final List<String> sharedRooms; }   // world.json
```

The code is in `case_core/lib/src/model/world/`: `world.dart` (chapters, addresses, `World`) and `small_content.dart` (the other five). All follow the rules of section 5.1. `World.parse(text, file: 'world.json')` reads the file of section 8.1. Its `format` is 1.

A **parcel** is a `CaseFile` with kind `parcel`: exactly one room (the workbench, which is also `startRoom`), no address, no Farewell, 3–5 objects, one pane. A second-hand object and a board step use the same form. So one engine plays everything except letters and single puzzles.

The order in `houseFiles` is the order on the desk: 6 lie there; after 4 are finished, 4 new ones come (02, 3.3). The desk itself (which files lie there now) is state of the profile (F-17), not data.

**Notes on these classes**
- `Chapter.gives` is a set, like `mainTools`: each tool once, written in the order of the enum. `Chapter.addresses` are the addresses that are *new* in this chapter.
- `Address.street` is the id of the street. Its name is text. There is no class for a street.
- `Address.otherAges` has the age as its key: `{"1900": ["r_kl2_parlour_b"]}`. The key must be one of the four ages in which rooms are drawn: 1900, 1930, 1960, 2005 (`roomAges`). Another key is an error of reading.
- **An old address in a later chapter** (10, section 4.3). `Chapter.otherAges` lists pairs of address and age: `{"address": "kl2", "age": 1900}`. The address must be new in an earlier chapter, and must have rooms of that age in its own `otherAges`. Each pair is listed once.
- **`Address.plannedFiles`** is the number of house files of the complete house. `houseFiles` holds only those that are built. The house history says "complete" only when so many files are finished, and it never shows the number before (10, rules BR2 and BR4). More built files than planned files is an error.
- **`World.sharedRooms`** lists the room pictures that belong to no address: `r_town_records_a` (section 2.2). Each is listed once and has that form.
- **Prices.** `Decoration.price`, `Decoration.isGift` and `SecondHand.price` are new here. 07, section 10 lists them as fields of the catalogue. So the amount is in `catalogue.json`, not in Dart. A price below 0 is an error of reading. `Decoration.kind` is one of the four classes of 07, section 3.2; another word is an error of reading.
- **A board step has its own file with one room.** It may use the room picture of its story case again. The cards and findings that the player brings from the story case are entries with `startsKnown` (story case 1: the finding F3 about the silent bench is such a card in step `b01`). The step may also have things of its own to measure. Its pane has `onlyKind` (section 5.9). So the story case file needs no NOT and no card that "does not count".
- A `CabinetPuzzle` stands alone. Its puzzle has no `clueCards`, no `clueHotspots` and no `gives`, and its `opensWhen` is `{}`: the chapter opens it, nothing else. Its `level` chooses the points (section 5.17).
- A `Letter` has exactly one reading: a strip, a trace or a wave. **A letter is one sheet, and nothing else exists in it.** So in its reading `place` is always the word `letter` (`Letter.place`), and `card`, if it is given, is the id of the letter itself: the reading makes no card of a case, the id only names the strip or photo in the letter box. Every `activeWhen` is `{}`. A letter has no ghost, no circuit, no person and no rooms: a strip gets its beats from its own `beats`, a trace has layers without a `person`, a wave has no `rooms`.
- The tutorial `t00` is in no chapter: its `chapter` is 0 (section 5.4). `Chapter.storyCase` holds one id. Where the tutorial is listed (`index.json`, or a field of chapter 1) is open until the profile engine needs it (F-17).

**The checks.** They work like the link check (section 5.16): nothing is thrown, a list comes back, each entry has file and place.

| Function | Refused |
|---|---|
| `findWorldProblems(world, file:)` | `Chapter.otherAges`: an address that does not exist, that is not from an earlier chapter, an age that the address does not have, a pair twice. `sharedRooms`: a wrong form, a picture twice. `plannedFiles` below the number of house files. A chapter number twice, or below 1. An id in a chapter list that is not of its kind (`ContentIdKind`): a story case is `s01`, a house file `h001`, and so on. A file, parcel or puzzle that is listed twice. An address id twice, or not in the form `kl2`. An address that no chapter lists, or that two chapters list. A chapter that names an address that does not exist. A room picture that does not have the form `r_<address>_..._a`. A house file or cold file of an address that no chapter lists, or that two addresses have. A house file or cold file of a chapter that no address has. |
| `findLetterProblems` | An id that is not `l001`. No reading, or more than one. The same answer twice. `right` is not one of the answers. Inside the reading: a `place` that is not `letter`, a `card` that is not the id of the letter, an `activeWhen` that is not `{}`, a ghost, circuit, hum card, person or room. And the checks that a reading of a case gets too (`model/reading_checks.dart`): a feeling without beats, a feeling at height 0, `humHeight` without a circuit, a piece id twice, an `order` that misses a piece or holds one twice. |
| `findSecondHandProblems` | An id that is not `g01`. A mystery that is not of kind `parcel`. Every link problem of the mystery, with `mystery.` before the place. |
| `findBoardStepProblems` | An id that is not `b01`. A `storyCase` that is not `s01`. A puzzle that is not of kind `parcel`. Every link problem of the puzzle, with `puzzle.` before the place. Here, and only here, `onlyKind` is allowed. |
| `findCabinetProblems` | An id that is not `z001`. `clueCards`, `clueHotspots` or `gives` in the puzzle. An `opensWhen` that is not `{}`. |
| `findDecorationProblems(list, file:)` | An id that two things of the catalogue have. (An unknown class and a negative price are refused when the file is read.) |

Not checked: that the files, puzzles and room pictures which the world names exist. They are in other files (S10). A test id such as `small_case` is refused in the world, because the world lists released content only.

**Not built in `case_core`: the studio-only data of section 5.15.** It belongs to the studio tool (F-20). And 5.15 names types that no document defines yet (`CardJob`, `Fact`, `WrongAnswerNote`, `ReaderLine`, `SignOff`, `SeedPerson`, `Tie`). `RoomPicture` (section 5.5) exists since F-05.

### 5.14 Odd-rule switches

An odd file turns on one or more switches. The design says "about 12", but does not list them. This is my first list. **The designer must confirm it before Phase 4.**

`noGhost`, `twoGhosts`, `fewerPanes`, `radioSilent`, `oneToolOnly`, `startsWithAnswer` (one pane is lit, find the proof), `roomsInTwoAges`, `ghostMoves`, `clientIsWrong`, `noNames` (people are known only by things), `cardsFromOtherFile`, `goodbyeFirst`.

Each switch is an `enum OddRule` value that the engine reads in one place. The enum exists in `case_core` with these 12 names. The engine does not read it yet. No switch may name a case.

### 5.15 Studio-only data

```dart
class StudioNotes {
  final String seed; final int variant; final String generatorVersion;
  final String shape, keyTrick; final Gap gap; final Knot knot; final String tone; final String keyObject;
  final int difficulty; final Map<String, num> difficultyParts;
  final Truth truth;                            // events, what the ghost saw, what it believes
  final Map<String, CardNotes> cards;
  final List<WrongAnswerNote> wrongAnswers;     // card for, card against
  final List<ReaderLine> readerList;            // CR13
  final String writer, reader; final List<SignOff> signOffs;
}
class CardNotes { final bool namesGhost, tellsEvent;             // CR1
                  final CardJob job; final String jobTarget;     // CR14
                  final String? says, careless, compare;         // cover test
                  final List<Fact> facts; }
class Truth { final List<TrueEvent> events; final List<String> ghostSaw; final String falseBelief; }
class TrueEvent { final String id, who, did, thing, where; final When when; }

class Seed {                                    // hand-written, one for each file
  final String id, address; final int chapter, year;
  final List<SeedPerson> people; final String ghost;
  final List<TrueEvent> events; final List<String> ghostSaw;
  final Gap gap; final Knot knot; final String shape, keyTrick;
  final Tie tie; final String need; final String humanDetail;
  final Map<String, String> texts;              // call, special cards, belief, last words, letter
}
```

### 5.16 The link check

`findLinkProblems(caseFile, file: 'h017.json')` in `case_core` checks the ids inside one case. For the puzzle of a board step the caller adds `boardStep: true`; `findBoardStepProblems` does this (section 5.13). It throws nothing. It gives back a list, so one run shows every problem. Each entry is a `JsonDataException` with file and place, in the same form as an error of reading:

```
h017.json: rooms[1].left names "attic", but there is no such room
h017.json: cards[7].id is "C4", but this id is already used at cards[2].id
h017.json: rooms[0].hotspots[2].target is missing: a hotspot of kind door must name a room
```

**An id that is used twice.** These groups each have their own ids: people, ghosts, items, circuits, EMF sources, UV traces, voices, glass views, puzzles, panes, goals, triggers, handbook pages, retired ids. Inside its parent: the facts of a person, the pieces of a voice, the answers of a pane, the set-up steps, beliefs and choices of the Farewell. Three groups are shared:
- Rooms and close-ups share their ids, because a reading names "a place".
- Hotspots share their ids over all rooms and close-ups, because an item names a hotspot without its room.
- Cards and findings share their ids, because a pair may hold both.

A retired id must not be the id of a card, item or finding that still exists.

**An id that points to nothing.** Every field that names a person, ghost, room, close-up, hotspot, item, card, finding, circuit, puzzle, pane, trigger, belief, answer or EMF source is checked, and the kind must be right. This includes `Item.opensPuzzle`, `RadioMessage.weakRooms`, `Farewell.items`, `PersonFact.shownBy` (a card or a finding) and the `statesOn` of a close-up. A door must name a room. A `container` must name a close-up. A `machine` must name a puzzle. A `switchKind` must name a circuit. A `lock` names a puzzle, or it has a `needsItem` or a `needs` (section 5.5). All conditions are checked too: `hasItem`, `hasCard`, `hasFinding`, `paneLit`, `puzzleDone`, `switchIs`, `roomVisited`, `triggerFired`, `cardStamped` and `hotspotTapped`. The conditions of `handbookPages` are checked like all others. `farewellStep` and `farewellDone` need a case with a Farewell. `findingsAtLeast` must not ask for more findings than the case has.

A test changes every id of `small_case.json` to `nothing`, one at a time. Each change must give a problem or an error of reading. The only exceptions are the places listed under "left to S10" below, and they are written down in the test.

**Fields that belong together.** These are not ids that point to nothing, but they are cheap to check here:

| Part | Refused |
|---|---|
| Pair | A pair of one card with itself (in findings, pair notes, valid pairs, natural pairs) |
| Finding | No pairs. A pair that holds the finding itself. |
| Card | `replaces` or `nameChange` names the card itself |
| Item | `combinesWith` without `makes`, and the reverse. An item combined with itself. Two partners that name each other but make different things. `opensPuzzle` without a hotspot in `usedAt`. |
| Hotspot | A `target` on a hotspot of kind `story` or `item`. A lock that nothing opens. A `needsItem` whose item does not name the hotspot in `usedAt`. An area that overlaps the area of another hotspot of the same room or close-up, but for a lock or machine and the thing behind its puzzle (section 5.5). |
| Close-up | A state patch id twice. A `statesOn` that names no patch of this close-up. |
| EMF source | `humCard` or `humHeight` without `humCircuit`. A `feeling` without `ghost` and without `beats`. A `feeling` at height 0. No `feeling` for a source with a ghost, a card and a height above 0. A strip card that a second source gives with another truth, or that the other field of the same source gives. |
| Voice | No `ghost` or no `card` for a voice. A `ghost` for a station. `askLimit` for a station. An `order` that misses a piece, or holds a piece twice. A room that is in `rooms` and in `weakRooms`, or twice in `weakRooms`. `weakRooms` without `rooms`. `weakRooms` for a station. |
| Radio answer | Two answers with the same ghost, the same `about` and the same question |
| Pair note | The result `ownLine` without a `line` |
| Cards and findings | Two pairs whose ids, joined by `_`, give the same name: `a_b` with `c`, and `a` with `b_c`. The text key of a pair line would not say which pair it means (section 8.4). Ids without `_` can never do this. |
| Ghost | `beats` 0 in a case with `showBeats`. `falseBeliefCard` is given, but is not a card that a voice or an answer of this ghost gives. The radio is a main tool, and no ghost has a `falseBeliefCard`. |
| Pane | A cross-out of the right answer. `onlyKind` in a case that is not the puzzle of a board step. |
| Parcel (kind `parcel`) | Not exactly one room. Not exactly one pane. An `address`. A `farewell`. |
| Goal | A goal about a puzzle, finding, pane or belief without `aboutId`. (A goal about a room, hotspot or card may be without.) A goal about the Farewell with an `aboutId`, or in a case without a Farewell. |
| Condition | `farewellStep` or `farewellDone` in a case without a Farewell. `findingsAtLeast` above the number of findings of the case. |
| Farewell | Neither a ghost nor a `livingPerson`, or both. A ghost named next to a `livingPerson`. Two or more ghosts, and a belief without a ghost. The same option twice in a set-up step. `right` is not one of the options. The same item twice in `items`. |
| Ending | `sevenBeatSource` names an EMF source whose `beats` is not 7 |

**Left to S10** (the studio tool, section 7.5). The link check does not look at these:
- What points out of the case: room pictures with their patches and slots, picture files, text keys (but `expectedTextKeys` lists them and `findTextProblems` checks a text file against them, section 8.4), the address, gestures, keepsakes, office screens, and the files, chapters and addresses that a condition names.
- Names from a library: `GhostInfo.look`, the sign of a ghost sign, sounds behind a voice, the page that `openHandbook` names (a page of this case or of an earlier one), the `twist` of a puzzle.
- Ids inside a puzzle `layout` or `solutions`. Only the class of the puzzle type can read them.
- Sizes and counts: 150 x 150, at most 8 hotspots, 3–6 answers, 0 or 2 choices, 0–3 beliefs, EMF height 0–5, beats 0 or 2–7.
- Other rules that need the kind of the case: `LimitTaps` only in the tutorial, no set-up in a house file, 3–5 objects in a parcel.
- Things that nobody uses: an item with no use, a card that nothing gives, a close-up that no hotspot opens, a puzzle that no hotspot opens, a circuit without a switch.
- Loops: card A replaces B and B replaces A. A finding that can only be made from itself over two steps.
- A `replaces` or `nameChange` whose kind of proof does not fit. A `firstProof` that is not in a valid pair.
- An item whose partner does not name it back.

### 5.17 The economy numbers

`EconomyConfig.parse(text, file: 'economy.json')` in `case_core/lib/src/economy/economy_config.dart` reads the JSON of 07, section 10. `test/fixtures/economy.json` is that JSON, sign for sign. A test compares the two, so a change in 07 without a change of the fixture fails.

```dart
class EconomyConfig {
  final int version;                             // economy_version
  final Map<CaseKind, FileEarning> earnFile;     // tutorial, story, house, cold, odd
  final PartPoints earnPart;                     // card, finding, pane, puzzle, seal
  final SmallPoints earnSmall;                   // parcel, cabinet x 3, second-hand, board step, letter
  final HintPrice hintFile, hintSmall;           // l2, l3, skip
  final Map<ContentKind, PriceGroup> priceGroups;   // hint_price.kinds
  final Patience patienceLong, patienceShort;    // minutes and tries for level 2 and 3
  final int activeTimeoutSeconds, movesPerTry;   // patience.active_timeout_s, moves_per_try
  final Map<ContentKind, TimeGroup> timeGroups;  // patience.kinds
  final int maxWaitingLetters;                   // letters.max_waiting
  final AdRules ads;                             // A1, A2, A3, I1 (with per_file)
  final AfterAll afterAll;                       // colour set, hide point ads above
}
class FileEarning { final int total; final List<Seal> seals; }
enum Seal { sharpEye, clearMind, kindHeart }     // in the file: sharp_eye, clear_mind, kind_heart
enum ContentKind { tutorial, story, house, cold, odd, parcel, cabinet, secondHand, boardStep }
                                                 // in the file: second_hand, board_step
enum PriceGroup { file, small, free }
enum TimeGroup { long, short, free }
```

- **No amount is written in Dart.** A test reads the source of `lib/src/economy/` and finds no number but the zero that no amount may be below.
- **This file has its own two rules.** Its keys are those of 07, with `_` between the words, not `lowerCamelCase` (section 2.2). And **every key must be in the file**, also an empty list: nothing may be missing, and `toJson()` writes everything. So a number can never be lost without an error. An unknown key is an error, as everywhere.
- An amount is a whole number and not below 0.
- A parcel has no entry in `earn_file`. Its points are `earn_small.parcel`. `SmallPoints.cabinet(level)` gives the points of a cabinet puzzle by its `PuzzleLevel`.
- **Which kind uses which price and which clock is in the file**, not in Dart: `hint_price.kinds` and `patience.kinds`. Every `ContentKind` must be in exactly one group of each table. A kind that is missing, twice or unknown is an error of reading. `hintPriceOf(kind)` and `patienceOf(kind)` give the prices and the clock of a kind, or null for the group `free`. `ContentKind.ofCase(caseKind)` gives the kind of a case file.
- **No skip for a second-hand object and a board step** (07, section 4, and the note under its JSON). `hasSkip(kind)` is false for them, and `skipPriceOf(kind)` is null. The two kinds are a constant in Dart (`EconomyConfig.noSkipKinds`), because the JSON of 07 has no key for them. It is a list of kinds, not an amount. If 07 gets a key, the constant goes.
- **Checks of sense at reading.** In `patience`, `l2_min` must not be above `l3_min`: the second hint is free first. `ads.I1.kinds` must not name `tutorial` or `parcel`: a full-screen ad never comes after them (07, check T10).
- **Still not in the JSON of 07:** the prices of the catalogue. They are in `catalogue.json` (07, section 10).
- The closing bonus of a case is in its case file (`closingBonus`), written by the studio tool (07, section 10).

---

## 6. The rule engine

### 6.1 A pure state machine

```
 CaseState + CaseAction  --->  CaseEngine.step  --->  new CaseState + events
```

```dart
abstract final class CaseEngine {
  static CaseState start(CaseFile c, PlayerFacts facts);
  static StepResult step(CaseFile c, CaseState s, CaseAction a, Rules rules);
}
class StepResult { final CaseState state; final List<GameEvent> events; }
```

- `Rules` holds the economy numbers and switches. `PlayerFacts` holds equipment and finished files.
- The engine has no clock, no random numbers, no files, no waiting. The same input always gives the same output.
- An action that is not possible gives the same state and one `Refused` event with a reason and a text id. It never throws.

```dart
sealed class CaseAction {}
// moving:    GoTo(room)  OpenCloseUp(id)  Back()
// things:    Tap(hotspot)  UseItem(item, hotspot)  Combine(a, b)  Examine(item)
// tools:     PrintStrip(place, x, y)  TakePhoto(place, frame)  TunePiece(message, piece)
//            JoinPieces(message, order)  Ask(card, question)  LookGlass(place, frame)
// thinking:  StampStrip(card, feeling, beats)  PutTogether(a, b, stamp)  CompareHands(a, b, same)
//            LightPane(pane, answer, a, b)  CrossPerson(person)  PinCard(card)
// puzzles:   PuzzleMove(id, move)  PuzzleReset(id)  SkipPuzzle(id, how)
// help:      OpenHint(goal, level, how)          how: free, points, ad, patience
// ending:    SetScene(step, choice)  AnswerBelief(id, card)  Choose(id)  DoGesture()
// time:      ActiveTime(seconds)                 only while the player is active (07, 4)
// other:     Restart()

sealed class GameEvent {}
// CardAdded  ItemAdded  ItemUsed  FindingMade  PairReply  PaneReply(open answers, reason)
// PaneWasLit  GhostStage  RoomOpened  GoalChanged  PointsEarned(id, amount)  DialogueWanted
// PuzzleSolved  HintOpened  CaseFinished(seals)  Refused ...
```

The state tells *what is true*. Events tell the screen *what to show now* (a card flies, the lamp flickers). If an event is lost, nothing is wrong in the game.

**Tools and fingers.** Moving the wand does not send actions. The `ToolController` uses the pure functions of section 3.4. Only the result ("hold finished at this place") becomes an action. The engine then checks it again.

### 6.2 What the state holds

```dart
class CaseState {
  final String caseId; final int rev;
  final int restarts, progress;            // progress goes up only for something new
  final String room; final String? closeUp; final ToolId? tool; final String? openScreen;
  final Set<String> rooms, seen, cards, items, usedItems, findings, panes, puzzlesSolved,
                    puzzlesSkipped, triggers, closed;
  final Map<String, bool> switches;
  final Map<String, StripStamp> stamps;
  final Map<String, Json> puzzleStates;
  final Map<String, List<PaneTry>> paneTries;
  final Map<String, Patience> patience;    // seconds and tries for each goal
  final Map<String, List<HintOpened>> hints;    // level, how, price paid
  final Set<String> paid;                  // parts that have paid points
  final int questionsLeft; final FarewellState? farewell;
  final List<String> pinned, crossedPeople;
}
```

What can be calculated is not stored: map marks, open goals, open panes, ghost stage, bag. Functions like `mapMark(case, state, room)` give them.

### 6.3 Who uses the engine

| User | How |
|---|---|
| The app | `CaseController.act(action)` |
| Careful robot | Does only what it can know. Proves S5. |
| Random robot | Random allowed actions with a fixed seed. Proves S6. |
| Lazy robots | Simple bad rules. Prove S9. |
| Screenshot tool | Plays a list of actions to reach the wanted screen |
| Self-run on the phone | Plays the tutorial by itself and measures frames |

### 6.4 The player's profile is a second small engine

`ProfileEngine.step(profile, action, rules)` works in the same way. It knows chapters, the desk, letters, goods, points, ad limits and achievements. Today's date comes in with the action. So date tests are simple.

### 6.5 Saving after every action without a stutter

1. `act()` calls the engine. This takes far less than one frame. The screen updates at once.
2. The new state goes to the `SaveQueue`.
3. The queue writes **one small file** for this case (under 10 KB, SV), not the whole save. Making the text takes about 1–2 ms (SV). Writing is done by Dart in the background and does not stop the screen.
4. Only one write runs at a time. If three actions come during one write, only the newest state is written next.
5. When the app goes to the background, the queue is emptied at once.
6. Movement of tools is not saved. `ActiveTime` is saved every 10 seconds, or together with the next action.

If the phone dies during a write, the player loses at most the last action. A test does this on purpose (section 9.4).

---

## 7. The studio tool

### 7.1 Commands

All commands run from `studio/` with `dart run bin/studio.dart <command>`.

| Command | What it does |
|---|---|
| `check <file or folder>` | Reads hand-written cases and runs all checks |
| `make --chapter 1 --variants 3` | Builds cases from seeds |
| `accept <id> --variant 2` | Freezes a case into `content/accepted/` |
| `robots --chapter 1` | Runs all simulated players |
| `gate --chapter 1` | Similarity gate |
| `reader <id>` | Writes a sheet with only the card texts, for a reader |
| `cabinet --type circuit --count 7` | Builds puzzle boards |
| `economy` | Economy checks T1–T9 and T12 of 07 |
| `pack` | Writes `app/assets/content/` and the manifest |
| `explain <id>` | Shows a case in plain English: truth, cards, valid pairs, reasons |

Exit code 0 means everything passed. Every other code stops the build.

### 7.2 Inputs

`content/town/` (streets, dates of electricity, rooms, slots), `content/histories/` (48 pages), `content/names/`, `content/seeds/`, `content/cases/` (hand-written story cases in full), text templates, `gate_rules.yaml`, `difficulty.yaml`, `economy.yaml`.

### 7.3 Generator stages

```
 seed + history + town + settings + variant number
   1  read and check the seed (dates, names, electricity)
   2  play the true events in time order -> who touched, moved, cleaned what
   3  what the ghost saw -> true memories, one false belief (the gap)
   4  make every possible clue from 2 and 3, with its facts
   5  choose questions and answers from the case shape
   6  choose a set of clues that passes the solver, plus 1-4 false leads
   7  choose rooms, furniture groups, light, objects, slots, close-ups
   8  make 1-2 puzzles and hide a clue behind each
   9  decide what opens when: groups, panes, goals
  10  fill the texts: seed texts first, then templates
  11  write hints from the solver's reasons
  12  difficulty and closing bonus
  13  all checks -> report
```

- **Facts.** Each clue carries simple facts, for example `aliveAt(ivo, Friday 8:00)`, `silentDailyThing(coat, tobin)`, `lastTouch(lamp, ivo)`, `burnedAfter(ivo's print)`. About 25 rules turn facts into `CrossOut`s. So the reason for each crossing-out is known, and the reason text comes from the same rule.
- Stage 6 is a search. It tries sets of clues, scores them, and keeps the best. It has a fixed limit of steps, not of time. So a slow PC gives the same result.
- If no good set exists, the report says which check failed most often. The writer then changes the seed.

### 7.4 Repeatability

Same seed, same settings, same variant and same generator version give the same file, byte for byte.
- We write our own small random number generator. Dart's `Random` may change between versions.
- No clock, no unsorted lists of files, no parallel work inside one case.
- Test: build the same case twice and compare. The generator version is written into the case.
- **An accepted case is frozen.** A better generator later never changes it. A new version needs `accept --reissue` and a higher `rev`.

### 7.5 The solver and all checks

**Solver.** For each case it lists every story: each answer of pane 1 with each answer of pane 2 and pane 3 (27–36 for a house file). It tests every pair of cards and findings in every pane with `openAnswers`. With 25 proofs there are 300 pairs. This is fast enough to test everything, so nothing is estimated.

| Check | How | Who |
|---|---|---|
| S1 one story left | All cards together leave one story | Tool |
| S2 a card against each wrong answer | Look at `crossOuts` | Tool |
| S3 at least 3 valid pairs (parcel 2), two kinds, reachable, unmissable | Count pairs; careful robot | Tool |
| S4 no single card or kind is enough | Remove everything else, count | Tool |
| S5 no guessing | Careful robot finishes with 0 counted tries | Tool |
| S6 no dead end | 200 random runs for each case (SV), all finish | Tool |
| S7 every pair has a known result | Each pair is a finding, a note, or "no link". Pairs that share a person, thing or time but have no result are listed. | Tool lists, **reader decides** |
| S8 puzzles | Full search of all states, or a proof by the class of this type. All solutions found. Clue is reachable first. | Tool |
| S9 lazy robots fail | Section 7.6 | Tool, over a chapter |
| S10 checks of 02, 16.4 | Areas, hotspot count, item use, hints, texts, pictures | Tool |

| Rule | Automatic part | Reader's part |
|---|---|---|
| CR1 | A card with both marks is refused. Warns if the text of a card has the ghost's name and a word of the death list. | Are the marks true? |
| CR2 | S4 for each finding alone. Two cards that answer a pane are not a finding. | - |
| CR3 | Each wrong answer has a card for it and one against it, both reachable in time. At least 2 answers are open when the pane opens. | Is it really tempting? |
| CR4 | No "he", "she" or ghost name. Length differs by at most 40%. No long phrase from a card. Need pane: two answers share the subject. Place of the right answer is mixed over a chapter. | Does a word give it away? |
| CR5 | Removes each main tool with its cards and findings. One pane must have 0 valid pairs. | - |
| CR6 | List of strong clues that nothing uses must be empty. Each false lead has an explanation text. | Is the explanation good? |
| CR7 | Main CONFLICT takes one stamp. At most 1 of 4 findings takes both. False pairs have a line. | Do the stamps feel right? |
| CR8 | Each zero clears a person, or is a listed false lead | - |
| CR9 | Cards for time have a day. Word list: "midnight", "before sunrise", "at night" need two days or an hour. | Can the time be misread? |
| CR10 | If a proof uses the ghost's word about the event, the pane waits for the main CONFLICT | - |
| CR11 | At most 8 new cards in a group. Measured in the careful robot's run too. | - |
| CR12 | At most 30 words. List of hard words. | Is it easy at 13? |
| CR13 | The list exists, every line is closed, writer and reader are not the same | **All of the thinking** |
| CR14 | Each card has a job, and the tool finds the card there. Beats are shown only if needed. | - |
| CR15 | Each natural pair has a result and a line. At most one pane refuses the most natural one. | Which pairs are natural? |

**The reader sheet.** `reader h017` writes the texts of the cards without answers. An AI reader who has not seen the case solves it and writes the CR13 list. The answers go back into the case file. If the reader's answer differs, the case is refused. A person reads all story, cold and odd files and at least 10% of the rest.

**What the tool cannot know:** if a sentence means more than the writer thinks, if a case is touching, and if it is boring. A green report means "fair by logic". It does not mean "good".

### 7.6 Lazy robots

Each one plays only the lantern, with one simple rule: strongest needle, brightest print, oldest person, person with the most text, first in the list, longest answer, person without any card, believe the ghost, believe the client. The last three come from the paper tests and the example. Limit: no robot is right in more than 40% of the panes of a chapter (SV). A person without any card is a real weak point: the third paper test found it in our own example.

### 7.7 Similarity gate

The gate compares `StudioNotes` of all accepted files in their order. The numbers are in `gate_rules.yaml`.

| Rule (SV, from 10, 3.8) | |
|---|---|
| Shape + key trick | At least 60 house files apart, at most 3 times |
| Shape + trick + gap | Never twice |
| Same shape / same knot | Not 2 in a row / not 3 in a row |
| Same address | 5 other house files in between |
| Same key object / same gesture | Not in the next 40 / 12 files |
| Same shown sentence | Never, except a list of standard lines |
| Light or funny tone | At least one third of a chapter |

The player chooses from 6 files on the desk. So the real order can differ from the list by a few places. The report shows the worst possible case too.

*A problem to know:* with only 20 house files in chapter 1, "60 apart" means that no pair of shape and trick may repeat in this chapter. Chapter 1 has two shapes. So it needs about 10 tricks for each. The writer must plan this before writing seeds (task K-01).

### 7.8 Reports and shipping

- Reports are Markdown and JSON in `studio/reports/ch01/`: one page for each case, one for the chapter. They hold every check with pass or fail, valid pairs, robot results, difficulty parts, and warnings.
- `make` writes drafts to `builds/drafts/`. They are not in git.
- `accept` needs: all checks passed, a reader who is not the writer, and a person's name for story, cold and odd files.
- `pack` takes only accepted cases, removes studio data, splits the texts, writes the manifest. The packed files are in git, so the app builds without running the tool. The test `packed_content_is_current_test` compares hashes.

---

## 8. Content in the app

### 8.1 Files

```
app/assets/content/
  manifest.json              versions, hashes, list of files
  index.json                 all items: id, kind, chapter, address, minutes, order
  world.json                 streets, addresses, chapters
  rooms/ch01.json            room pictures, slots, patches, moods
  cases/h017.json            one file for each case and parcel
  cabinet/ch01.json          puzzle boards of one chapter
  letters.json  catalogue.json  economy.json
  text/en/common.json        standard lines, handbook, register titles
  text/en/ch01/h017.json     all words of one case
app/assets/art/
  rooms/  patches/  closeups/  objects/  uv/  ghosts/  story/  office/  ui/
```

### 8.2 Loading

| When | What is loaded | Limit (SV) |
|---|---|---|
| Start | Manifest, index, world, economy, common text, profile | 0.5 seconds on a cheap phone |
| A chapter's screen | That chapter's titles and cabinet boards | 50 ms |
| A file opens | Its case, its text, first room picture and close-ups | 0.7 seconds, behind the client letter |
| In a room | The neighbour rooms, in the background | Room change under 0.5 seconds |

- "Loading by chapter" means loading into memory. **All files are on the phone after the install.**
- Pictures are decoded at the size of the screen, not larger. A full room is about 10.4 MB in memory at 2400 × 1080 and about 4.6 MB at 1600 × 720 (width × height × 4 bytes).
- At most 3 room pictures stay in memory. The picture cache is limited to 80 MB (SV).

### 8.3 Size budget

Google's help page says (read on 2026-12-26 through a summarising tool; read it again before release): the base module may have a compressed download size of 500 MB; above 200 MB, a player on mobile data sees a message that can be closed.

**Target: under 200 MB download. Hard stop in the build: 250 MB.**

| Part | Calculation (SV) | MB |
|---|---|---|
| Flutter engine, code, plugins | AuraLink's arm64 APK is 23 MB, plus ads and store | 30 |
| Room pictures | 141 × 0.4 MB (the test picture had 0.22–0.43) | 56 |
| Swap and state patches | 141 × 6 × 25 KB | 21 |
| Close-ups | 60 × 0.25 MB | 15 |
| Evidence objects | 240 × 3 states × 20 KB | 14 |
| UV traces, ghosts, story pictures, office, UI | | 24 |
| Sound | AuraLink has 1.9 MB. We need more. | 15 |
| Data and text | About 282,000 words = 1.7 MB of letters, plus structure, compressed | 5 |
| Fonts | | 2 |
| **Total** | | **about 182** |

This is close to the limit. If we pass 200 MB, we act in this order: WebP quality from 88 to 80; close-ups at 1600 pixels; fewer state patches. Task K-56 measures the real size of chapter 1 and calculates again.

**Packing decision:** everything goes into the base app. We do **not** use Flutter's deferred components. They are downloaded after the install, and then a player without internet could meet a missing chapter. This would break "no update needed".

### 8.4 Text and languages

- The case file has no words for the player. A text is found by its place: `cards.C4.title`, `cards.C4.body`, `panes.P1.question`, `panes.P1.answers.nell`, `goals.G2.hint1`.
- **The naming rule is code:** `expectedTextKeys(caseFile)` in `case_core/lib/src/model/text_keys.dart`. It gives two sets. `required`: the text file must have these. `optional`: it may have these. **`findTextProblems(caseFile, keys, file: 'h017.text.json')`** in the same file checks the keys of a text file against the two sets. Like the link check it throws nothing and gives back a list; the place of each entry is the key: `h017.text.json: lines.enough is missing: a say effect names the line "enough"`. It refuses a missing required key, and a key that is in neither set. The studio tool will call it (S10, F-20). The function lists every text of a case: the keys that follow from an id, and the texts that a case has once (title, call, results, last words, letters).
- A key is ids and fixed words with dots between. The table below is the whole rule. `<h>` is a hotspot id, `<c>` a card or finding id, and so on.

| Key | Needed | When the game shows it |
|---|---|---|
| `case.title` | yes | Case file, shelf, results |
| `case.letter` | yes. May, in the tutorial. Not in a parcel. | The letter of the client on the case file screen |
| `case.deskLine` | may | The one line on the desk or the parcel table |
| `case.call.1`–`case.call.6` | may | The screens of the first call, in this order |
| `ending.results` | yes, not in a parcel | The text of the results page |
| `ending.closing` | in a parcel | The closing line of a parcel. A parcel has no results page. |
| `ending.lastWords`, `ending.letter` | if the case has a Farewell | The last words. The letter of the client after the case. |
| `ending.keepsake`, `ending.housePage`, `ending.registerLine` | if `Ending` has that field | The line of the keepsake, of the house history, of the register of names |
| `ending.kindTruth.letter`, `ending.kindTruth.missing` | if `hasKindTruth` | The second letter. The line beside the empty heart on the results page while the kind truth is not found. |
| `ending.hook` | may, in a story case only | The hook to the next case (10, rule BR1: none while the next case is not built) |
| `people.<p>.name`, `people.<p>.facts.<fact>` | yes | People page |
| `people.<p>.role` | may | People page |
| `closeUps.<k>.name`, `puzzles.<z>.name` | may | Title of the view |
| `puzzles.<z>.hint1`–`hint3`, `findings.<f>.hint1`–`hint3` | may | Hints without a goal line (section 5.10) |
| `rooms.<r>.name` | yes | Map |
| `rooms.<r>.notYet` | if `opensWhen` is not `{}`. May, if a door to the room has `needs` or `needsItem`. | The way to a room that is still closed: the side arrow, the map, and a door without a text of its own |
| `hotspots.<h>.notYet` | if the hotspot has `needs` or `needsItem` | A tap while `needs` does not hold, or before the item was used |
| `hotspots.<h>.tap` | for `story` and `item`. Others may have it. | The first tap that is allowed |
| `hotspots.<h>.again` | may | Every later tap. If it is missing: `tap` again. |
| `hotspots.<h>.on`, `.off` | for `switchKind` | After the tap, by the new state of the circuit |
| `items.<i>.name`, `items.<i>.examine` | yes | Bag |
| `items.<i>.turned` | may | The other side of the item |
| `items.<i>.wrongAt.<h>` | may, for a hotspot that is not in `usedAt` | The item was used on this wrong hotspot |
| `items.<i>.wrong` | may | The item was used on any other wrong hotspot. If it is missing: a standard line. |
| `cards.<c>.title`, `.body` | yes | Card |
| `cards.<c>.titleBefore`, `.bodyBefore` | if the card has `nameChange` | Until the player has the card or finding that `nameChange` names |
| `findings.<f>.body` | yes | Finding |
| `emf.<source>.noCard` | if the source has no `card` | The needle moved, or the thing is silent, and no card is made |
| `emf.<source>.hum` | if it has a `humCircuit` and no `humCard` | A strip was printed while the hum was on |
| `rooms.<r>.silent` | may | The meter finds no source in this room. This is the line of law 6 for a house that the ghost cannot reach. |
| `emf.silent` | may | The same, for a room without its own line. If it is missing: a standard line. |
| `uv.<trace>.fresh`, `uv.<trace>.cut` | may | A photo of only the fresh layer. A frame that cuts the trace. |
| `voices.<v>.pieces.<n>` | yes | One piece of a voice |
| `voices.<v>.rest` | if the voice has `askLimit`. Not allowed without. | The voice has answered `askLimit` questions and needs a rest (section 5.6) |
| `answers.<ghost>.<about>.<question>` | for each `RadioAnswer` | The answer of the ghost. Other questions get standard lines. |
| `puzzles.<z>.how` | yes | "How it works" |
| `pairs.<line>` | for each `PairNote.line` | The reply of the table to this pair |
| `panes.<p>.question`, `panes.<p>.answers.<a>` | yes | Lantern |
| `panes.<p>.against.<a>` | for each wrong answer | The two proofs cross out the chosen answer `<a>` |
| `panes.<p>.open.<a>` | for each wrong answer | `<a>` is still open (06, rule 6: the chosen answer if it is open, else the first open wrong answer in the order of the file) |
| `panes.<p>.witness.<a>` | if the answer has `needsWitness` | `<a>` is the only wrong answer that is still open |
| `panes.<p>.notes.<c>` | may | The note under card `<c>` in this pane. Shown if the card crosses out nobody and two or more wrong answers are open. Also shown when the pane refuses the two proofs because they are of one kind. |
| `panes.<p>.note` | may | The same, for a card without its own note |
| `panes.<p>.pairs.<a>_<b>` | may | The line of the detective for the two proofs `<a>` and `<b>` together in this pane, when they do not light it. **If it exists, it is shown instead of the open-answer line `panes.<p>.open.<a>`** (step 5 of section 5.9). It is also shown when the two fold into a finding (step 2), before the standard "Add one more proof": "They did not forget." A pair of one kind (step 3) gets the standard line and the notes of its cards, never this key. `<a>` and `<b>` are two different card or finding ids, in the order of the file: cards in the order of `cards`, then findings in the order of `findings`. `pairLineKey(caseFile, pane, a, b)` gives the key for either order. |
| `panes.<p>.lit` | may | The pane was lit |
| `goals.<g>.line` | yes | Goal line |
| `goals.<g>.hint1`, `hint2`, `hint3` | yes. Not for a goal about a belief. May, for a goal about the Farewell. | Hints. A goal about a belief uses the hints of the belief. In the Farewell the belief that is open gives the hints. |
| `dialogue.<id>` | for each `showDialogue` | The effect of a trigger |
| `lines.<id>` | for each `say`. Not allowed without one. | A free line of the case: the effect of a trigger (section 5.10) |
| `handbook.<page>.title`, `.body` | for each entry of `handbookPages` | A page that the case adds to the handbook (section 5.4) |
| `farewell.setup.<step>.options.<option>` | yes | The name of the option |
| `farewell.setup.<step>.wrong` | yes | A wrong option was chosen |
| `farewell.beliefs.<b>.says`, `.answer`, `.hint1`–`.hint3` | yes | The belief, the reply to a right card, the hints |
| `farewell.beliefs.<b>.wrongFor.<c>` | may, for a card or finding that is not in `rightCards` | The player showed this wrong card |
| `farewell.beliefs.<b>.wrong` | yes | The player showed any other wrong card |
| `farewell.choices.<k>.label`, `.reply` | yes | The choice about kindness, and what the ghost says to it |
| `farewell.choices.<k>.letter`, `.diary` | yes | The one line of this choice in `ending.letter`. The note in the diary of the detective (02, section 9.4). |
| `farewell.choices.<k>.kindTruth` | may, if `hasKindTruth` | One more line of the ghost if the kind truth was found |
| `farewell.beliefs.<b>.after` | may | A line after the belief is answered |
| `farewell.scene` | may | The words that open the scene |

- **Text that changes with the state has no conditions of its own.** The engine picks the key by the fixed order of the table: `notYet` before `tap` before `again`; `wrongAt` before `wrong`; `pairs.<a>_<b>` before `open.<a>`; `notes.<c>` before `note`; `wrongFor.<c>` before `wrong`; `rooms.<r>.silent` before `emf.silent`. A line that must come when something has happened (a card was found, a room was visited) is a `Trigger` with `showDialogue`.
- **A door into a closed room: the door wins.** If the door has `needs` or `needsItem`, the tap shows `hotspots.<h>.notYet`, and only that key is required. `rooms.<r>.notYet` is then optional; it is used by the side arrow and the map, and a standard line stands in if it is missing. If the door has no condition of its own, the tap shows `rooms.<r>.notYet`, and that key is required.
- **A note for a proof that the pane refuses.** When the lantern refuses two proofs because they are of one kind (CR5; tutorial pane 1 with M2 and M4), it also shows `panes.<p>.notes.<c>` of the two cards, if they exist. So a card can say what it lacks at the moment the player needs it. The note is the same text as in the row above: a card has one note for each pane.
- **The link check of a pair line.** A key `panes.<p>.pairs.<a>_<b>` is refused by `findTextProblems` if the pane does not exist, if one of the two ids is not a card or finding of the case, if both are the same, or if they stand in the wrong order. An id may hold a `_` itself, so the link check of the case (section 5.16) refuses two pairs that would give the same name.
- **A free line needs its effect, and the effect needs its line.** `lines.<id>` is required for each `say` of a trigger. A `lines.*` key that no `say` names is in neither set and is refused. There are no free lines without a moment when they are said.
- A fixed word of the rule can never be taken for an id, because it never stands at a place where an id stands.
- Each case has one text file for each language: `text/en/...`, later for example `text/hi/...`. Only the chosen language is loaded. If a text is missing in the second language, the English text is shown and logged.
- A second language needs no change in the code and no change in the cases. It does need new checks for CR4, CR9 and CR12, because their word lists are English. It also needs fonts, and a new reader for CR13.
- Words of buttons and settings are in ARB files with Flutter's own `gen_l10n`. A missing key is then a compile error.
- Fonts: two, with the SIL Open Font License, chosen in `09_UI_STYLE.md`. They are in the app. We never download a font.

---

## 9. Save

### 9.1 Files

Settings and progress are on the phone in the app's own folder.

```
saves/<player>/              "guest" or one folder for each Play Games player
  core.json                  goods, spent points for goods, letters, dates, counters,
                             equipment, board, achievements, play time, active ad minutes
  done_01.json ... done_12.json    finished items of one chapter, short form
  open/h017.json             one file for each open case (CaseState)
settings.json                comfort, sound, language. Only on this phone.
store.json                   last known state of "remove ads"
```

**One rule keeps points safe: a change of points is saved in the same file as its reason.** A hint bought in case h017 is in `open/h017.json`, with its price. So a crash can never take the points and lose the hint. The balance is not stored. It is calculated: earned − spent + forgiven debt (07, 10). When an A1 ad opens a hint, the same is true.

When a case is finished: first write `done_xx`, then delete the open file. If both exist after a crash, `done` wins.

### 9.2 Finished items in a short form

```json
{"h017": "2|p:all|s:c|z:Z1k|h:P1.2f,P2.3m80|a", "z014": "1|p:all"}
```

Meaning: revision 2; all parts paid; seal Clear Mind; puzzle Z1 skipped; hint P1 level 2 was free, P2 level 3 cost 80; the A2 reward was taken. The code for reading and writing is one class with its own tests.

| Part | Calculation (SV) | KB |
|---|---|---|
| 933 finished items | 933 × 45 bytes | 42 |
| Extra hints of a player who opens many | 2,000 × 9 bytes | 18 |
| 12 objects, 12 steps, 60 decorations, letters, dates | | 6 |
| Open files, a normal player | 5 × 5 KB | 25 |
| **Normal total** | | **about 91** |
| Open files, a player who opens everything at once | 60 × 5 KB | 300 |
| **Worst total** | | **about 370** |

For the cloud, the files are joined and compressed. The limit of Play Games is 3 MB (R2). A test fails if a robot's full save is above 500 KB before compression.

### 9.3 Safe writing and new versions

1. Each file has an envelope: `{"v": 1, "n": 812, "crc": "9f3a...", "body": {...}}`. `v` is the save version, `n` counts the writes, `crc` finds damage.
2. Write to `name.tmp`, flush to the disk, rename the old file to `name.bak`, rename `name.tmp` to `name`.
3. Reading: take `name`. If it is missing or damaged, take `name.bak`. If both are damaged, move them to `damaged/`, start this one file new, and tell the player once in plain words.
4. One damaged file never damages another file. A broken open case is restarted. Finished cases are safe.
5. A new save version has one function `vN -> vN+1`. Old functions stay forever. For each version we keep example files in `test/fixtures/saves/`.
6. A save with a newer version than the app is never overwritten. The game asks the player to update.

### 9.4 Cloud merge

The merge is a pure function in `case_core/save/merge.dart`. **The rules are the table in 08, section 2.3.** That table is the master. This is how it maps to our files:

| Data | Where it is | Rule in short |
|---|---|---|
| Erase counter | `core.json` | The higher number wins completely |
| Finished items | `done_xx.json` | Keep all. For the same item: join paid parts, seals, hints, A2 mark. |
| Open cases | `open/<id>.json` | Finished beats open. Else the higher `(restarts, progress)` wins. **Never mixed.** But paid parts and opened hints are joined from both. |
| Points | calculated | Counted again after the merge. Below 0 becomes 0. The forgiven part is saved. |
| All other rows | `core.json` | As in 08 |

- A restart of a case must win over the older, longer try. So the "progress number" of 08 is the pair `(restarts, progress)` here.
- For the cloud, all files are joined into one JSON file and compressed. After a merge, they are split again.
- A merge is used only on the title screen or in the office. Never while a case is open. The player gets no question.
- **Conflicts:** the plugin `games_services` always keeps the newest copy and cannot merge. I checked this in its source on this PC, and 08 found the same. So 08 plans our own small Kotlin bridge that gives both copies to Dart. It sits behind `CloudStore`. The merge function does not know where the copies come from.
- **Android Auto Backup** is an extra net (08). The backup rules include only the folder `saves/`. They leave out `store.json`. If a restored copy and the cloud copy both exist, they are merged like any two saves.

**Tests:** merge(a, b) equals merge(b, a); merge(a, a) equals a; nothing finished is lost; no id pays twice; 10,000 random orders of play, buying, restart and merge never give a balance below 0 (07, T6 and T9); kill during a write at each step; damaged bytes; full disk; two phones offline.

---

## 10. Services

### 10.1 Interfaces

`08_SERVICES.md` is the master for services. The Dart interfaces are written there in full, in section 1.3. This is the map:

| Interface | From | Plugin version | Fake |
|---|---|---|---|
| `Ads`, `Consent` | 08 | `google_mobile_ads` | Ad ready, no ad, closed early, breaks after start |
| `Store` | 08 | `in_app_purchase` | Owned, not owned, pending, unknown, refund |
| `GameServices` | 08 | `games_services` | Signed in, refused, slow, offline |
| `CloudStore` | 08 | Our Kotlin bridge | Data, empty, conflict, failed |
| `Sound` | here | `audioplayers` | Writes down what was played |
| `Today` | here | The phone's clock | A fixed date that a test can move |

```dart
abstract interface class Sound {
  void play(Sfx s); void music(Track? t); void ambience(String? id); void pauseAll(); void resumeAll();
}
abstract interface class Today { DateStamp now(); }
```

- No call throws. No service may block the game. Each call has a time limit.
- `CloudController` in `app/state/` calls `CloudStore` and the merge. `CloudStore` itself only moves bytes.
- Fakes are in `services/fake/`, plugins in `services/plugin/`. `AppScope.boot()` chooses. This is the only place.
- Tests, screenshots and all builds before Phase 5 use fakes.

### 10.2 One place for ads

```
 screens  ->  AdDesk (app/state)  ->  AdRules (case_core, pure)  ->  yes or no
                    |
                    v
                  Ads (fake or real)
```

`AdRules` is a pure class. It knows the kinds of file, the 20 active minutes, the limits for each file and day, "remove ads", replays, the tutorial, and "everything is bought". Every number comes from `economy.json`.

- `AdDesk` is the only class that has an `Ads` object. A test checks this.
- It has exactly four doors: `hintAd` (A1), `resultsAd` (A2), `letterAd` (A3), `afterResults` (I1). No other ad place can be written without changing this class.
- With "remove ads", `AdDesk` gives the reward at once and never calls `Ads.preload`.
- The active minutes since the last full-screen ad are counted by the profile engine and saved.

### 10.3 Ids and secrets

| File | In git? | Holds |
|---|---|---|
| `app/config/service_ids.example.json` | Yes | Google's public test ids and empty places (08, 6.3) |
| `app/config/service_ids.local.json` | **No** | Real ids. Written by the owner. |
| `app/android/key.properties`, the keystore | **No** | Signing |

- Dart reads the ids with `--dart-define-from-file`. Gradle reads the same file for the Android manifest.
- Without the local file, the build uses the example file. So every agent can build.
- The build guard of 08, section 6.3: `ADS_MODE=test` fails if a real ad id is inside. `ADS_MODE=live` fails if a test id is inside or an id is empty.

### 10.4 Three kinds of build

| Kind | Switches | Developer menu | Used for |
|---|---|---|---|
| `dev` | `SERVICES=fake` | Yes | Gate 2 and daily work |
| `test` | `SERVICES=plugin`, `ADS_MODE=test` | Yes | Gate 3 |
| `store` | `SERVICES=plugin`, `ADS_MODE=test` for the closed test, `live` for the release | **Not in the program** | Closed test, release |

The switches are `--dart-define` values, as in 08. We use no Android flavors. The developer menu is behind a constant, so the compiler removes it. A script searches the store build for its name.

### 10.5 Packages

| Package | Why | Version |
|---|---|---|
| `path_provider` | The folder for saves | 2.1.7 in 08 (pin) |
| `audioplayers` | Sound. AuraLink ships with it. | 6.8.1 is on this PC (pin). Licence to verify in F-26. Also in 08, section 6.1. |
| `google_mobile_ads`, `in_app_purchase`, `games_services` | Chosen and explained in 08 | 08, section 6.1 (pin) |
| `meta` | Marks for `case_core` | (pin) |
| `yaml`, `args` | Only in `studio` | (pin) |
| `test`, `flutter_test`, `lints`, `flutter_lints` | Tests and code rules | (pin) |

Not used: Flame, Firebase, a state package, a router package, a JSON code generator, `google_fonts` (it can download fonts), an SVG package, a database. Each one would add risk for something that we do not need. The lock files are in git.

---

## 11. Tests

### 11.1 Kinds of test

| Kind | Where | What it proves |
|---|---|---|
| Rule tests | `case_core/test/` | Each rule of 02, with the Ferry House as the main example |
| Puzzle tests | `case_core/test/puzzles/` | Rules, start, solved, save and load of each type |
| Case playthroughs | `studio/test/` and `studio robots` | **Every** accepted case can be finished: careful robot once, random robot 200 times |
| Save tests | `case_core`, `app/test/save/` | Section 9 |
| Economy tests | `case_core`, `studio economy` | 07, T1–T14 |
| Widget tests | `app/test/screens/` | Taps lead to the right action. Back button. |
| App playthrough | `app/test/play/` | The tutorial through the real screens with fakes, by tapping |
| Golden tests | `app/test/golden/` | How each screen looks |
| Comfort tests | `app/test/comfort/` | Section 11.3 |
| Rule-of-the-house tests | `app/test/house_rules/` | Imports, forbidden widgets, manifests, no studio data in the app |

### 11.2 The three phones

| Name | Pixels | Ratio | Logical size | Camera hole | Why |
|---|---|---|---|---|---|
| `cheap_16x9` | 1280 × 720, density 2.0 | 16:9 | 640 × 360 | none | Cheap or old phone. Least width. |
| `mid_18x9` | 1440 × 720, density 2.0 | 18:9 | 720 × 360 | none | In between |
| `tall_20x9` | 2400 × 1080, density 2.75 | 20:9 | 873 × 393 | 90 px left | Modern phone. Most width. |

- Every scene is drawn on all three with middle text. Scenes with a lot of text also with large text on `cheap_16x9`. The room also has one picture for a 4:3 tablet.
- Real fonts are loaded in `flutter_test_config.dart`. Without this, tests draw blocks instead of letters.
- Goldens are made on this PC only. A tolerance of 0.1% of the pixels is allowed (SV).
- A changed golden must be looked at by the reviewer. A builder never says only "updated goldens".

### 11.3 Comfort checks

- Each tap area is at least 150 stage pixels, and has a label for the screen reader.
- Text contrast is at least 4.5 : 1.
- No text is cut in any size. Flutter's overflow error fails the test.
- A grey copy of the MATCH and CONFLICT stamps, map marks, feelings and filters is still different.
- The tutorial can be finished with taps only, and with the sound off.
- The average brightness of each room, mood and UV view follows R7 (at least 40).

### 11.4 The screenshot tool

Agents cannot see a phone. So they look at pictures of the real screens.

```bash
tool/fl.sh <who> shots room_uv_old           # one scene, three phones
tool/fl.sh <who> shots all                   # every scene
tool/fl.sh <who> shots strip room_first_clue # 6 pictures in a row
```

- `<who>` is the name of the caller, such as `developer` or `qa`. It is the first argument of every `fl.sh` call (section 12.2). It is written into the lock and into the name of the log.
- It runs `flutter test --concurrency=1 tool/shots/shots_test.dart` in `app/`, under the build lock. The scene is given with `--dart-define=SHOTS_SCENE=<scene>`. For `all`, the value is `all`. For a strip, `--dart-define=SHOTS_STRIP=true` is added. `shots_test.dart` reads these two values. (The test file comes with task F-28.)
- Pictures go to `builds/shots/<scene>__<phone>__<text>.png`, plus one overview picture for each scene.
- **A scene** is one entry in `lib/dev/scenes.dart`: an id, a fixed case, a list of actions, settings, tool position and time. The engine plays the actions, and the screen is drawn.
- Goldens and screenshots use the same list. A new screen is not done without a scene.
- `<who> shots strip room_first_clue` makes 6 pictures in a row. So a reviewer can judge a movement.

```dart
Scene('lantern_open_plates',
  caseId: 'ferry_house',
  play: [...solveUntilPane1, LightPane('P1', 'nell', 'C1', 'V2')],
  screen: Screen.lantern);
```

### 11.5 Speed and memory

Start values for a cheap phone with 3 GB of memory:

| What | Budget (SV) |
|---|---|
| Frame time | 95% under 16.6 ms, 99% under 33 ms, in a room with UV and ghost |
| Start until the title can be tapped | under 3 seconds |
| Room change | under 0.5 seconds |
| One action in the engine | under 4 ms |
| Memory of the whole app | under 350 MB |
| Download | under 200 MB |

R2 says that Google brings memory limits for games on 2027-02-15. The exact numbers for our case are not checked. QA must read the page again before release.

**How we measure:**
1. **On this PC:** engine time and picture sizes in tests. This finds steps backwards. It does not show the speed of a phone.
2. **On the owner's phone:** the developer menu has **"Self-run"**. The game plays the tutorial by itself for about 3 minutes. It records frame times, load times and memory, and shows a report with a **Copy** button. The owner sends us the text.

### 11.6 When a task is done

1. The task's own tests exist and pass. `flutter analyze` or `dart analyze` shows no problem.
2. `tool/check_all.sh` passes. The result line is copied into the report.
3. Each new or changed screen has a scene, goldens and screenshots.
4. New data has a report from the studio tool.
5. A different agent has reviewed the change. For screens, the UI reviewer has looked at the pictures.
6. This document, the phase plan and `11_FEATURES.md` are up to date.

### 11.7 What only the owner's phone can prove

Real speed and heat. Touch: is the wand nice to hold still? Can small text be read? Colours and brightness of a real screen. Sound. Phone calls and low battery. Installing and updating. Real ads, purchase, sign-in and cloud. Each gate has a short list for this.

---

## 12. Build and tools on this PC

### 12.1 The machine (checked on 2026-12-26)

Flutter 3.47.2 stable, Dart 3.13.2, Android SDK at `D:\android-sdk` (platform 37, build tools 36), Java 17. `flutter doctor` shows Android as OK. Visual Studio lacks the C++ parts, so Windows desktop builds do not work. **We do not need them.** Python 3.12 with Pillow (WebP works), Chrome, ffmpeg and Git LFS are installed. Free: about 0.9 GB of memory, 20 GB on drive D.

We add no emulator. This PC has too little memory.

### 12.2 One heavy job at a time

`games/ghost_detective/tool/fl.sh` runs every heavy Flutter command.

```bash
tool/fl.sh <who> test  [path]             # flutter test --concurrency=1
tool/fl.sh <who> apk   dev|test|store     # flutter build apk --release
tool/fl.sh <who> aab   dev|test|store     # flutter build appbundle --release
tool/fl.sh <who> shots <scene>|all        # section 11.4
tool/fl.sh <who> shots strip <scene>
```

`<who>` is the name of the caller, such as `developer`, `qa` or `director`. It is required. Only `apk` and `aab` count as a build in the rules below.

**The lock**
1. It takes the lock by making the folder `D:\games\tools\.flutter-build-lock` (`mkdir` can succeed only once). In the end the lock holds four small files: `pid` (its own process number), `owner` (who, and the command), `sampler` (the process number of the helper that measures the free memory) and `child` (the process number of the Flutter command that it started). `pid` and `owner` are written at once. The other two are written when the command starts. Only `pid`, `owner` and `child` are read again. All four are removed with the lock.
2. If the lock is taken, it looks again every 5 seconds, up to 9 minutes. Then it stops with code 75: "busy", and names the owner.
3. A lock is dead only if **both** processes are gone: the script and its Flutter command. The command can live on after the script was killed hard, so the script alone is not enough. A lock without a `pid` file is dead after one minute. Before that, its owner may still be writing the file.
4. A waiting caller removes a dead lock and takes it. Only one caller at a time may remove it. For this it first makes a second folder, `.flutter-build-lock.takeover`. Without it, two waiting callers could both remove the lock, and the second would remove the new lock of the first.
5. It always removes its own lock at the end, also after an error, Ctrl-C (code 130) or a stop signal (code 143). It removes the lock only if the `pid` file still holds its own number.

**Before a build starts**
6. It does not start an APK or AAB build while `D:\games\tools\.unity-lock` exists, or with less than 1228 MB (1.2 GB) of free memory (SV). It says so and stops with code 75. It never closes another program. Tests and screenshots do not have this check.
7. A build gets its ids with `--dart-define-from-file`: `app/config/service_ids.local.json` if the owner wrote one, else `service_ids.example.json`.
8. **The ADS_MODE guard.** A `test` build must never show real ads (08, section 6.3). So for `apk test` and `aab test` the script reads `ADS_MODE` in that ids file. If the value is not exactly `"test"`, or there is no ids file, it stops with code 65 and starts nothing. This check runs before the lock is taken.
9. The switches of section 10.4 are set by the script: `dev` gets `SERVICES=fake`, `test` and `store` get `SERVICES=plugin`. A `dev` or `test` APK is built for `android-arm64` only. A `store` APK and every AAB hold all processor types.

**While it runs and after**
10. It writes a log to `builds/logs/<date>_<time>_<who>_<kind>_<pid>.log`. It measures the free memory every 5 seconds.
11. Before a build, it deletes the old build file in `app/build/`. So an old file can never pass for the new one. After a good build, it copies the file to `builds/ghost_<variant>_<number>.apk` or `.aab`. The number is the build number in `app/pubspec.yaml`.
12. At the end it prints the time, the time it waited, the lowest free memory, the path of the log and one result line. After an error it also prints the last 30 lines of the log.

**Exit codes**

| Code | Meaning |
|---|---|
| 0 | The command worked |
| 64 | Wrong call. The usage line is printed. |
| 65 | The ids file is not allowed for this build (the ADS_MODE guard) |
| 66 | There is no `app/` folder |
| 70 | The build said "good", but there is no build file, or it could not be copied to `builds/` |
| 75 | Busy: the lock stayed taken for 9 minutes, Unity is working, or too little memory is free. Try later. |
| 130, 143 | Stopped by Ctrl-C or by a stop signal |
| other | The exit code of the Flutter command itself |

`tool/test_fl.sh` proves these rules with a fake Flutter command. It never touches the real lock. The `FL_*` variables in the script exist only for this test.

**Without the lock:** `dart test` and `dart run` in `case_core` and `studio`, and `dart analyze`. They are light. All APK and AAB builds run in the background, because they take longer than 2 minutes.

Other Flutter projects on this PC do not know this lock. If AuraLink is built by hand at the same time, memory can run out.

### 12.3 Android settings

| Setting | Value | Why |
|---|---|---|
| Minimum SDK | 24 | 08 |
| Target SDK | Flutter's value, at least 36 | R2 |
| Gradle memory | `-Xmx2G`, metaspace 768 MB, 1 worker, no daemon (SV) | AuraLink has `-Xmx8G`. That is all the memory of this PC. |
| Test builds | Only `android-arm64` | Faster, less memory |
| AAB | All of Flutter's processor types | Older phones too |
| Orientation | Landscape | R7 |
| Application id | `dev.internal.wrenfold` until the owner chooses | It can never be changed after the first upload |
| Android backup | Only the folder `saves/` | 08: an extra safety net. Never the purchase state. |

F-25 proves the memory values. If the build fails with 2 GB, we go up in steps of 512 MB and write the number here.

### 12.4 Making a build for a gate

1. `main` is clean. `tool/check_all.sh` has passed.
2. Raise the build number in `pubspec.yaml`.
3. `tool/fl.sh director apk dev`. The result is `builds/ghost_dev_<number>.apk`.
4. A script checks: size, no test or real ids in the wrong place, every native library supports 16 KB pages, no studio data inside.
5. The owner installs it. The step list is in the phase plan.

Without a signing key, the APK is signed with the debug key. This is enough until Phase 5.

### 12.5 Never in git

Builds, APK, AAB. Keystore and `key.properties`. `service_ids.local.json`. `google-services.json`. Drafts, logs and screenshots in `builds/`. `.dart_tool`, `build/`. Names and addresses of testers. Task F-01 adds the missing lines to `.gitignore`: today it does not cover `service_ids.local.json` or the Flutter `build/` folders of our packages.

---

## 13. Risks and decisions

### 13.1 Risks

| # | Risk | How bad | What we do |
|---|---|---|---|
| 1 | The painted rooms do not look good enough | **Very high** | Art test before any screen work. The app reads finished pictures, so the way of painting can change. |
| 2 | The generator makes fair but dull cases | **Very high** | Paper tests P2–P6 before the generator is built. Writers write every person. |
| 3 | This PC runs out of memory during a build | High | Lock, small Gradle memory, no emulator. Smoke build in the first tasks. |
| 4 | Agents judge from pictures and miss what a hand feels | High | Owner tests at F-39 and V-49, not only at the end |
| 5 | The packages for ads, store and Play Games do not build together | High | F-26, early |
| 6 | Our own cloud bridge has a fault and loses progress (9.4) | High | Local save always kept, merge tests, two-phone test, fallback in 08 |
| 7 | Download grows above 200 MB | Medium | Budget, size test, order of cuts (8.3) |
| 8 | The cross-out lists of hand-written cases are wrong | High | The tool can prove only what the writer claims. Second reader, AI reader, facts from the rules where possible. |
| 9 | A content fix breaks a save | High | Fixed ids, retired list, old saves are played again |
| 10 | Cheap phones draw UV or ghosts slowly | Medium | Small layers, self-run report, painter without mist as fallback |
| 11 | Many agents change the same file | Medium | Each task lists its files. Two agents never share one. |
| 12 | Golden pictures break after a Flutter update | Low | Flutter stays at 3.47.2 until Phase 6, except for a real reason |

### 13.2 Decisions for the owner

1. **Application id** (for example `com.<studio>.<code word>`). Needed before the first upload. It can never change.
2. **Memory glass:** yes or no. The data model has a place for it. Nothing is built before the answer.
3. **English only** for the release? The structure allows more languages later.
4. Which **cheap Android phone** can you use for tests? Best: 3–4 GB of memory, some years old.
5. Is a download of up to **200 MB** acceptable? Players in India on mobile data may care.

### 13.3 Decisions for the director and the designer

1. **Closed:** no Flame in 1.0 (decided by the director).
2. Half-findings in the lantern before the table (5.9): "Take these two to the table first." Designer confirms.
3. The list of 12 odd-rule switches (5.14). Designer confirms before Phase 4.
4. Chapter 1 has 2 odd files in 02 and 07, but not in the Gate 2 text of `STUDIO_LOOP.md`. The phase plan includes them.
5. `README.md` of the repo and of the game still say Unity. Task F-01 changes them. `STUDIO_LOOP.md` sections 2 to 4 also still name Unity tools and Blender in some lines. Only the director edits that file.
