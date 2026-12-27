# F-08: what was invented

Task F-08 wrote two cases as data: `packages/case_core/test/fixtures/ferry_house.json` (02, section 7.7) and `quiet_clerk.json` (06, Part 1), each with a text file `<case>.text.json`. This list has every value that no document gives. Everything else is from 02, 03 or 06.

No YAML was written. 03, section 5.1 and the row F-08 of 04 name `content/cases/ferry_house.yaml`, but the tool that turns YAML into JSON is task F-20 and does not exist. The JSON files are the source for now.

## Both cases

- All areas of hotspots (the size), all `reach` values of EMF sources, all `frame` areas of UV traces, `mapX` and `mapY`.
- All picture names: room pictures, close-up pictures, item pictures, files of UV layers, state patches.
- `closingBonus` is 0. The studio tool writes the real number.
- `look` of the ghost (`ghost_nell`, `ghost_ambrose`), the `gesture` id (`turn_down_wick`, `light_candle`).
- `natural[].forAnswer`: the documents list the pairs that people offer, but not for which answer. The answer is my reading.
- The wave ends of voice pieces as numbers (0 = flat). The model wants whole numbers, 06 has names.
- The ids of text lines of pair notes (`pairs.<line>`).
- Every text that starts with `TODO:` in the text files (Ferry House: 41, tutorial: 7).

## Ferry House

| What | Invented value |
|---|---|
| Case | kind `cold`, chapter 2, year 1930, mood `night`, 15 minutes, no address |
| Ghost | id `g1`, 3 beats (the case shows no beats, but the field is required) |
| People | portrait `silhouette` for all three, no facts |
| Rooms | ids `waiting` and `office`, pictures `r_town_ferry_waiting_a`, `r_town_ferry_office_a` |
| Hotspots | all ids, kinds and places. The lamp is a `container` with the close-up `closeup_lamp_key` (the name is from the example in 03, 5.6). `office_door` is a `door`. The drawer is a `lock` with the puzzle, and behind it a `container` with the close-up `closeup_log`, where the log lies. |
| Where the cards come from | C2 notice board, C4 coat, C5 tool shelf, C1 duty sheet, C8 pay book, C9 letter rack, C6 the log in the close-up. 02 lists the things of each room but not which thing gives which card. |
| Hum strip | card id `M2h` |
| Office opens | any of F1, F2, F3, F4 ("after the first finding") |
| Circuit | id `wall_light`, on at the start |
| EMF | source ids, places. The coat and the glove have no hum. |
| UV | V1 is the example of 03, 5.6. V2: one old ink layer. |
| Voice W1 | dial places 58, 22, 81 on a dial of 0 to 100, the split into 3 pieces at the dots |
| Radio answers | W2 for the card M2 only. W3 for C1, C6 and V2. |
| Puzzle | code 3 5 2, layout keys as in `small_case.json` |
| Pair notes | `knownAlready` for "Ivo helped" and "Look at the days" (see findings) |
| Pane 1 | opens with F1 (the example of 03, 5.9) |
| Pane 3 | opens when pane 2 is lit |
| Pane answers | ids `a`, `b`, `c` in panes 2 and 3 |
| Lantern lines | which line of 02 belongs to which key (`open.<a>`, `notes.<c>`), see findings |
| Farewell | set-up step ids, the wrong options (`light_on`, `log_closed`, `glove_on_shelf`), `showWith` `hand` for F3 and `uv` for V2 |
| No goals, no triggers, no items, no card times | 02 gives none |

## Tutorial

| What | Invented value |
|---|---|
| Case | id `t00` (03, 2.2), chapter 1, address `kl1`, year 2005 |
| Ghost | id `g1` |
| People | ids of the facts (`worked_here`, `wore_apron`, `lamp_letters`, `left_cap`, `paid_rent`, `bought_cake`) |
| Rooms | pictures `r_kl1_office_a`, `r_kl1_back_room_a`, `r_kl1_back_stairs_a`. Side arrows R1 - R2 - R3. |
| Hotspot areas | 160 x 160 around the middle that 06 gives |
| Things in close-ups | ids, kinds and places: `K1_letter` (story, gives C0), `K1_drawer` (item, gives I1, after C0), `K1_rent_book` (story, gives C2, needs M1), `K2_day_book`, `K2_cake`, `K3_teapot` (item, gives I3), `K4_candle` (item, gives I4) |
| Close-up states | `drawer_open`, `lid_lifted`, `candle_gone` (03, 5.5 names them as examples) |
| "After M1" | `hasCard M1` for H5, H6, H7, the rent book and the source of the cap. `cardStamped M1` for the door H8 and room R2. |
| Hum strip | card id `M1h`, in group 1 |
| Puzzles | ids `Z1` (torn bill), `Z2` (cupboard). Layout keys `pieces`, `wide`, `high`, `start`, `turned`, `wheels`, `signs`, `code`. |
| Circuits | `front` is off at the start, and trigger T1 turns it on at the first tap on the lamp. `back` is on. |
| EMF | ids `E_lamp`, `E_sign`, `E_apron`, `E_cap`. Each lies on the middle of its hotspot. |
| UV | ids `V1t`, `V2t`. The split into layers. The pencil writing has `person: jory`. |
| Voice | id `W1v`, piece ids 1 and 2 |
| Card times | 1968-06-28 at 17 h for W1 and W2 (the cards say only "at five") |
| Pair notes | result `knownAlready` for every reply with its own line, but `seemsToFit` for W1 + C3 |
| Goals | `activeWhen` (each goal starts when the goal before it is done; G7b and G8 start together), `about`, `aboutId`, `placeRoom`. G16 is about belief B1 and is done at `farewellStep` 5. |
| Triggers | ids T1 to T6, the signs `lamp_flicker`, `mint_light`, `ghost_behind_stand`, `coat_stand_turns`, the handbook pages `house_hum` and `silence`, the dialogue id `map_eye` |
| Farewell | set-up step ids and option ids, kind `object` for all three, `showWith` `uv` |
| Ending | keepsake id `sign_back_in_5`, register id `kl1_ambrose` |
| Text | `case.call.1` and `.2` hold the two opening pictures of 06, 1.22. `farewell.beliefs.B2.after` holds the four lines after the pencil line. |
