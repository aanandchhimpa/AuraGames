# Cases

Version 1, 2026-12-26. Written by the Case Writer.

**How to read this document**
- `02_GAME_DESIGN.md` is "02". `05_STORY_BIBLE.md` is "05". `10_CONTENT_SCALE.md` is "10". Points are in `07_ECONOMY.md`, section 2, and are not repeated here.
- **Spoilers.** This is for the team and the owner.
- **Part 1** is the tutorial in full. **Part 2** is story case 1 in full. **Part 3** has six house file seeds for chapter 1.
- Text in quotation marks is the exact text for the player. All other text is for the team.
- "Nora:" is a line of the detective. A radio line is written with three dots, as in 05, section 10.3.
- **Names:** no name here has been searched. New minor names are marked *not searched*.
- **No real person has played these cases.** Times are start values.

**Codes**

| Code | Meaning |
|---|---|
| C0, C1... | Object or paper card |
| M | Meter strip |
| V | UV photo |
| W | Radio card |
| F | Finding |
| P | Puzzle |
| H | Hotspot |
| K | Close-up view |
| I | Item |
| G | Goal |

**Rules that count for both cases**
1. The answer to a listed pair on the table does **not** depend on the stamp. So two true cards that only follow each other in time never get the reply "wrong stamp". Only a finding needs the right stamp.
2. A known fact from the call (C0) needs no proof place. C0 can still be laid on the table.
3. The pane tables say for **every** card which answers it crosses out. The open answers for any pair are: all answers, minus what card 1 crosses out, minus what card 2 crosses out. So the game can answer every possible pair.
4. "Halves" means the two cards of one finding. They fold into it (02, section 7.4).
5. Positions are the middle of the touch area, in percent of the room picture (from the left / from the top). They are start values for the artist.
6. The way back to a room you know is a side arrow. Side arrows are not hotspots.

---

# Part 1. Tutorial: "The Quiet Clerk"

## 1.1 Case sheet

| Field | Value |
|---|---|
| id | `case_t_quiet_clerk` |
| Kind | tutorial |
| Place | No. 1 Kettle Lane. Evening of Monday 3 October 2005. |
| Length label | evening (18 min) |
| Ghost | Ambrose Tilley, 1897–1968, clerk. 71 years old when he died. |
| Shape sign | High collar and sleeve bands. He hides behind the coat stand. |
| Beats | 2, shown on every strip |
| Knot / gap | Wrong belief / G6, a message never reached it |
| Case shape | Memory against a trace |
| Mood | Shy, warm, funny |
| Main tools | Meter, light, radio |
| Asking opens | After pane 1 |
| Keepsake | The sign "Back in 5 minutes" |
| Size | 3 rooms, 5 close-ups, 4 items, 12 cards, 2 puzzles, 3 findings, 3 panes, 2 beliefs |
| Ads | None. All hints are free. |

## 1.2 Truth sheet (never shown to the player)

**What happened on Friday 28 June 1968**
1. It is Ambrose's last working day. He told nobody that he was sad about it. Alma and Jory know the day very well.
2. In the day book Alma writes the plan for Jory: a cake at six, and not a word to A. She leaves the book on the wrong table, and tea falls on it. The line is washed out. Ambrose sees only a wet, empty line.
3. At five Alma and Jory walk past his desk and leave. They are bad actors, so they look at the floor. They say no goodbye.
4. Ambrose hangs his sign "Back in 5 minutes" in the window of the stairs door. He leaves the office door open, sits down in the back room and closes his eyes. He dies quietly in his sleep, soon after five.
5. At twenty to six Jory pays for the cake. They come back through the yard and up the back stairs, so that Ambrose does not hear them.
6. At half past six they still sit on the third stair. The sign is still up, and they do not want to frighten him. They light the candle and wait. Then they go in.

**What the ghost saw:** two friends who walked past without a word.
**What it did not see:** the line in the book, the cake, the two people on the back stairs.
**The one wrong belief:** "They forgot my last day."
**Everything else it says is true.**

**Why he did not hear them:** he left the *office* door open. They came by the *other* door.

**Key event for CR1:** the evening of the surprise, and the death.

## 1.3 People

Shown on the People page after C0. In the lantern the order is always Alma, Ambrose, Jory.

| Id | Name | Role | Picture | Facts, and the card that shows each fact |
|---|---|---|---|---|
| `alma` | Alma Tarn | Repairs | Silhouette: apron, magnifying glass on a headband | Worked here (C0). Wore the apron every day (C1). |
| `ambrose` | Ambrose Tilley | Clerk | Silhouette: high collar | Worked here (C0). |
| `jory` | Jory Pell | Postman, helped after his round | Silhouette: round cap | Worked here (C0). J.P. is on the lamp (M1). Had a spare cap (M4). Paid the rent until 1979 (C2). Bought a cake (C3). |
| `cora` | Cora Lamb | Landlady today | Letter only | Not an answer |

Alma and Ambrose have the same first letters, A.T. This is a **planned** false lead (L8). It is the only exception to naming rule N3 in this case.

## 1.4 Rooms

| Id | Room | Opens | Ways | Circuit | Light |
|---|---|---|---|---|---|
| R1 | Office | Start | R2 | `front`: lamp and wall light, wall switch H2 | Evening. Street lamp through the window, so the room stays readable with the switch off. |
| R2 | Back room | After M1 is stamped | R1, R3 | `back`: a ceiling light, no switch. It is far from every source, so there is no hum here. | Warm |
| R3 | Back stairs | After pane 2 is lit. The lock clicks by itself. | R2 | None | Early night, a pale window |

R3 goes down to the yard. The stairs door is in R2, and its small window has the sign in it.

## 1.5 Hotspots

### R1 Office (8)

| H | Name | Position | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|---|
| H1 | Desk lamp | 40 / 52 | Story thing | Start: the lamp goes on. Then it goes off and on by itself. Nora: "That is not the wiring. I hope." Later: "J.P. is scratched on the foot." | Source of M1 | Start. At first it is the only active thing. |
| H2 | Wall switch | 22 / 45 | Switch | "Click. No more electricity in this room." / "Click. Light." | Circuit `front` off or on | After the first strip of the lamp |
| H3 | Desk | 52 / 70 | Container | Opens K1 | K1 | After H1 |
| H4 | Wooden case | 68 / 38 | Lock | Locked: "Locked. The keyhole is small and made of brass." Open: "One meter. One handbook. No dust on them." | EMF meter, handbook | After the key I1 is taken |
| H5 | Coat stand | 80 / 55 | Story thing | "One round postman's cap. The stand turns a little, as if it is shy." | Source of M4 | After M1 |
| H6 | Three wall clocks | 54 / 22 | Story thing | "Three stopped clocks. Tag 1: four o'clock. Tag 2: nine. Tag 3: two." | Clue for P2, noted in the journal under "Case" | After M1 |
| H7 | Window | 30 / 28 | Story thing | "Kettle Lane. Everybody has curtains. Everybody is looking." | - | After M1 |
| H8 | Door to the back room | 90 / 45 | Door | Closed: "It does not open yet. Somebody is thinking about it." Open: goes to R2. | R2 | Opens after M1 |

### R2 Back room (8)

| H | Name | Position | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|---|
| H9 | Round table | 45 / 68 | Container | Opens K2 | K2 | Always |
| H10 | Armchair | 62 / 62 | Story thing | "The seat is warm. I have not sat here yet." | - | Always |
| H11 | Work apron on a hook | 24 / 40 | Story thing | "A work apron. Small burn marks, from hot metal." | C1. Source of M2. | Always |
| H12 | Shelf with a teapot | 36 / 24 | Container | Opens K3 | K3 | Always |
| H13 | Waste tin | 30 / 80 | Container | "Paper, torn into six pieces. Somebody did not want this to be read." | I2 | Always |
| H14 | Violet box | 72 / 80 | Lock | Locked: "A flat box with a violet cross. It needs a small steel key." Open: "A lamp that shows what hands did." | UV light | Always |
| H15 | Tall cupboard | 82 / 35 | Machine | "Three number wheels, and a small gear drawn on the door." Before pane 1: "Later. First I want to know who is here." | P2, then the radio | P2 opens after pane 1 |
| H16 | Stairs door with a sign | 92 / 50 | Door | Closed: "The sign says: Back in 5 minutes. The door is locked." Open: goes to R3. | Source of M3 | Always. The door opens after pane 2. |

### R3 Back stairs (5)

| H | Name | Position | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|---|
| H17 | Third stair | 48 / 62 | Container | Opens K4 | K4 | Always |
| H18 | Hand rail | 32 / 45 | Story thing | "Smooth from many hands. One screw is new." | - | Always |
| H19 | Yard door | 20 / 60 | Door | "The yard, and a tin bucket. Nobody came in this way tonight." | - | Always |
| H20 | Small window | 60 / 25 | Story thing | "From here you see the sign in the door. It is easy to read." | - | Always |
| H21 | Lantern hook | 76 / 35 | Story thing | "A hook for a lantern. The lantern has gone home." | - | Always |

### Close-up views (5)

| K | Name | From | Things inside |
|---|---|---|---|
| K1 | Desk | H3 | Letter (C0). Drawer with I1. Rent book (C2), active after M1: before that "An old rent book. First the locked case." |
| K2 | Round table | H9 | Day book (trace place of V1). Small cake with a note: "Welcome! C. Lamb." Tap on the cake: "A very small cake. I like her already." |
| K3 | Shelf | H12 | Teapot. A tap lifts the lid: I3. Nora: "A key in a teapot. A tidy person had a bad day." |
| K4 | Third stair | H17 | Stair and wall (trace place of V2). Candle stub (I4), lying in the corner. |
| K5 | Torn paper | I2 on H9 | P1 |

## 1.6 Items

| I | Name | Found | Examine (tap again) | Used at | Leaves the bag |
|---|---|---|---|---|---|
| I1 | Brass key | K1 drawer | Front: "Brass key." Turned: a paper label, "Case. Not the cupboard!" | H4 | After use |
| I2 | Torn paper, six pieces | H13 | "Six pieces. On the back is a small drawing of a cake." | H9, opens K5 / P1 | When P1 is solved or skipped |
| I3 | Steel key | K3 | Front: "Small steel key." Turned: "Violet box. Do not look into the lamp." | H14 | After use |
| I4 | Candle stub | K4 | "A cake candle. It burned down to the last bit." Turned: a little sugar on the end. | Farewell | After the Farewell |

Two items hide something when they are turned: I1 and I3. No items are combined.
Wrong use: I1 on H14: "Brass does not like this lock. It wants steel." I3 on H4: "Too thin. This is for another box." I2 anywhere else: "I need a flat table for this."

## 1.7 Cards (12)

| Card | Name | Kind of proof | Exact text | Day and hour | Place, group | Names ghost / tells event | Job |
|---|---|---|---|---|---|---|---|
| C0 | Cora's letter | Paper | "Monday 3 October 2005. Dear Miss Quill, three people worked here: Alma Tarn, Ambrose Tilley and Jory Pell. One of them left the job on a Friday in June 1968, and died in the back room that same evening. The old owner forgot the name. The cake is for you. Cora Lamb" | 3 Oct 2005; a Friday in June 1968, evening | K1, group 1 | No / yes | The known facts |
| C1 | Alma's apron | Paper and things | "Work apron. ALMA is sewn inside. The strings are worn thin by a knot that was tied every day." | - | H11, group 2 | No / no | Gives M2 its meaning |
| C2 | Rent book | Paper | "Rent book, No. 1 Kettle Lane. June 1951 to June 1979. Every month the same hand writes: 'Paid. J. Pell.'" | Until June 1979 | K1, group 2 | No / no | Pane 1: crosses out Jory |
| C3 | Cake bill | Paper | "The Lane Bakery. Friday 28 June 1968, twenty to six in the evening. One small cake, one candle. Paid and taken: J. Pell." | 28 June 1968, 5.40 in the evening | P1, group 3 | No / part | F2 |
| M1 | Lamp strip | Meter | "Desk lamp. J.P. is on the foot. Height 4. Longing: misses it. 2 beats." | - | H1, group 1 | No / no | F1. Points to Jory. Farewell. |
| M2 | Alma's everyday apron | Meter | "Silent. Height 0. Alma wore this every day." | - | H11, group 2 | No / no | Pane 1: crosses out Alma. Needed again in case 12. |
| M3 | Sign strip | Meter | "Sign: Back in 5 minutes. Height 3. Longing: misses it. 2 beats." | - | H16, group 2 | No / no | F1. Opens W2. |
| M4 | Jory's spare cap | Meter | "Silent. Height 0. Inside is written: J. PELL. SPARE CAP." | - | H5, group 2 | No / no | False lead: a zero that proves nothing. Needed again in case 12. |
| V1 | Day book, lost line | Light | "Friday 28 June 1968. Lost ink: 'A.'s last day. Cake at six. Not a word, or A. will hide.'" | 28 June 1968, six in the evening | K2, group 3 | Part: one letter that fits two people / yes | F2, F3, panes 1 and 2, points to Alma, Farewell |
| W1 | The voice | Radio | "The ghost believes: ...they all left at five... no goodbye... they forgot my last day..." | Five in the evening | R2, group 4 | No / yes | F3, pane 3 |
| W2 | Asked about the sign | Radio | "The ghost believes: ...mine... at five I stood at my desk... they walked past me... I left the door open..." | Five in the evening | R2, group 4 | No / yes | Panes 2 and 3 |
| V2 | The third stair | Light | "Old layer: a ring of cake sugar, candle wax, and pencil on the wall: '28 June, half past six. *Back in 5 minutes* is still up. We wait.'" | 28 June, 6.30. By the sign, 1968. | K4, group 5 | No / yes | Pane 3, Farewell |

**Replaced views (they are not extra cards).** The first strip of the lamp, with hum, becomes the back of M1. The "empty" line in the day book is only a tap text, see below.

Tap on the day book before the UV light: "Friday 28 June 1968. Tea fell on this page. The last line is washed out."

**Card groups (CR11):** 2, then 5, then 2, then 2, then 1. P1 is solved between group 2 and group 3. So there are never more than 7 new cards before something is solved.

## 1.8 Meter sources

| Source | Height | Feeling | Beats | Hum circuit | Changes when |
|---|---|---|---|---|---|
| H1 lamp | 4 clean. 5 with hum. | Longing | 2 | `front` | First strip: even teeth with something round on top. With H2 off: clean strip. |
| H16 sign | 3 | Longing | 2 | none | After the goodbye: 0 |
| H11 apron | 0 | none | - | none | - |
| H5 cap | 0 | none | - | `front` (weak teeth, height 1, if H2 is on) | With H2 on: "Only house hum. Switch it off first." |
| Everything else | 0 | - | - | - | No card. Nora: "Quiet. Nobody is tied to this." |

If the player measures the teapot, the armchair or the clocks, there is no card. So no other zero can look like proof.

## 1.9 UV traces

| Trace | Place | Fresh layer | Old layer (hold still for 2 seconds) | Frame |
|---|---|---|---|---|
| V1 | K2, day book | A bright, hard hand with a duster line: Cora cleaned the book last week. | The lost ink | The whole last line |
| V2 | K4, stair and wall | A clean stripe from Cora's broom | Ring of sugar, drops of wax, washed pencil on the wall | Ring and writing together |

First tap of the shutter on the fresh hand of V1: "That is Cora, last week. There is something under it. Keep the light still."
If the frame cuts the writing: "The edge is missing. Once more."

## 1.10 Radio

**The dial goes from 0 to 100.** Rooms R1 and R3 have only grey fuzz. The voice is in R2.

| Piece | Dial | Text | Wave ends (left / right) |
|---|---|---|---|
| W1-a | 34 | "...they all left at five... no goodbye..." | flat / two points |
| W1-b | 71 | "...they forgot my last day..." | two points / flat |

Right order: a, b. No background sounds.

**Question "Whose is this?"** (the only question in the tutorial). Only M3 gives a card.

| Card in the slot | Answer |
|---|---|
| **M3 sign** | **W2** |
| M1 lamp | "...Jory's lamp... he said my eyes were worth more than his..." |
| C1 or M2 apron | "...Alma's... mind the pockets... hot screws..." |
| M4 cap | "...Jory's other cap... the good one... he never wore it..." |
| C2 rent book | "...Jory's writing... it always looked like rain..." |
| C3 cake bill | "...I never saw this..." |
| V1 day book | "...Alma's book... I saw only a wet line..." |
| C0 letter | "...I do not know this hand..." |
| W1, W2 | "...those are my words..." |
| V2 stairs | "...nobody was on the stairs... I listened at the other door..." |

The ghost answers 3 questions. Then: "...enough... I am not used to this..." It answers again after a new card or a room change.

## 1.11 Cover test

| Reading | It says | A careless player thinks | Compare with |
|---|---|---|---|
| M1 | A ghost misses this lamp | "It is Jory's lamp, so the ghost is Jory" | C2, V1 |
| M2 | Alma is not the ghost | "The meter is broken here" | C1 |
| M3 | The same ghost holds the sign | "Somebody wants to be left in peace" | M1, W2 |
| M4 | Nothing. The cap was a spare. | "Then Jory is ruled out too" | The word SPARE, C1 |
| V1 | The last day was not forgotten | Sees only the bright hand of Cora. Or: "A. is Alma." | M2, W1 |
| V2 | They came back and waited | "Somebody ate cake here" | M3, W1 |
| W1 | What the ghost believes about that day | Writes it down as a fact | V1 |
| W2 | Where the ghost was at five | "They did not like the clerk" | V1 |

All 8 readings pass the full test. The hum strip is the one simple warm-up.

## 1.12 Puzzles

### P1 The torn bill
| | |
|---|---|
| Family | 4, torn things. Easy. |
| Why it is here | Jory tore the bill so that Ambrose would not see it. |
| Layout | 6 pieces, 3 wide and 2 high. Numbers from top left: 1 2 3 / 4 5 6. |
| Start | Order on the table: 5, 1, 6, 3, 2, 4. Turned: piece 2 by 90°, piece 6 by 180°. All others are upright. |
| Solution | 1 2 3 / 4 5 6, all upright. Pieces snap together when they fit. |
| Clue | The back shows one drawing of a cake. A button "Turn all" shows the back. |
| How it works | "Drag a piece. Tap it to turn it. Pieces that fit stay together." |
| Gives | C3 |

### P2 The radio cupboard
| | |
|---|---|
| Family | 1, number lock. Easy. 3 wheels, 0–9, start 0 0 0. |
| Why it is here | Alma locked the cupboard, because Jory always "improved" the radio. |
| Solution | **4 9 2** |
| Clue | The three clocks in R1 (H6). Each has a tag with 1, 2 or 3, and the **same small gear** as the cupboard. Tag 1 shows four o'clock, tag 2 nine, tag 3 two. |
| How it works | "Turn each wheel. The door opens when all three are right." |
| Gives | The spirit radio |

## 1.13 Findings (3)

| F | Accepted pairs | Stamp | Text | What it does |
|---|---|---|---|---|
| F1 | M1 + M3 | MATCH | "One ghost holds both the lamp and the sign." | Needed for pane 1. Shows that the sign is worth a question. |
| F2 | V1 + C3 | MATCH | "The cake was for A.'s last day. It was a secret." | Panes 1 and 2 |
| F3 | W1 + V1, or W1 + F2 | **CONFLICT only** | "The ghost believes the day was forgotten. It was not." | Needed for pane 2. The table lamp flickers, and the coat stand turns around. |

**Right pair, wrong stamp:** "These two belong on the same table. But do they agree?"

**Listed replies for other pairs**

| Pair | Reply |
|---|---|
| C1 + M2 | "Yes. Her apron, every day, and silent. The strip already says so." |
| M1 + C2, M1 + C3 | "J.P. is Jory Pell. The ghost misses his lamp. That does not make it Jory." |
| C2 + C3, C2 + M4, C3 + M4 | "Yes, all of this is Jory's. I knew that already." |
| M2 + M4 | "Two silent things. But only one of them was used every day." |
| M1 or M3 + M2 or M4 | "One speaks and one is silent. That is only different. It is not a conflict." |
| V1 + C1, V1 + M2 | "A. can be Alma. It can also be Ambrose. What does the apron say?" |
| V1 + C0, C3 + C0 | "The same Friday. Good. I knew that already." |
| V1 + C2 | "Two facts about Jory. Take one of them to the lantern." |
| **W1 + C3** (seems to fit) | "A cake is not yet a goodbye. What was it for? Look at the wiped line again." |
| **M3 + V2** | "It is this sign. They saw it and they waited." |
| W2 + M3, W1 + W2 | "Yes, that fits. The ghost speaks about its own evening." |
| W2 + V1, W2 + F2, W2 + F3 | "This is more than a note. Take these two to the lantern." |
| V2 + W1, V2 + W2, V2 + F3 | "This is more than a note. Take these two to the lantern." |
| V2 + V1, V2 + C3, V2 + F2 | "The cake from the plan is on the stairs. Yes, that fits." |
| F1 + anything not listed | "One ghost, two things. But this pair tells me nothing new." |
| All other pairs | A standard "no link" line |

## 1.14 The lantern

### Pane 1: "Who is the ghost?"

Opens when: F1 is found, M2 is printed, and C2 or V1 is found. **M2 is already in the first proof place, with a chalk line over Alma.**

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| Alma Tarn | wrong | V1 ("A.") | M2 | "Alma wore this apron every day. Why is it silent?" |
| **Ambrose Tilley** | **right** | V1 | - | - |
| Jory Pell | wrong | M1 ("J.P.", the strongest strip) | C2, V1, F2 | "Jory paid the rent for eleven more years." |

**Valid pairs (3):** M2 + C2, M2 + V1, M2 + F2.

| Card | Crosses out | Reason line if it is the weaker card |
|---|---|---|
| M2 | Alma | - |
| C2, V1, F2 | Jory | "This is about Jory. What do we know about Alma's things?" |
| M1, M3, F1 | nobody | "The ghost misses this. That shows a tie. It does not show a name." |
| M4 | nobody | "Silent. But it was only a spare cap. It proves nothing." |
| C1 | nobody | "It was hers, every day. Now, what does the meter say about it?" |
| C3 | nobody | "Jory bought a cake that evening. He could still be the ghost." |

**When the pane is lit:** a thin man with a high collar fades in behind the coat stand. Nora: "Good evening, Mr Tilley. You can stay behind the stand."

### Pane 2: "Nobody said goodbye at five. Why?"

Opens when: pane 1 is lit, W2 is heard and F3 is found.

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| a) "The others forgot that it was the last day." | wrong | W1 | V1, F2, F3 | "Then who wrote 'last day' in the book?" |
| b) "The ghost hid before anybody could say it." | wrong | V1 ("will hide") | W2 | "At five the ghost stood at its desk. That is not hiding." |
| **c) "The others were keeping a surprise secret."** | **right** | V1, C3 | - | - |

**Valid pairs (3):** W2 + V1, W2 + F2, W2 + F3.

| Card | Crosses out | Reason line |
|---|---|---|
| V1, F2, F3 | a | "They did not forget. But was the ghost there at five, or did it hide?" |
| W2 | b | "It did not hide. But did the others remember the day?" |
| W1 | nobody | "This is the one thing that the ghost has wrong." |
| C3 | nobody | "A cake. But this paper does not say what it was for." |
| All others | nobody | "This does not speak about five o'clock." |

**When the pane is lit:** the lock of the stairs door clicks. Nora: "You opened it. Thank you."

### Pane 3: "What does the ghost need?"

Opens when: pane 2 is lit and V2 is found.

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| **a) "To learn that the others did come back."** | **right** | V2, W1 | - | - |
| b) "To learn why the others never came back." | wrong | W1, W2 | V2 | "Somebody waited on the stairs at half past six." |
| c) "To be left alone in its quiet corner." | wrong | M3 (the sign), V1 ("will hide"), the coat stand | W1, W2, F3 | "It left the door open. Nobody does that to be alone." |

**Valid pairs (3):** V2 + W1, V2 + W2, V2 + F3.

| Card | Crosses out | Reason line |
|---|---|---|
| V2 | b | "They came back. But does this shy ghost want visitors?" |
| W1, F3 | c | "It wanted a goodbye. But did anybody come back?" |
| W2 | c | "The door was open. But did anybody come?" |
| M1, M3, F1 | nobody | "It misses a thing. A shy ghost can miss a lamp and still want to be alone." |
| V1, C3, F2 | nobody | "This was the plan. It does not show that they came back." |
| All others | nobody | "This does not say what the ghost needs." |

## 1.15 Proof tables

**1. What each pane needs** (counted by script over all possible pairs, see Part 4)

| Pane | Kinds always needed | Valid pairs | Without meter | Without light | Without radio | Lazy guess that fails |
|---|---|---|---|---|---|---|
| 1 Who? | **Meter**, and paper or light | 3 | **0** (Alma stays open) | 1 | 3 | "The strongest strip has J.P. on it": **Jory, wrong.** "A. is Alma": **Alma, wrong.** |
| 2 Why no goodbye? | **Light and radio** | 3 | 3 | **0** (a stays open) | **0** (b stays open) | "Believe the ghost": **a, wrong.** "Believe the note": **b, wrong.** |
| 3 What does it need? | **Light and radio** | 3 | 3 | **0** (b stays open) | **0** (c stays open) | "Believe the ghost": **b, wrong.** "Shy people want quiet": **c, wrong.** |

Each tool has at least one zero. All three are needed.

**2. The case-writing rules**

| Rule | How this case follows it |
|---|---|
| CR1 | C0 tells of the death and lists three names, but does not say who. V1 tells of the plan, and its letter A fits two people. **This is close to the limit,** see 1.23. No other card has both marks. |
| CR2 | No card, finding or single kind crosses out both wrong answers of a pane. Checked by script. |
| CR3 | Every wrong answer has a card for it and one against it (1.14). When pane 2 opens, F3 has crossed out a, and b is still alive. When pane 3 opens, b and c are both alive. |
| CR4 | No "he", "she" or name in panes 2 and 3. Answers have 37 to 43 letters and spaces. Two answers of pane 3 are about coming back. The right answers are second, third and first. |
| CR5 | See table 1. |
| CR6 | Strong clues: M1, M3, V1, V2, W1, W2, and C3. All are used. J.P. on the lamp is explained in the Farewell, the spare cap by its own text, and "A." by pane 1. |
| CR7 | No finding accepts both stamps. W1 + C3 seems to fit and has its own line. |
| CR8 | M2 clears Alma. M4 is a listed false lead. The word SPARE on the card clears it. |
| CR9 | C0, C2, C3, V1 and V2 have a day or a month. Hours say "in the evening" where it matters. No night crosses midnight. |
| CR10 | Pane 2 uses the ghost's word about that evening, so it waits for F3. Pane 3 comes later. |
| CR11 | Groups of 2, 5, 2, 2 and 1. |
| CR12 | All cards have 30 words or less. C0 is a letter (limit 60). |
| CR13 | List in 1.16. **A second reader must still do this. The writer may not be the reader.** |
| CR14 | Every card has a job in 1.7. The beats are needed for F1. |
| CR15 | List in 1.17. Pane 1 accepts the natural pair. |

## 1.16 Other meanings of the key sentences (writer's list)

| Sentence | Could it also mean...? | How it is closed |
|---|---|---|
| "left the job on a Friday... and died that same evening" (C0) | The person stopped working *because* of the death? | No. Leaving the job comes first, and V1 shows that it was planned. |
| "A.'s last day" (V1) | The last day of life? | No. It is written before six, with a cake. |
| "A." (V1) | Alma? | **Open on purpose.** M2 clears it. |
| "Paid. J. Pell" (C2) | Did another person write it for Jory? | "The same hand" every month, 1951 to 1979. |
| "worn thin by a knot that was tied every day" (C1) | Tied by another person? | Accepted as fair. ALMA is sewn inside. |
| "they forgot my last day" (W1) | Forgot to say something? | No. V1 shows that they wrote the day down. |
| "they walked past me" (W2) | They were angry? | **Open on purpose.** It points to a. |
| "I left the door open" (W2) | Which door? | The answer about V2 says "the other door". No proof needs to know which door. |
| "We wait" (V2) | Another year? Another sign? | "28 June", cake, candle and the sign fit the bill and the plan. The office had only one such last day. |
| "never came back" (answer b, pane 3) | Not back to the *ghost*? | V2 shows that they were in the house again. The Farewell says that they waited for the clerk. |
| "a cake bill" (C3) | Cake for a customer? | **Open on purpose** until V1. |

## 1.17 Natural pairs (CR15)

| Pane | What most people will offer | Result |
|---|---|---|
| 1 | M2 (already there) + V1 | **Accepted** |
| 1 | M2 + M1 or F1, "the ghost misses the lamp" | Refused, free. Two meter cards: "Bring one other kind of proof." |
| 2 | W1 + V1 | They fold into F3. "They did not forget. Add one more proof." Free. |
| 2 | F3 + W2 | **Accepted** |
| 2 | F3 + C3 | Refused. b stays open. The first time is free. |
| 3 | V2 + W1 | **Accepted** |

No pane refuses the most natural pair. This is right for a tutorial.

## 1.18 Goals and hints

All hints are free in the tutorial. Goal lines have 45 characters or less.

| G | Goal line | Done when | 1 Nudge | 2 Rule | 3 Answer |
|---|---|---|---|---|---|
| G1 | "Switch on the light." | H1 tapped | "The lamp stands on the desk." | "Tap a thing to use it." | "Tap the lamp, because it is the only light here." |
| G2 | "Find out what the last tenant left." | Meter taken | "Look in the desk. Then look at the shelf." | "Take a key, tap it in the bag, then tap a lock." | "The brass key from the drawer opens the wooden case, because its label says so." |
| G3 | "Measure the lamp." | First strip | "Hold the brass wand near the lamp." | "Find the highest place. Then hold still for one second." | "Hold the wand over the lamp until a strip is printed." |
| G4 | "Is there anything under the hum?" | M1 stamped | "There is a switch on the wall." | "Remove the electricity, then measure again." | "Switch it off and measure the lamp. The round hills are Longing." |
| G5 | "What does it want with this lamp?" | F1 | "Another thing in the back room speaks to the meter." | "Each ghost keeps the same number of beats on all its things." | "Lay the lamp strip and the sign strip together: MATCH, because both have 2 beats." |
| G6 | "Put the torn paper together." | P1 | "The pieces are in the waste tin. Use the round table." | "Turn the pieces around. The drawing on the back helps." | "The cake is in the middle of the back, because both rows meet there." The pieces then move into place. |
| G7 | "Read the wiped line." | V1 | "The violet box needs a key. Look on the shelf." | "Old traces need patience. Hold the light still for two seconds." | "The steel key is in the teapot. Hold the light over the last line of the day book." |
| G7b | "What was the cake for?" (open question, not a must) | F2 | "The bill and the day book have the same date." | "Two cards that share a day and a thing can be a MATCH." | "Lay the bill and the lost line together: MATCH, because both speak of a cake on that Friday." |
| G8 | "Who is here? Light the first pane." | Pane 1 | "Alma is crossed out. Who paid the rent after 1968?" | "Each proof must cross somebody out. Together they leave one name." | "It is Ambrose. The apron rules out Alma. The rent book rules out Jory, because he paid until 1979." |
| G9 | "Open the tall cupboard." | P2 | "The gear on the door is also on something in the office." | "The tags 1, 2 and 3 give the order. The clocks give the numbers." | "4, 9, 2, because the clocks show four, nine and two." |
| G10 | "Find the voice in the back room." | W1 | "Stand in the back room and turn the dial." | "A voice has gaps in its line. The torn ends of the two pieces fit." | "The pieces are at 34 and 71. 'They all left' comes first, because its end fits." |
| G11 | "Ask the ghost about one thing." | W2 | "One thing in this room was used every day at a door." | "Put a card into the radio and ask: Whose is this?" | "Ask about the sign, because the ghost holds it." |
| G12 | "Is the ghost right about that day?" | F3 | "Lay the voice on the table. What was written on that day?" | "CONFLICT means: these cannot both be true." | "The voice and the lost line: CONFLICT, because the day was written down, not forgotten." |
| G13 | "Why did nobody say goodbye?" | Pane 2 | "Where was the ghost at five?" | "One proof must cross out 'forgot'. The other must cross out 'hid'." | "They kept a surprise secret. The lost line rules out 'forgot'. The answer about the sign rules out 'hid'." |
| G14 | "Look behind the stairs door." | V2 | "Look at the third stair." | "Hold the violet light still, also on the wall." | "The old pencil is on the wall beside the third stair." |
| G15 | "What does the ghost need?" | Pane 3 | "Who sat on the stairs, and what did the ghost want?" | "One proof must show that somebody came back. The other must show that the ghost wanted it." | "To learn that they came back. The stairs prove it. The voice shows that the ghost wanted a goodbye." |
| G16 | "Give the truth to Ambrose." | Farewell | See 1.19 | | |

## 1.19 The Farewell

**Scene:** R2, the back room. Ambrose stands half behind the coat stand, which has moved into this room by itself. Nora: "I see. You brought your own hiding place."

**1. Call.** The player sets three things. Each one gives a soft sound.

| Thing | Right | Wrong try |
|---|---|---|
| The lamp from the office | On the round table, on | "He cannot see us there." |
| The sign in the stairs door | Taken down | "While it hangs there, he is still on his break." |
| Day book | Open on the table | "He needs to see the page." |

**2 and 3. Listen and answer**

| | Belief 1 | Belief 2 |
|---|---|---|
| Ambrose says | "They forgot my last day." | "I was not important to anybody." |
| Right card | **V1** (F2 and F3 are also accepted and open V1) | **V2** |
| What the player does | Moves the violet light over the empty line. The words appear, and he reads them. | Holds the violet light on a photo of the stair. The pencil line appears. |
| Ambrose answers | "Cake at six. Not a word... Oh. That is why they looked at the floor." | "They sat on the stairs. Because of my sign. Oh dear." |
| Wrong: M1, M3, F1 | "Yes, I miss it. But that is not what hurts." | the same |
| Wrong: C3 | "Jory liked cake. That is not about me." | "A cake. Yes. But I heard nobody." |
| Wrong: C2, M4 | "That is Jory's. He was always kind to paper." | the same |
| Wrong: V1 / V2 (the other one) | V2: "Somebody sat there? But did they know what day it was?" | V1: "They planned it. But nobody came to my chair." |
| Wrong: W1, W2 | "I know what I said, Miss." | the same |
| Wrong: all others | "I do not see how that helps. Sorry." | the same |
| Hint 1 / 2 / 3 | "Something was written on that day." / "Show him that they knew." / "The lost line, because it says: last day." | "Somebody waited near him." / "Show him that they came back." / "The third stair, because they waited there." |

After belief 2 Nora says: "They thought you would run away." Ambrose: "I would have."

**4. Choice:** none in the tutorial (02, section 12.2, line 14: two beliefs only. The choice starts in story case 1).

**5. Let go.** The player puts the candle stub (I4) into Cora's small cake and lights it with one slow upward drag. Ambrose steps out from behind the coat stand. For the first time we see all of him. He bows. The coat stand stays where it is.

**Last words**
> "That was a very long five minutes."
> "Please tell Jory: I looked after his lamp."

The mint light becomes warm. The sleeve bands are the last thing to fade. The room is brighter. The needle on lamp and sign falls to 0. Nora: "Silence is also an answer."

**Explained here:** the lamp was Jory's. He lent it to Ambrose, because the clerk had bad light. So J.P. was a true clue, but it did not name the ghost.

**Three pictures of the ghost:** "lost" (half behind the stand), "upset" (hands at the collar), "at peace" (bows, in front of the stand).

## 1.20 Results, letter, keepsake

- **Stamp:** "Case closed." No seals in the tutorial.
- **Results text:** "Ambrose Tilley did not hear a goodbye. It sat on the stairs and waited for him."
- **Keepsake line:** "His sign. 'Back in 5 minutes.' It was thirty-seven years."
- **Register of names:** "Ambrose Tilley, 1897–1968. 'That was a very long five minutes.'"
- **Thank-you note from Cora**, Wednesday 5 October 2005:

> "Dear Miss Quill, last night your lamp stayed off. I asked the baker's daughter. She remembers that Friday. On Monday two people brought back her plate. They said: 'Nobody ate it. But we let the candle burn to the end.' The rent is due on Friday. Cora Lamb"

- **Seeds for the big story:** on the first handbook page is a note in Alma's hand: "Two to six beats. Never more. I do not know why." Nora's pencil taps seven times while she reads. Seven dots appear at the edge of the picture. Nobody speaks about it.
- **Gift:** the first simple decoration (a paper lampshade) costs nothing.

## 1.21 Handbook pages that open in this case

| Page | Text (Alma's voice) |
|---|---|
| House hum | "Even teeth: house electricity. It has no feelings. I checked." |
| Longing | "Round hills: it misses the thing. Like breathing, but older." |
| Beats | "Count the hills in one group. One ghost, one number, always." |
| Silence | "A thing that was used every day and is silent crosses its owner out. A pulse crosses nobody out." |
| Fresh and old | "Bright is new. Pale is old. Pale needs patience. So do I." |
| Voice | "A ghost tells you what it believes. It never lies. It can be wrong about one thing." |
| Table | "MATCH: these fit together. CONFLICT: these cannot both be true. Only different is not a conflict." |

## 1.22 Teaching script

"Help" = with help. "Alone" = the player does it without help. This follows 02, sections 2 and 12.2.

| Time | Step in 12.2 | What happens | New idea | Help / alone |
|---|---|---|---|---|
| 0:15 | - | Picture 1: "Wrenfold, on a Monday evening. One window is lit." / "Nobody lives there." | - | - |
| 0:25 | - | Picture 2: "Nora Quill rented the office this morning. It was very cheap." | - | - |
| 0:35 | 1 | Goal G1. Only the lamp can be tapped. | Tap, goal line | Help |
| 0:45 | 1 | The lamp goes off and on by itself. | - | - |
| 1:00 | 2 | G2. Desk, K1. The letter C0 opens first, then the drawer. | Close-up, Back | Help |
| 1:20 | 2 | The brass key flies into the bag. The case opens. | Pick up, use | Help. **Alone** later: steel key, violet box |
| 1:50 | 3 | G3. Wand on the lamp. The handbook opens on "House hum". | Needle, hum | Help |
| 2:40 | 3 | G4. Switch off, measure again. | Remove the false source | Help |
| 3:20 | 4 | "What shape is this?" Two pictures: Hum or Longing. | Read a strip | Help (2 choices). **Alone** at the sign |
| 3:35 | - | Mint light behind the coat stand. The door H8 opens. | - | - |
| 3:50 | 5 | G5. The map button appears. One line: "An open eye means: something is left." | Door, map marks | Help |
| 4:10 | 6 | R2. Eight things. | Free search | **Alone** |
| 5:00 | 6 | Sign, apron and cap can be measured. The page "Silence" opens at the first zero. | Zero | Help (one page) |
| 6:00 | 7 | G6. P1. "How it works" opens once. | Puzzle buttons | Help |
| 7:00 | 8 | G7. Teapot, steel key, violet box, day book. One line: "There is something under it. Keep the light still." | Fresh and old layer | Help. **Alone** on the stairs |
| 8:30 | 9 | The table opens. M1 already lies on it. The player adds M3 and chooses MATCH. | Table, MATCH | Help. **Alone** with F2 |
| 9:30 | 10 | G8. Pane 1. M2 is already in place. | Two proofs, crossing out | Help. **Alone** in panes 2 and 3 |
| 11:00 | - | G9. P2. | Clue in another room | **Alone** |
| 12:00 | 11 | G10. Two pieces. Arrows at the dial. Then G11: one question. | Voice, asking | Help |
| 13:30 | 12 | G12. CONFLICT. **No help.** | CONFLICT | **Alone** |
| 14:30 | 13 | G13. Pane 2. The hint button glows once. | - | **Alone** |
| 15:30 | 13 | G14, G15. The stairs, V2, pane 3. | All together | **Alone** |
| 17:00 | 14 | G16. The Farewell. | Giving the truth | Very clear words |
| 19:00 | 15 | Results, office, keepsake, gift. | Office | Help |

**Limit:** CONFLICT is used only once in the tutorial, because the design gives it no help on purpose. Story case 1 uses it again.

## 1.23 What I could not do fully
1. **UV line changed.** 05 has: "A.'s last day. Cake at six. Do not tell him, or he will hide." The word "him" crosses out Alma before pane 1 and joins the ghost with the event (CR1, CR4). I wrote: "Not a word, or A. will hide."
2. **CR1 is close.** V1 still has the first letter of the ghost. The letter fits two of three people, so I count it as a planned false lead (L8). The director should confirm.
3. **All pairs of pane 1 contain M2,** and all pairs of pane 3 contain V2. W2 is in all pairs of pane 2. 02, section 7.6 allows this, because the pane opens only when the card is found.
4. **The zero reading** is a chapter 1 skill in 02, section 6.6. But 05 and 02, section 12.2 need the silent apron in the tutorial. So it is shown here with full help, and used alone in story case 1.

---

# Part 2. Story case 1: "The Soup Prize"

## 2.1 Case sheet

| Field | Value |
|---|---|
| id | `case_01_soup_prize` |
| Kind | story, chapter 1 |
| Place | Kettle Lane: the Lane Kitchen, No. 5, No. 6, and the records room |
| Today | Evening of Wednesday 26 October 2005 |
| Length label | long (30+ min) |
| Ghost | Berta Crumm, 1876–1934, cook, loud and proud. 58 years old when she died. |
| Shape sign | A tall cook's cap and rolled sleeves |
| Beats | 5, shown on every strip |
| Knot / gap | Unfinished work / G2, it saw only one half of the event |
| Case shapes | Whose ghost? (pane 1) and The order of an evening (panes 2 and 3) |
| Mood | Comic, proud |
| Main tools | Meter, light, radio |
| Asking opens | After pane 1. Listening is possible from the start. New question: "What happened?" |
| New skills | Promise, Fear, counting beats, a zero as proof (alone), comparing hands |
| Keepsake | Wooden spoon with a prize ribbon |
| Size | 6 rooms, 11 close-ups, 7 items, 22 cards (2 optional), 6 puzzles from 5 families, 8 findings (1 optional), 3 panes, 3 beliefs |

**The client:** Hanna Quist (from the name list in 05, *not searched*), the new cook. She appears once.

**The call (4 screens)**
> 1. "Miss Quill? Hanna Quist. I am opening the old Lane Kitchen again."
> 2. "I can fry. I can bake. But when I cook SOUP, the pots jump."
> 3. "Not a little. Yesterday a lid went past my ear."
> 4. "I have sent you a letter. Please bring your tools. And a hat."

## 2.2 Truth sheet (never shown to the player)

**What happened on Saturday 10 November 1934**
1. At noon Berta starts her onion soup in the Lane Kitchen. She hangs the tin tag with her number, 4, on her copper pot. Rufus Vint has number 2 and makes cabbage soup.
2. At a quarter past six she feels weak. The soup needs one more pinch of salt. She sits down in the store room "for a moment". The door is half open. She sees only the stove.
3. At half past six the call comes: all pots on the table. Rufus sees her in the chair and thinks that she is asleep. He reads the number on her pot, takes both handles and carries it to the judge's table. He puts it on place 4, her place. Then he fetches his own pot.
4. She sees him take it. She dies quietly in the chair before seven. Her heart was weak.
5. At seven the tasting begins. At twenty to eight Oriel Pane reads the result: number 4 is first, number 2 is second. Nobody comes to the front for number 4. Rufus claps the loudest.
6. Oriel and Rufus go to wake her, and find her.

**What the ghost saw:** Rufus read her number, looked round, and carried her pot away.
**What it did not see:** the table, the tasting, the result.
**The one wrong belief:** "Rufus won first prize with my soup."
**Everything else it says is true.** The detail that makes her most angry ("he READ my number") is the best proof for Rufus.

**Afterwards:** the pot went into a crate. The prize spoon and the tag went to her daughter Sylvie at No. 5. Sylvie never told visitors, because she thought that everybody knew. Rufus told nobody that he had carried the pot. This stays open for the cold file of No. 6.

**Key events for CR1:** the carrying of the pot, and the death.

## 2.3 People

Order in the lantern: Rufus, Oriel, Berta.

| Id | Name | Role | Picture | Facts, and the card that shows each fact |
|---|---|---|---|---|
| `rufus` | Rufus Vint, 1879–1951 | Greengrocer, cooks for the prize | Silhouette: flat cap, crate | Worked in the kitchen every morning (C1). Line across his thumb (V2). Carried the copper pot (F1). Second prize (C6). |
| `oriel` | Oriel Pane (*dates not fixed in 05*) | Judge | Silhouette: tall, holds a spoon | Owned the ladle (M1). Wrote a letter two days later (C3). |
| `berta` | Berta Crumm, 1876–1934 | Cook | Silhouette: tall cap | Owned the copper pot (C2). Number 4 (V4). |
| `sylvie` | Sylvie Crumm, 1903–1985 | Berta's daughter | Old photo, from behind | Kept the spoon (V5). Not an answer. |
| `hanna` | Hanna Quist | Client | Voice | Not an answer |

The years of birth and death are **not shown** before pane 1.

## 2.4 Rooms

| Id | Room | Opens | Ways | Circuit |
|---|---|---|---|---|
| R1 | Lane Kitchen (special room) | Start | R2, R3 | `hood` and `cold`, see P1 |
| R2 | Store room | After F1, the first finding. Before that a shelf of jumping pots blocks the swing door. Nora: "Not now. The pots are in a mood." | R1 | none |
| R3 | Dining room | Same as R2 | R1 | none |
| R4 | No. 5: Sylvie's kitchen | Pane 1 lit | Map | none |
| R5 | No. 6: the shop of the Vints | Pane 1 lit | Map | none |
| R6 | Records room | Pane 2 lit | Map | none |

**Law 6 in this case.** The ghost is in the Lane Kitchen. It cannot reach No. 5, No. 6 or the records room. If the player measures there, no card is made, and Nora says: "Silent here. Of course. The ghost is in the Lane Kitchen, not in this house." The handbook page "Silence" gets this line. So a zero at No. 5 can never clear Berta by mistake.

## 2.5 Hotspots

Positions are for the artist to choose. All areas follow 02, section 4.3. If one room has more than one thing at the wall, keep 150 px between the areas.

### R1 Lane Kitchen (8)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H1 | Copper pot on the stove | Container | Opens K1. The pot jumps once. | C2, V1 | Start |
| H2 | Ladle on the wall | Story thing | "A long ladle. O. PANE is on the handle." | Source M1 | Start |
| H3 | Empty pot hook | Story thing | "An iron hook above the stove. Something heavy hung here." | Source M2 | Start |
| H4 | Oven bench | Story thing | "A bench beside the oven. Wide enough for two. It is warm." | Source M4 | Start |
| H5 | Delivery door with an apron | Container | Opens K2 | C1, V2, source M3 | Start |
| H6 | Fuse board | Machine | Opens K3 | P1 | Start |
| H7 | Key nail | Item | "Four old keys on one ring. No labels. How can people live like this?" | I1 | Start |
| H8 | Sink | Item | "A clean cloth. Slightly wet." | I2 | Start |

### R2 Store room (7)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H9 | Old chair | Story thing | "From this chair you see one thing: the stove. Not the dining room." | People page: note on the view | Always |
| H10 | High shelf | Item | "Jars, string, and one good fuse." | I3 | Always |
| H11 | Pot lids | Item | "One copper lid. It has the same shine as the pot." | I4 | Always |
| H12 | Salt box | Item | "Salt. Still dry. A good box." | I5 | Always |
| H13 | Locked cupboard | Lock | Opens K4 | P2, then C3 | Always |
| H14 | Swing door | Story thing | "It never closes fully. It stops half open." | - | Always |
| H15 | Small window | Story thing | "The yard. A cat looks in, and does not approve." | - | Always |

### R3 Dining room (6)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H16 | Judge's table | Container | Opens K5 | V3 | Always |
| H17 | Judge's chair | Story thing | "High legs, so that the judge can see into every pot." | - | Always |
| H18 | Stack of bowls | Story thing | "Forty bowls. They ring a little when I walk." | - | Always |
| H19 | Hat rack | Story thing | "Thirty hooks. Soup was important here." | - | Always |
| H20 | Notice frame | Story thing | "Soup Prize every November, 1927 to 1938. One pot, one number, one judge." | People page: note on the rules | Always |
| H21 | Front window | Story thing | "Kettle Lane. The whole lane can see who eats what." | - | Always |

### R4 No. 5, kitchen (6)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H22 | Flour tin | Item | "No flour. Eight pieces of one letter. All of them were kept." | I6 | Always |
| H23 | Kitchen table | Machine | Opens K6 | P3, then C4 | With I6 |
| H24 | Tin tag on a nail | Container | Opens K7: "A tin tag with a 4. Somebody polished it for years." | V4 | Always |
| H25 | Recipe box | Lock | Opens K8. Before C7: "Three wheels. A label: FIRST THE PAGE. THEN HER NUMBER." | P6, then I7 and V5 | P6 opens with C7 |
| H26 | Tile stove | Story thing | "Every chair in this kitchen looks at the stove." | - | Always |
| H27 | Photo of Sylvie | Story thing | "Sylvie Crumm. Eighty-one years in one house. She waves at the stove." | - | Always |

### R5 No. 6, shop (6)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H28 | Cash drawer | Lock | Opens K9 | P4, then C6 | Always |
| H29 | Planting calendar | Story thing | "Months in the ground. Leek: 8. Carrot: 4. Onion: 6. Potato: 5." | Clue P4 | Always |
| H30 | Account book | Story thing | "Every cabbage since 1910. In pencil." | C5 | Always |
| H31 | Dark photograph | Container | Opens K11. Without I2: "Smoke on the glass. It needs a cloth." | C9 (optional) | Always |
| H32 | Shop scales | Story thing | "They are two grams wrong. In favour of the customer." | - | Always |
| H33 | Rose boxes | Story thing | "Roses in cabbage boxes. Not everything here was a vegetable." | - | Always |

### R6 Records room (6)

| H | Name | Kind | A tap says | Gives | Active when |
|---|---|---|---|---|---|
| H34 | Box of announcement cards | Machine | Opens K10. Osric's note: "I dropped them. Please put the evening in order. O.D." | P5 | Always |
| H35 | Prize book | Lock with a rule | Before P5: a note from Osric: "First the cards, please. Then the book." After: C7. | C7, C8 (optional) | After P5 |
| H36 | Osric's chair | Story thing | "A cushion, a blanket and a bell. The bell says: Ring softly." | - | Always |
| H37 | Shelf four | Story thing | "1931. Wet year. It still smells of river." | - | Always |
| H38 | Stove | Story thing | "Small, warm, and far away from the paper. Good." | - | Always |
| H39 | Cellar window | Story thing | "You see only feet. Wrenfold has honest shoes." | - | Always |

### Close-up views (11)

| K | Name | From | Things inside |
|---|---|---|---|
| K1 | Copper pot | H1 | Base with the name, three feet, two handles (trace place V1) |
| K2 | Delivery apron | H5 | Name, pocket with slips, front of the pocket (trace place V2) |
| K3 | Fuse board | H6 | P1 |
| K4 | Cupboard lock | H13 | P2, inside: C3 |
| K5 | Judge's table | H16 | Table top with six places (trace place V3) |
| K6 | Torn letter | H23 | P3 |
| K7 | Tin tag | H24 | Front: 4. Back (trace place V4) |
| K8 | Recipe box | H25 | P6, inside: I7 with ribbon (trace place V5) |
| K9 | Cash drawer | H28 | P4, inside: C6 |
| K10 | Announcement cards | H34 | P5 |
| K11 | Dark photograph | H31 | C9 |

UV places in the case: 5 (the limit in 02, section 17.1).

## 2.6 Items (7)

| I | Name | Found | Examine | Used at | Leaves the bag |
|---|---|---|---|---|---|
| I1 | Ring of four keys | H7 | "Four keys. Each has other teeth." Turned: all four shapes large. | H13 (P2) | After P2 |
| I2 | Damp cloth | H8 | "Clean and damp." | H31 | After use |
| I3 | Fuse | H10 | "One good fuse. The label says: LIGHT." | H6, place D | After use |
| I4 | Copper lid | H11 | "Heavy and round." Turned: inside somebody scratched "NOT YET." | Farewell | After the Farewell |
| I5 | Salt box | H12 | "Salt." | Farewell | After the Farewell |
| I6 | Eight pieces of a letter | H22 | "Torn once, in anger. Then kept, not in anger." | H23 (P3) | After P3 |
| I7 | Wooden spoon with a ribbon | P6 | "A cook's spoon with a pale ribbon." Turned: B.C. is burned into the wood. | V5, Farewell | Goes to the keepsake shelf |

Hidden by turning: I4 and I7. No combinations. At most 6 items are carried at once.
**Wrong use:** I1 on H25: "This box has wheels, no keyhole." I3 on H28: "That is a lock, not a lamp." I2 on H1: "First I look at the hands. Then I clean." I2 on H16: "Not the table! There may be traces." I5 on H1 before the Farewell: "I will not add salt to another cook's pot. Not yet."

**P1 and the fuse:** the player can look at the fuse board from the start, but the fuse is in R2. F1 opens R2. F1 needs only things in R1, so there is no dead end.

## 2.7 Cards (22)

| Card | Name | Kind of proof | Exact text | Day and hour | Place, group | Names ghost / tells event | Job |
|---|---|---|---|---|---|---|---|
| C0 | Hanna's letter | Paper | "Monday 24 October 2005. Dear Miss Quill, three people were here on Soup Prize day, Saturday 10 November 1934: Rufus Vint, greengrocer. Oriel Pane, judge. Berta Crumm, cook. One of them died quietly in the store room, between six and eight in the evening. Nobody remembers who. Hanna Quist" | 10 Nov 1934, 6–8 in the evening | Call, group 1 | No / yes | The known facts |
| C1 | Delivery apron | Paper and things | "R. VINT is sewn on it. The pocket holds delivery slips for every working day of autumn 1934." | Autumn 1934 | K2, group 1 | No / no | Gives M3 its meaning |
| C2 | Copper pot | Paper and things | "Soup pot. The base says B. CRUMM. One of its three feet is bent outwards. It was in a crate, nailed shut since November 1934." | Nov 1934 | K1, group 1 | Yes / no | F5. Opens W2. |
| C3 | Letter from the judge | Paper | "Monday 12 November 1934. To the Lane Kitchen. My ladle is still on your wall. Please send it back. Oriel Pane" | 12 Nov 1934 | P2, group 2 | No / no | Pane 1, F4 |
| C4 | Torn letter | Paper | "Thursday 8 November 1934. Berta! This year your soup will never reach the judge. I promise. Rufus Vint" | 8 Nov 1934 | P3, group 3 | Yes / no | Points to pane 2 c. Goodbye. |
| C5 | Account page | Paper | "Monday 3 October 1932. Two copper pots, same maker, same size. One for B. Crumm. One for me. R.V." | 3 Oct 1932 | H30, group 3 | Yes / no | Points to pane 2 d |
| C6 | Certificate | Paper | "Soup Prize, Saturday 10 November 1934. SECOND PRIZE: number 2, cabbage soup. R. Vint." | 10 Nov 1934 | P4, group 3 | No / no | F6 |
| C7 | Prize book, page 38 | Paper | "Page 38. Saturday 10 November 1934, twenty to eight in the evening. First prize: number 4. Nobody came to the front. Loudest applause: R. Vint." | 10 Nov 1934, 7.40 in the evening | P5, group 4 | No / no | F8. Opens P6. Goodbye. |
| C8 | Prize book, page 39 (optional) | Paper | "Page 39. Saturday 9 November 1935. Number 2, R. Vint: no soup this year. He only brought a bowl." | 9 Nov 1935 | H35, group 4 | No / no | Kind truth |
| C9 | Dark photograph (optional) | Paper and things | "Judge's table, 9 November 1935. Five pots. On place 4 stands an empty bowl with a clean spoon." | 9 Nov 1935 | K11, group 3 | No / no | Kind truth |
| M1 | Ladle | Meter | "Ladle. O. PANE is on the handle. Height 5. Promise: must finish. 5 beats." | - | H2, group 2 | No / no | Pane 3, F3, F4. Points to Oriel. |
| M2 | Empty pot hook | Meter | "Pot hook. Height 4. Fear: afraid. 5 beats." | - | H3, group 2 | No / no | F3. Points to Rufus and to pane 3 b. |
| M3 | Rufus' everyday apron | Meter | "Silent. Height 0. Rufus Vint wore this every working day." | - | K2, group 1 | No / no | Pane 1: crosses out Rufus |
| M4 | Oven bench | Meter | "Oven bench. Height 3. Promise: must finish. 7 beats." | - | H4, group 1 | No / no | The linking mystery |
| V1 | Pot handles | Light | "Old layer: small hands on both handles. On top: two broad hands, with a line across each thumb." | - | K1, group 1 | No / part | F1. Points to Rufus. |
| V2 | Apron pocket | Light | "Pocket of the R. VINT apron. A broad thumb mark, worn in, with a line across it." | - | K2, group 1 | No / no | F1 |
| V3 | Judge's table | Light | "Washed chalk: '10 Nov. 1934' and six numbers. On place 4: a ring of three feet. One foot is bent outwards." | 10 Nov 1934 | K5, group 2 | No / part | F5, F7, pane 2 |
| V4 | Tag number 4 | Light | "Back of the tin tag. Lost ink: '4. B. Crumm. Onion soup. Hands off the lid!'" | - | K7, group 3 | Yes / no | F7, F8 |
| V5 | Ribbon | Light | "Pale ribbon on the spoon with B.C. Lost print: 'SOUP PRIZE 1934. FIRST.'" | 1934 | K8, group 4 | Yes / no | Pane 3, goodbye |
| W1 | Voice in the store room | Radio | "The ghost believes: ...since noon I stirred my onion soup... one more pinch of salt... I only sat down for a moment..." | From noon | R2, group 2 | No / part | Pane 1: crosses out Oriel. Goodbye. |
| W2 | Asked about the pot | Radio | "The ghost believes: ...Rufus READ my number... he carried my pot away... he won first prize with MY soup..." | That evening | Asking, group 3 | Yes / yes | F6, pane 2 |
| W3 | Asked about the ladle | Radio | "The ghost believes: ...it needed salt... I was not finished... one more time, and properly..." | That evening | Asking, group 3 | No / no | Points to pane 3 c. Goodbye. |

*W2 names Rufus and "my pot", so the player knows the ghost. It can only be heard after pane 1.*

**Replaced view:** the first strip of the ladle, with hum, becomes the back of M1.

**Groups (CR11):** group 1 has 7 cards (C0, C1, C2, M3, M4, V1, V2). Then F1. Group 2 has 5 (M1, M2, C3, V3, W1), with P1 and P2 inside. Then pane 1. Group 3 has 7, with the optional photo (C4, C5, C6, C9, V4, W2, W3). Then F6 and pane 2. Group 4 has 3 (C7, C8, V5). M1 and M2 cannot be read before P1, because the hum covers them.

## 2.8 Meter sources

| Source | Height | Feeling | Beats | Hum | Changes when |
|---|---|---|---|---|---|
| H2 ladle | 5 | Promise | 5 | `hood`: teeth over the strip. The shape cannot be read. | After P1: clean strip |
| H3 pot hook | 4 | Fear | 5 | `hood`: same | After P1: clean strip |
| H1 pot | Rises to 3, but the highest place is the hook above it. No card. Nora: "It climbs. Higher. The hook!" | - | - | `hood` | - |
| H5 apron | 0 | - | - | none | - |
| H4 oven bench | 3 | Promise | **7** | none | After the goodbye: **0** (board card B1) |
| R2 chair | 0, no card. "Silent. It was only a place to sit." | - | - | none | - |
| Everything else in R1–R3 | 0, no card | - | - | - | - |
| R4, R5, R6 | 0, no card, with the law 6 line (2.4) | - | - | - | - |

**Counting beats.** The strip of the ladle prints first. The game asks: "Count one group." The player taps the number 2 to 7. A wrong number is not refused. If it matters later, Nora says: "Let me look at this strip again."

## 2.9 UV traces

| Trace | Fresh layer | Old layer (hold 2 seconds) | Frame |
|---|---|---|---|
| V1 | Hanna's own quick hand on **one** handle | Small hands below, broad hands on top, both handles | Both handles |
| V2 | None | One broad thumb, line across it | Pocket edge |
| V3 | A wipe from a wet cloth, last week | Chalk and ring | Place 4 and the date |
| V4 | Fingertips of somebody who polished the front | Ink on the back | Whole back |
| V5 | None | Print on the ribbon | Whole ribbon |

**Compare view (new skill):** V1 and V2 open side by side. The player slides one thumb over the other and turns it. When the two lines meet, the button "Same hand" lights up. The handbook opens once.

## 2.10 Radio

**Voice W1** is in R2 (clear) and in R1 (weak, the same pieces, only two thirds of the letters). R3 has fuzz.

| Piece | Dial | Text | Wave ends (left / right) |
|---|---|---|---|
| W1-a | 22 | "...since noon I stirred my onion soup..." | flat / one step |
| W1-b | 58 | "...one more pinch of salt..." | one step / two points |
| W1-c | 83 | "...I only sat down for a moment..." | two points / flat |

Order: a, b, c. Background: a pot lid that rattles, three times, shown as three small lids.

**Answers.** Cards marked * give a radio card.

| Card in the slot | "Whose is this?" | "What happened?" |
|---|---|---|
| **C2 pot, V1 handles** | "...MINE... thirty years of soup..." | **W2*** |
| **M1 ladle** | "...the judge's... I borrowed it... it must go back..." | **W3*** |
| M2 hook | "...my hook... look at it... empty..." | "...he took the pot, and the hook was empty..." |
| C1, M3, V2 apron | "...his... it smells of cabbage..." | "...he hung it there every morning... and sang..." |
| V3 table | "...the judge's table... I cannot see it from here..." | "...I never saw this..." |
| C3 letter | "...the judge writes nicely..." | "...I never saw this..." |
| C4 torn letter | "...his rude letter... I tore it..." | "...every year he wrote it... every year I tore it..." |
| C5 account page | "...his pot has straight feet... mine has character..." | "...he bought two... he said it was cheaper..." |
| C6 certificate | "...cabbage..." | "...I never saw this..." |
| V4 tag | "...four. My number..." | "...I hung it on the pot myself..." |
| C7, C8, C9, V5 | "...I never saw this..." | "...I never saw this..." |
| C0, W1, W2, W3 | "...I know what I said..." | "...I have told you..." |

## 2.11 Cover test

| Reading | It says | A careless player thinks | Compare with |
|---|---|---|---|
| M1 | The ghost must finish something with this ladle | "O. PANE. So it is the judge." | C3, W1 |
| M2 | The ghost was afraid at this hook | "A thief is afraid. So it is Rufus." | M1 (stronger), M3 |
| M3 | Rufus is not the ghost | "Nothing here" | C1 |
| M4 | Somebody else is here | "A third strong strip of our ghost" | M1, M2: 5 beats, not 7 |
| V1 | A second person carried the pot last | "The thief!" | V2, V3 |
| V2 | What Rufus' thumb looks like | "Only dirt" | V1 |
| V3 | A pot with a bent foot stood on place 4 | "Six pots. So what?" | C2, V4 |
| V4 | Number 4 was Berta | Sees only a tin tag | V3, C7 |
| V5 | Berta's spoon got the first prize | "A ribbon for taking part" | C7 |
| W1 | The ghost cooked that day | "The judge tasted soup, so it needs salt" | C3 |
| W2 | What the ghost saw, and one wrong idea | Writes down "He won" as a fact | C6 |
| W3 | The ghost thinks it is not finished | "It wants to cook again" | V5, C7 |

12 of 12 pass.

## 2.12 Puzzles (6, from 5 families)

| P | Family, difficulty | Layout and start | Solution | Clue | How it works | Gives |
|---|---|---|---|---|---|---|
| **P1 Fuse board** (K3) | 5 Circuits, medium | Four switches. A feeds light and hood. B feeds light and cold store. C feeds hood and cold store. D feeds only the light, but its fuse is missing. A thing runs if at least one of its switches is on. Start: A, B and C on, D off. Goal on the board: "Light on. Hood off. Cold store off." | Fuse I3 in D. **A off, B off, C off, D on.** It is the only solution: hood off needs A and C off, cold store off needs B and C off, so only D can give light. | The lines are painted on the board. Label on the fuse: LIGHT. | "A switch can feed two things. A thing stops when all its switches are off." | Clean strips for M1 and M2 |
| **P2 Which key?** (K4) | 9 Compare, easy | Wax on the lock shows a mark: three teeth, the middle one short. Keys: 1 = two teeth. 2 = three teeth, middle short. 3 = three equal teeth. 4 = three teeth, last short. | **Key 2** | The wax mark. It is in the lock. | "Slide a key over the mark. The right key covers it." | C3 |
| **P3 Torn letter** (K6) | 4 Torn things, medium | 8 pieces, 4 wide and 2 high: 1 2 3 4 / 5 6 7 8. Start order: 6, 3, 8, 1, 5, 2, 7, 4. Turned: 3 and 5 by 90°, 8 by 180°. | 1 2 3 4 / 5 6 7 8, upright | The back has one drawing of a cabbage with a crown | "Drag a piece. Tap it to turn it. Turn all to see the back." | C4 |
| **P4 Cash drawer** (K9) | 1 Number lock, medium | 3 wheels, 0–9, start 0 0 0. On the drawer are three small pictures: leek, carrot, onion. | **8 4 6** | The planting calendar (H29) has the same three pictures and one more, the potato. | "Turn each wheel to its number." | C6 |
| **P5 The order of the evening** (K10) | 3 Put in order, medium (early, easy form) | Five cards, start order: D, B, E, A, C. No clock times are on them. | **A B C D E** | The cards themselves, below | "Drag the cards onto the line, first to last." | Opens the prize book |
| **P6 Recipe box** (K8) | 1 Number lock, medium: two clues | 3 wheels, start 0 0 0. Label: "FIRST THE PAGE. THEN HER NUMBER." | **3 8 4** | C7 gives page 38. V4 or C7 gives number 4. | "Turn each wheel. You need two facts." | I7, trace V5 |

**The five cards of P5** (the judge's assistant read them out loud)
- A: "Cooks, take your numbers. The stoves are still cold."
- B: "All pots on the table, please. The tasting has not begun."
- C: "The judge is tasting now. Quiet, please. Also you, Rufus."
- D: "The judge has put down the spoon and will read the result."
- E: "The judge has gone home. Who washes the pots?"

Reason for each order step: cold stoves come first. Pots are ready before the tasting. The spoon is put down after the tasting. Going home is last.

**Why these locks exist:** Rufus could never remember numbers, so he used vegetables. Sylvie hid the spoon behind the two numbers that only the family cared about.

## 2.13 Findings (8, one optional)

| F | Accepted pairs | Stamp | Text | What it does |
|---|---|---|---|---|
| F1 | V1 + V2 | MATCH | "Rufus Vint was the last person to carry this pot." | Opens R2 and R3. Needed for pane 2. Goodbye. |
| F3 | M1 + M2 | MATCH | "One ghost, 5 beats. 'Must finish' is stronger than 'afraid'." | Pane 3. The bench is not this ghost. |
| F4 | C3 + M1 | MATCH | "Oriel lent this ladle, and asked for it back on Monday." | Pane 1 |
| F5 | C2 + V3 | MATCH | "The bent pot stood on place 4, in front of the judge." | Pane 2 |
| F6 | W2 + C6 | **CONFLICT only** | "Rufus did not win first prize. His cabbage soup came second." | Needed for pane 2. All lids jump at once, then silence. |
| F7 | F5 + V4, or V3 + V4 | MATCH | "The pot was judged under its owner's number." | Pane 2, goodbye |
| F8 | C7 + V4, or C7 + F7 | MATCH | "Number 4 won first prize. Number 4 was Berta Crumm." | Pane 3, goodbye |
| FK (optional) | C8 + C9 | MATCH | "In 1935 Rufus did not cook. He set a bowl for number 4." | Kind truth, seal Kind Heart |

*There is no F2. The number is free on purpose, so that M3 needs no finding.*

**Listed replies for other pairs**

| Pair | Reply |
|---|---|
| C1 + M3 | "Worn every day, and silent. The strip already says so." |
| C1 + V1 | "R. Vint and a broad hand. Maybe. Look for a mark of the same hand." |
| C1 + V2, C6 + C1, C5 + C6 | "Yes, all of this is Rufus. I knew that already." |
| C2 + M2 | "The pot and its hook. Yes. But that a ghost is afraid for a pot does not say who it is." |
| C2 + V1 | "The base says whose pot it was. The handles say who carried it last." |
| M3 + M1 or M2 | "One is silent and one speaks. Only different is not a conflict." |
| M4 + M1, M4 + M2, M4 + F3 | "Seven beats here. Five there. This is somebody else. I will keep it for later." |
| M1 + W1, W1 + W3, M1 + W3 | "Salt, ladle, soup. Yes, that fits." |
| C3 + M3 | "This is more than a note. Take these two to the lantern." |
| M3 + W1, M3 + F4 | "This is more than a note. Take these two to the lantern." |
| **C4 + W2** (seems to fit) | "He wrote it, and then he took the pot. It looks bad. But where did the pot go?" |
| **C4 + V1 or F1** (seems to fit) | "A promise and two hands. That is not yet a crime. Follow the pot." |
| **C4 + V3 or F5** | "He promised it would never reach the judge. It did. Take the table to the lantern." |
| C5 + C2 | "Two pots from one maker. Only one of them has a bent foot." |
| W2 + F1, W2 + V1 | "Yes. He carried it. The ghost saw that correctly." |
| W2 + V4 | "He read the number 4. Yes, that fits." |
| W2 + V3, W2 + F5 | "He took it, and it stood on place 4. Whose place was that?" |
| W2 + F7, F6 + V3, F6 + F5, F6 + F7 | "This is more than a note. Take these two to the lantern." |
| **W2 + C7 or V5 or F8** | "The ghost is wrong about the prize. You have found that already." |
| C6 + C7 | "First: number 4. Second: number 2. Good. Now, who was number 4?" |
| C6 + V3 | "Number 2 and number 4. Two pots, two places." |
| V5 + C7, V5 + F8, V5 + V4 | "The same prize. I knew that already." |
| V5 + M1, V5 + F3, F8 + M1, F8 + F3 | "This is more than a note. Take these two to the lantern." |
| C9 + V3 | "The same table, one year later. Look at place 4." |
| C9 + C6, C8 + C6 | "One year he is second. The next year he does not cook. Why?" |
| All other pairs | A standard "no link" line |

## 2.14 The lantern

### Pane 1: "Who is the ghost?"

Opens when: M1, M2 and M3 are printed, F1 is found, and C3 or W1 is found.

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| Rufus Vint | wrong | V1 / F1 (the last hand), M2 (afraid) | M3 | "His apron hung here every day. Why is it silent?" |
| Oriel Pane | wrong | M1 (the strongest strip has this name) | C3, F4, W1 | "Two days later Oriel asked for the ladle. In a letter." |
| **Berta Crumm** | **right** | C2, W1 | - | - |

**Valid pairs (3):** M3 + C3, M3 + F4, M3 + W1.

| Card | Crosses out | Reason line if it is the weaker card |
|---|---|---|
| M3 | Rufus | "Rufus is out. And the judge?" |
| C3, F4 | Oriel | "Oriel is out. And Rufus? What about his own things?" |
| W1 | Oriel | "A judge does not stir a soup since noon. But two people cooked." |
| M1 | nobody | "The ghost holds this ladle. Somebody can hold a borrowed thing." |
| M2, F3 | nobody | "Afraid for a pot. The cook could be afraid. So could a thief." |
| M4 | nobody | "Seven beats. That is not the ghost of the ladle." |
| V1, V2, F1 | nobody | "He carried it. That does not say who died." |
| C1 | nobody | "He wore it every day. What does the meter say?" |
| C2 | nobody | "It was Berta's pot. But a pot has no pulse of its own here. Who else cared about it?" |
| V3, F5 | nobody | "The pot was on the table. That does not say who died." |

**When it is lit:** a large woman with a tall cap stands behind the stove. One lid jumps. Nora: "Good evening, Mrs Crumm. I came about the soup."

### Pane 2: "Why did Rufus carry the pot away?"

Opens when: pane 1 is lit, and F1, W2 and F6 are found.

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| a) "To win the prize with a better soup." | wrong | W2 | C6, F6, F7 | "His own cabbage soup came second. Under his own number." |
| **b) "To bring it to the judge for its owner."** | **right** | F1, F7 | - | - |
| c) "To keep a strong rival out of the contest." | wrong | C4, M2 | V3, F5, F7 | "Then why did it stand in front of the judge?" |
| d) "By mistake, because two pots looked alike." | wrong | C5 | W2, F6 | "He read the number first." |

**Valid pairs (4):** F6 + V3, F6 + F5, F6 + F7, W2 + F7. The ghost's words (W2) are in all of them, so W2 is on the main path.

| Card | Crosses out | Reason line |
|---|---|---|
| W2 | d | "No mistake. But do we know where he took it, and under which number?" |
| F6 | a, d | "He did not use it for himself. But did it ever reach the judge?" |
| C6 | a | "He cooked his own soup. But did he know whose pot he took?" |
| V3, F5 | c | "It reached the judge. But why, and for whom?" |
| F7 | a, c | "Her pot, her number. But was it only luck? Did he know which pot it was?" |
| V4 | nobody | "Number 4 was Berta. And where did her pot stand?" |
| C4 | nobody | "He promised something bad. Words are not hands." |
| C5 | nobody | "They looked alike. That does not say that he was mistaken." |
| F1, V1, V2 | nobody | "He carried it. We know that. The question is why." |
| C9 (optional) | nobody | "That is one year later. Keep it. It is worth keeping." |
| All others | nobody | "This does not say what Rufus wanted." |

*After F6 the answers b and c are still possible, so there is a real choice when the pane opens.*

**When it is lit:** Berta's face becomes clear. She looks at the door to the dining room. The records room opens. Nora: "Somebody wrote down who won. Somebody always does."

### Pane 3: "The pots jump. What does the ghost need?"

Opens when: pane 2 is lit, and F8 or V5 is found.

| Answer | | Card for it | Card against it | Line |
|---|---|---|---|---|
| a) "To get back the prize that another cook took." | wrong | W2 | F8, V5 | "Nobody took it. The ribbon went to Berta's kitchen." |
| b) "To know that the copper pot is safe." | wrong | M2 (afraid) | M1, F3 | "The fear is strong. But one strip is stronger. Which feeling is it?" |
| c) "To cook that soup again and win at last." | wrong | W3, M1 (must finish), C0 | F8, V5 | "At last? Look who won in 1934." |
| **d) "To hear how the soup contest really ended."** | **right** | M1, C7 | - | - |

**Valid pairs (4):** F8 + M1, F8 + F3, V5 + M1, V5 + F3. The ladle strip is in all of them.

| Card | Crosses out | Reason line |
|---|---|---|
| F8, V5 | a, c | "Good news. But is news the thing this ghost needs most? Look at the strongest strip." |
| M1, F3 | b | "It must finish something. But what? The soup, or the contest?" |
| M2 | nobody | "It is afraid. But this is not the strongest strip." |
| C7 | nobody | "Number 4 won. Whose number was that?" |
| W3 | nobody | "It feels unfinished. That can be the salt, the pot or the prize." |
| W2 | nobody | "This is the thing that the ghost has wrong." |
| F6, C6 | nobody | "Rufus was second. Then who was first?" |
| All others | nobody | "This does not say what the ghost needs." |

## 2.15 The kind truth

- **Cards:** C9 (behind smoked glass at No. 6, needs the cloth) and C8 (next page of the prize book). **Finding:** FK.
- **What it means:** in 1935 Rufus entered no soup. He left an empty bowl on Berta's place.
- **It is not needed for any answer.** Both cards are marked "optional" with a small heart. They can be found later, from the case file.
- **Extra picture:** the judge's table with five pots and one empty bowl. Somebody has put a small onion beside it.
- **Extra letter** (Hanna, Monday 14 November 2005):

> "Dear Miss Quill, I hung the dark photograph over place 4. Every evening now, one bowl stays there. I do not know who starts it. Yesterday somebody put a cabbage leaf in it. The pots did not mind. Hanna Quist"

## 2.16 The Farewell

**Scene:** R1. The hood is off. Hanna's onion soup is on the stove. Berta stands behind it with folded arms.

**1. Call.** Three things:

| Thing | Right | Wrong try |
|---|---|---|
| Copper pot (H1) | On the stove, with the copper lid I4 | "Without a lid? Do you want to insult me?" |
| Swing door to the store room | Pushed fully open | "Half open. I have seen enough half things." |
| Salt box I5 | Beside the pot | "Something is missing. A cook knows." |

**2 and 3. Listen and answer**

| | Belief 1 | Belief 2 | Belief 3 |
|---|---|---|---|
| Berta says | "Rufus Vint stole my pot." | "Then he won first prize with my soup." | "So I lost my last contest." |
| Right card | **F7** (F5, V3 also accepted) | **C6** (F6 also accepted) | **F8** (C7, V5 also accepted) |
| What the player does | Lights place 4 of the table. The ring appears. Lays the tag 4 beside it. | Unrolls the certificate on the stove shelf. | Opens the prize book on page 38 and ties the ribbon to the spoon. |
| Berta answers | "My foot. My number. He put it on MY place?" | "Second. With cabbage. ...Cabbage!" | "First. ...Say it again, dear. Slowly." |
| Wrong: V1, V2, F1 | "I KNOW he carried it. I was there!" | "Hands do not win prizes." | "What do I care about hands?" |
| Wrong: C4 | "See? He even wrote it down!" | "That letter came every year." | "I tore that. I would tear it again." |
| Wrong: C5 | "Two pots. And he took the good one." | "Same pot. Not the same cook." | "This is about shopping." |
| Wrong: M1, M2, F3 | "Of course I am upset. Look closer." | the same | "Yes, it is not finished. That is what I am saying." |
| Wrong: C6 (1, 3) / F7 (2, 3) / F8 (1, 2) | "A paper about him. Where was my POT?" | F7: "On my place. Good. And then?" F8: "Wait. First tell me about HIM." | C6: "So he lost, too. That does not help me." F7: "It stood there. And what did the judge say?" |
| Wrong: W1, W2, W3 | "I said that. I know." | the same | the same |
| Wrong: all others | "That is not soup." | the same | the same |
| Hint 1 | "Where did the pot stand that evening?" | "What did Rufus win?" | "Who was number 4?" |
| Hint 2 | "Show her that it stood under her own number." | "Show her a paper with his name and his soup." | "Join the number with the name." |
| Hint 3 | "The table with place 4, because it was her place." | "The certificate, because it says second prize." | "The prize book with her number, because number 4 was first." |

**4. The choice about kindness.** Nora: "There is one more line in the book. Do I read it to her?"

| Choice | Berta says | Line in Hanna's letter | Nora's diary |
|---|---|---|---|
| "Tell her that Rufus clapped the loudest." | "For ME? That old cabbage. ...I would have clapped, too. Quietly." | "Sometimes I hear one lid clap. Only one. It sounds polite." | "I told her about the clapping. She pretended not to be happy." |
| "Let her enjoy it. Say only: you won." | "First! And Rufus second. Let an old cook enjoy that for a minute." | "Sometimes all the lids ring together. It sounds like a party." | "I kept the clapping for myself. It was her minute." |

Both are right. No points depend on it. If FK was found, both choices get one more line from Berta: "He left a bowl for me? Empty? ...Good. He could never cook."

**5. Let go.** The player lifts the lid with one slow upward drag. Steam rises. Berta closes her eyes and tastes from the wooden spoon.

**Last words**
> "More salt."
> "...But yes."

She takes off her cap and hangs it on the empty pot hook. The light turns warm. Only the soup is left. The ladle and the hook are silent.

**Pictures:** "lost" (arms folded, back to us), "upset" (points with a spoon), "at peace" (eyes closed, spoon in hand).

## 2.17 Results, letters, keepsake, hook

- **Results text:** "Berta Crumm waited seventy-one years for one word. The word was: first."
- **Keepsake line:** "Her spoon, with the ribbon. It still smells of onions."
- **Register of names:** "Berta Crumm, 1876–1934. 'More salt. ...But yes.'"
- **House page:** No. 5, line for Berta: "She argued with everybody and fed everybody. In 1934 she won, and nobody told her."
- **Letter from Hanna**, Friday 11 November 2005:

> "Dear Miss Quill, we opened yesterday. Forty bowls of onion soup, and no pot jumped. Osric says that Rufus wrote that rude letter every single year. It was a joke between them. And the judge's ladle? Oriel wrote again later: 'Keep it. It belongs to good soup.' [one line from the choice] Hanna Quist"

**Every false lead is explained**

| False lead | Explained by |
|---|---|
| The ladle with O. PANE | F4, and the letter |
| The rude letter C4 | F5, the ghost's answer about C4, and the letter |
| Two pots that look alike, C5 | C2, the bent foot |
| The broad hands | F1, F7 |
| Fear at the hook | The ghost's answer about M2. It saw the pot go. |
| Seven beats | Stays for the big board, on purpose |

- **Hook (under 15 seconds):** in the office the telephone rings. A man, very quiet: "Miss Quill? It is seven o'clock. All my umbrellas have opened. All of them. Indoors."

## 2.18 The seven-beat object and board step 1

**Object:** the oven bench (H4). Promise, height 3, **7 beats**. Nora, when the card is made: "Seven? The handbook says two to six. ...I will keep this one."

**After the goodbye** the player is asked to measure the bench once more. **Board card B1:** "Oven bench, after the goodbye. Silent. Height 0." It does not count as a card of the case.

**Board question 1:** "Who sat on the oven bench?"

| Answer | Card for it | Card against it |
|---|---|---|
| "It was Berta, too." | M4 is in her kitchen, with her feeling | F3: 5 beats. One ghost, one number. |
| "It is only a fault in the old wires." | Hanna's kitchen had hum | B1: the wires are the same, but now it is silent. And it had stairs, not teeth. |
| **"Somebody else, who left when Berta left."** | | |

- **Table step:** M4 + B1, stamp MATCH: "The bench was held until Berta left. Now it is silent."
- **Then:** the player taps the answer and lays F3 and B1 under it.
- **Written on the board:** "Not the ghost of the case. Somebody was with her."
- **Rule note:** all these proofs are meter cards. The rule "two kinds of proof" cannot be used here. See 2.24.

## 2.19 Goals and hints

| G | Goal line | Done when | 1 Nudge (free) | 2 Rule | 3 Answer |
|---|---|---|---|---|---|
| G1 | "Look at the pot that jumps." | C2, V1 | "The copper pot has two handles. Look at both." | "The violet light shows hands. Old hands need two seconds." | "Hold the light on both handles, because the broad hands lie on top." |
| G2 | "Whose hands carried the pot?" | F1 | "An apron hangs at the delivery door." | "Compare two marks. Slide one over the other until the lines meet." | "They are Rufus Vint's hands, because his thumb has the same line across it." |
| G3 | "Take the hum away from the stove." | P1 | "The fuse board is on the wall. One fuse is missing." | "Hood and cold store must lose all their switches. The light needs one of its own." | "Put the fuse into D. Then A, B and C off, D on, because only D feeds the light alone." |
| G4 | "What is held in this kitchen?" | M1, M2 | "Measure the ladle and the empty hook." | "Stairs mean: must finish. Needles mean: afraid. Count one group for the beats." | "Both have 5 beats. The ladle says 'must finish', the hook says 'afraid'." |
| G5 | "How many ghosts are here?" | F3 | "Lay two strips on the table." | "One ghost keeps one number everywhere." | "Ladle and hook: MATCH, because both have 5 beats. The bench has 7. That is somebody else." |
| G6 | "Open the cupboard in the store room." | P2 | "The keys hang in the kitchen. The lock has wax on it." | "The wax shows the teeth of the right key." | "The second key, because its middle tooth is short." |
| G7 | "Find the voice in the store room." | W1 | "Turn the dial in the store room." | "Three pieces. The torn ends show the order." | "The pieces are at 22, 58 and 83, in this order." |
| G8 | "Who is the ghost?" | Pane 1 | "Something here was used every day, and it is silent." | "Rule out one person with silence. Rule out the other with a date or with the voice." | "It is Berta. The silent apron rules out Rufus. The letter from Monday rules out Oriel." |
| G9 | "Ask what happened to the pot." | W2 | "The radio has a new question." | "Put the pot into the slot and ask: What happened?" | "Ask about the copper pot, because the ghost watched it go." |
| G10 | "What is left at No. 5 and No. 6?" | C6, V4 (C4, C5 also help) | "The cash drawer has three small pictures." | "The planting calendar has the same pictures, with numbers." | "8, 4, 6, because leek needs 8 months, carrot 4 and onion 6." |
| G11 | "Is Berta right about the prize?" | F6 | "What does the paper in the drawer say?" | "CONFLICT means: these cannot both be true." | "Her words about the pot and the certificate: CONFLICT, because Rufus came second." |
| G12 | "Where did the pot stand?" | F5 | "The judge's table was washed. The light can still read it." | "Look at the feet of the pot. Then look at the ring." | "On place 4. The ring has the same bent foot as Berta's pot." |
| G13 | "Why did Rufus carry it away?" | Pane 2 | "He read the number. Where did he put the pot?" | "One proof must show what he knew. The other must show where the pot was judged." | "To bring it to the judge for her. He read her number, and the pot stood on her place." |
| G14 | "Who won the Soup Prize?" | P5, C7 | "Osric's cards tell the evening, step by step." | "Ask for each card: what must have happened before?" | "Cold stoves, pots on the table, tasting, result, washing." |
| G15 | "Open the box at No. 5." | P6, V5 | "The label asks for two facts." | "The page is in the prize book. Her number is on the tin tag." | "3, 8, 4, because the page is 38 and her number was 4." |
| G16 | "Who was number 4?" | F8 | "The tin tag has something on the back." | "Join the winner's number with a name." | "The prize book and the tag: MATCH, because number 4 was Berta Crumm." |
| G17 | "What does the ghost need?" | Pane 3 | "Which strip in the kitchen is the strongest?" | "The strongest strip shows why a ghost stays. Then add what really happened." | "To hear how the contest ended. The ladle says 'must finish'. The prize is already hers." |
| G18 | "Give the truth to Berta." | Farewell | See 2.16 | | |

**Puzzle P3** (optional path, card C4): 1 "Turn the pieces around." 2 "The crown is at the top of the drawing." 3 The pieces move into place.
**Finding F4:** 1 "Whose ladle is it?" 2 "A letter can say who owns a thing, and when." 3 "The ladle and the judge's letter: MATCH, because the letter asks for this ladle."
**Finding F7:** 1 "Place 4 belonged to a person." 2 "Join the place with the name." 3 "The table and the tag: MATCH, because both carry the number 4."
**Finding FK:** 1 "One year later, look at place 4." 2 "Two papers have the same date." 3 "The photograph and page 39: MATCH, because both show Rufus' bowl."

## 2.20 Order of play (check for S5 and S6)

| Part | About | Rooms | What can be solved with what is open |
|---|---|---|---|
| 1 | 2 min | Call | - |
| 2 | 12 min | R1, then R2 and R3 | F1 needs only R1. P1 needs the fuse from R2. P2 needs the keys from R1. F3, F4, F5 follow. |
| 3 | 3 min | R1–R3 | Pane 1 |
| 4 | 9 min | R4, R5 | P3, P4, W2, W3, F6, F7 |
| 5 | 3 min | - | Pane 2 |
| 6 | 5 min | R6, then R4 again | P5, C7, P6, V5, F8, pane 3. The way back to R4 has a reason: C7 has changed what we know. |
| 7 | 5 min | R1 | Farewell |

About 39 minutes (start value). This is at the long end. If the test shows more than 42, take P3 out and give C4 as a whole letter.

**No dead end:** no item is needed before it can be reached, no item can be lost, and every needed card has its own hint. C4, C5, C8, C9 and W3 are not needed for progress.

## 2.21 Proof tables

**1. What each pane needs**

| Pane | Kinds always needed | Valid pairs | Without meter | Without light | Without radio | Lazy guess that fails |
|---|---|---|---|---|---|---|
| 1 Who? | **Meter**, and paper or radio | 3 | **0** (Rufus stays open) | 3 | 2 | "The strongest strip": **Oriel, wrong.** "The last hand": **Rufus, wrong.** |
| 2 Why carry it? | **Light and radio** | 4 | 4 | **0** (c stays open) | **0** (d stays open) | "Believe the ghost": **a, wrong.** "Believe the letter": **c, wrong.** "The pots are the same": **d, wrong.** |
| 3 What does it need? | **Meter and light** | 4 | **0** (b stays open) | **0** (a and c stay open) | 4 | "Believe the ghost": **a, wrong.** "The ghost is afraid": **b, wrong.** "Must finish means cook": **c, wrong.** |

Each tool has at least one zero. All three are needed.

**2. The case-writing rules**

| Rule | How this case follows it |
|---|---|
| CR1 | C0 tells of the death and lists three names. C2, C4, C5, V4 and V5 have Berta's name, but no key event. V1 and V3 show parts of the event, but no name. W2 has both, but opens only after pane 1. |
| CR2 | No card, finding or single kind crosses out all wrong answers of a pane. Checked by script with the cards that can be reached at that time. **Later papers (C6, C8, C9) also show that Rufus lived on.** They stay closed until pane 1 is lit. |
| CR3 | All 8 wrong answers have a card for them and one against them (2.14). When pane 2 opens, b and c are possible. When pane 3 opens, b is possible, and a and c too if the player has not joined C7 with V4. |
| CR4 | No "he", "she" or ghost's name in panes 2 and 3. Rufus is named in the question of pane 2, but he is not the ghost. Answers have 36 to 45 letters and spaces. Three answers of pane 3 are about the prize. The right answers are third, second and fourth. |
| CR5 | See table 1. |
| CR6 | Strong clues: M1, M2, V1, V2, C3, C4, C6, C7, V5, W1, W2, W3. All are in a finding, a proof or the goodbye. False leads are explained in 2.17. |
| CR7 | No finding accepts both stamps. C4 + W2 and C4 + V1 seem to fit, and have their own lines. |
| CR8 | The only zero card in the case is M3. It clears Rufus. B1 is for the board. |
| CR9 | C0, C3, C4, C6, C7, C8, C9 and V3 have a full date. Hours say "in the evening". |
| CR10 | Pane 2 uses W2, so it waits for F6. Pane 1 uses W1, which is only about the ghost's own work. That is always true. |
| CR11 | Groups of 7, 5, 7 and 3. |
| CR12 | All cards have 30 words or less. C0 is a letter (limit 60). |
| CR13 | List in 2.22. **A second reader must still do this.** |
| CR14 | Every card has a job in 2.7. Beats are needed for F3 and for the board. |
| CR15 | List in 2.23. |

**3. Tool uses** (02, section 6.6: at least 2 for each tool)

| Tool | Uses |
|---|---|
| Meter | E1 remove the hum, E3 silence as proof, and counting (part of E4) |
| Light | U1 who was last, U2 lost writing, U3 compare hands, U5 the shape that fits a pot |
| Radio | R1 join three pieces, R2 ask about an object |

New in the game: Promise, Fear, beats as a number to stamp, the compare view, "What happened?".

## 2.22 Other meanings of the key sentences (writer's list)

| Sentence | Could it also mean...? | How it is closed |
|---|---|---|
| "died... between six and eight in the evening" (C0) | Six in the morning? | No. "In the evening". |
| "delivery slips for every working day" (C1) | Another person wore it? | Accepted as fair. The name is sewn on it. |
| "Please send it back. Oriel Pane", Monday 12 November (C3) | Written before the contest? | No. The date is two days later. |
| "since noon I stirred my onion soup" (W1) | A judge who also cooks? | H20 says "one pot, one number, one judge". Only the cooks have pots. |
| "Rufus was the last person to carry this pot" (F1) | He only packed it into the crate later? | **Possible, and harmless.** No answer uses F1 as a proof. W2 says that he carried it that evening. |
| "a ring of three feet, one foot bent outwards" (V3) | Rufus' pot, which is the same size? | No. Only Berta's pot has a bent foot (C2, and the ghost's answer about C5). |
| Ring on place 4 (V3) | From another year? | The chalk with the date is in the same old layer. The pot was in a nailed crate from November 1934. The writing says 10 Nov. 1934. |
| "Rufus READ my number" (W2) | He only looked at the pot? | "READ my number" is what the ghost saw. It is true. |
| "SECOND PRIZE: number 2, cabbage soup. R. Vint" (C6) | Could he win twice? | "One pot, one number" (H20). |
| "First prize: number 4" (C7) | Which soup was number 4? | V4 and V3. |
| "he won first prize with MY soup" (W2) | Won something else? | No. "First prize". |
| "Loudest applause: R. Vint" (C7) | People clapped *for* him? | **Open on purpose.** The choice in the Farewell makes it clear. |
| "must finish" (M1) | Finish the soup? | **Open on purpose.** It points to c. F8 or V5 closes it. |
| "To bring it to the judge for its owner" (pane 2 b) | On her order? | Fine. No other answer says this. |

## 2.23 Natural pairs (CR15)

| Pane | What most people will offer | Result |
|---|---|---|
| 1 | M3 + C3 (the tutorial taught this way) | **Accepted** |
| 1 | C2 + M2, "her pot, and somebody is afraid for it" | Refused. All three stay open. The first time is free. |
| 1 | F1 + M2 for Rufus | Refused. All three stay open. |
| 2 | F6 + V3 or F5, "he was second, and the pot was on the table" | **Accepted** |
| 2 | F7 + C6 | Refused. d stays open: "Did he know which pot it was?" |
| 2 | C4 + V1 for c | Refused. All four stay open. |
| 3 | C7 + V4 | They fold into F8. "Add one more proof." Free. |
| 3 | F8 + W2 or W3 | Refused. b stays open: "Look at the strongest strip." |
| 3 | F8 + M1 | **Accepted** |

Panes 1 and 2 accept the most natural pair for the right answer. Pane 3 is the only one that may refuse it (F8 + W3). This is inside the limit of CR15.

## 2.24 What I could not do fully

1. **Seven-beat board step.** The proof is meter cards only. The rule "two kinds of proof" (02, section 7.4) cannot be used on the board in step 1. I use a table MATCH and a choice instead. The designer should confirm.
2. **"Gave it her number."** 05 says that Rufus gave the pot *her* number. Here Berta had already hung the tag, and he put the pot on **her place**. If his hand were on the tag, one card (V4) would show the name and the event together (CR1).
3. **All pairs of pane 1 contain M3.** A second card that clears Rufus before pane 1 would make the meter not needed (CR5). This is allowed by 02, section 7.6, and pane 1 waits until M3 is printed.
4. **F1 is no proof for an answer.** The third paper test (T3) did not like this in the old example. Here F1 opens two rooms, is needed for pane 2, and points to Rufus.
5. **Law 6 is needed now,** not only before chapter 6. The handbook page "Silence" needs the line from 2.4.
6. **The client's letter speaks only of the pots and the people.** In the call Hanna says that the pots jump when she cooks soup. This leans a little to answer c of pane 3. 05 needs this sign, and c is cleared by F8 and V5.

---

# Part 3. Seeds for the first six house files

**How to use this part**
- The seed form is from 10, section 3.3. The generator adds clues, strips, puzzles, wrong answers and hints. All texts in quotation marks are final.
- Every file uses only skills of the tutorial and chapter 1. There is no Guilt, no "When was it?", no Memory glass.
- All six open after story case 1. So file 4 may speak of Berta and the Soup Prize.
- New minor names come from the list in 05, section 9.3. They are *not searched*.
- Today is November 2005. House hum in a strip comes from today's wires. Files 1 and 6 happen before electricity came to Kettle Lane (1921), so no old paper or voice there speaks of electric light.

| Order | House | Ghost | Mood | Gap | Knot | Case shape | Key trick | Tie |
|---|---|---|---|---|---|---|---|---|
| 1 | No. 2 | Simeon Rusk | Funny | G2 | Wrong belief | Whose ghost? | E3 silence as proof | Tuning fork, Promise |
| 2 | No. 5 | Ulric Bay | Stubborn, comic | G4 | Guarding | The order of an evening | U3 compare hands | Fish dish, Longing |
| 3 | No. 3 | Joss Barlow | Funny, proud | G8 | Wrong belief | Whose ghost? | U1 who was last | Shoe hammer, Fear |
| 4 | No. 6 | Amelie Vint | Tender | G2 | Wrong belief | The order of an evening | U2 lost writing | Rose scissors, Longing |
| 5 | No. 7 | Winnie Oakes | Warm relief | G5 | Unfinished work | Whose ghost? | E1 remove the hum | Pocket watch, Fear |
| 6 | No. 9 | Cyrus Hale | Quiet, proud | G1 | Unfinished work | The order of an evening | U5 the missing object | Lamp pole, Promise |

No case shape and no knot comes too often in a row (10, section 3.8). Four of six are funny, proud or stubborn.

---

## Seed 1. No. 2, The Boarding House: "The Wool Sock"

| Part | Content |
|---|---|
| **Ghost** | Simeon Rusk (1871–1919), piano tuner, lodger |
| **Other people** | Hilda Corbet (1862–1926), landlady. Lottie Corbet (1890–1958), her daughter. Bruno Tansy, a lodger who sells drums (*not searched*). |
| **What happened** | 1. From January 1919 Lottie practises on Simeon's piano, every night at eleven, when he is asleep. 2. She puts a wool sock on the strings, so that it is quiet. It pulls the strings out of tune. 3. Every morning Simeon tunes the piano again and becomes angrier. 4. On Tuesday 18 March 1919, at night, he hides on the stairs. He sees a shadow with a sock and falls asleep before he can shout. 5. He dies in his sleep in the night from Thursday 20 to Friday 21 March 1919. 6. On Saturday 22 March, his birthday, Lottie plays his favourite waltz for the whole house. |
| **Saw / did not see** | He saw a shadow and a sock. He never heard the waltz. |
| **Gap / knot** | G2 / wrong belief |
| **Tie** | Tuning fork, **Promise: must finish**. 3 beats. He used it every day. |
| **Needs** | To know that nobody wanted to ruin the piano. Somebody was learning. |
| **Human detail** | Lottie always put the sock back into his own drawer, washed. He wondered for weeks why he had three. |

**Client call:** "Miss Quill, our old piano goes out of tune every night at eleven. In the morning it is perfect again. I have paid nobody. Who is doing this?"

**Special cards**
- *Note, Monday 3 March 1919:* "To the person who ruins my piano: I have a fork, and I have patience. S. Rusk"
- *House book, Saturday 22 March 1919:* "Lottie played for us all. Two wrong notes. Everybody cried anyway. H.C."
- *Under the violet light, inside the piano lid:* small fingertip marks on five white keys, again and again, in the order of a waltz.
- *Label on the sock:* "S.R., left. Washed again. Sorry."

**False lead:** Bruno's bill for drum sticks, "for night practice". He practised in the yard.

**The painful belief:** "Somebody in this house hated my music."
**Last words:** "Two wrong notes? In a waltz? ...Then I was a good teacher. I never knew."
**Goodbye gesture:** close the piano lid without a sound.

**Thank-you letter:** "Dear Miss Quill, the piano stays in tune. But last night at eleven I heard one single note, very clean. Then nothing. I found an old wool sock on the lid. It was folded. I have put it back into the drawer. It seemed right. The house at No. 2"

---

## Seed 2. No. 5, The Cook's House: "The Cat with Two Names"

| Part | Content |
|---|---|
| **Ghost** | Ulric Bay (1944–2001), retired cook of a ship |
| **Other people** | Mabel Kerr (1931–2000) of No. 6, quiz lover. Tilda Groat, animal doctor (*not searched*). |
| **What happened** | 1. In 1994 a grey cat walks into Ulric's kitchen. He calls it Admiral. It eats fish at six every evening. 2. On the same day it walks on to No. 6. Mabel calls it Professor. It eats biscuits at eight and watches the quiz with her. 3. On Tuesday 2 November 1999, in the evening, Ulric sees Mabel carry "his" cat into her house, wrapped in a towel. He stops speaking to her. 4. The cat had a thorn in its foot, and Mabel took it to the doctor. She paid the bill. 5. Mabel dies in her sleep in February 2000. The cat, now old, moves in with the doctor. 6. Ulric never sees it again. He dies in his chair on Sunday 4 November 2001. |
| **Saw / did not see** | He saw the towel and the closed door. He did not see the thorn. |
| **Gap / knot** | G4, he took a second owner for a thief / guarding |
| **Tie** | Blue fish dish, **Longing: misses it**. 6 beats. |
| **Needs** | To know that the cat was never stolen. It had two homes. |
| **Human detail** | In stormy weather Ulric tied the fish dish to the table, as on a ship. |

**Client call:** "Miss Quill, our kitchen window opens by itself at six o'clock. Then it smells of fish. We do not eat fish. My husband has started to say 'Good evening' to the window."

**Special cards**
- *Doctor's book, Tuesday 2 November 1999:* "Grey cat. Thorn, left front foot. Name: Professor. Also listed as: Admiral, No. 5. Paid by M. Kerr."
- *Unsent note, January 2000, found behind the biscuit tin at No. 6:* "Dear neighbour, he eats twice. I think we both knew. Come to the quiz on Tuesday. M."
- *Under the violet light, on the window frame:* cat paws going out at the kitchen, and the same paws coming in at No. 6. One toe is missing in both.
- *Collar:* front "ADMIRAL". Inside, in another hand, "or Professor".

**False lead:** a poster, "CAT LOST. REWARD.", in Ulric's hand. It is from 1996. The cat was asleep in the oven drawer.

**The painful belief:** "She stole my friend, and I let her."
**Last words:** "Two dinners. Every night. That is not a thief. That is a very good sailor."
**Goodbye gesture:** open the window, and leave it open.

**Thank-you letter:** "Dear Miss Quill, the window stays closed now. But a young grey cat came on Monday. It ate here at six. At eight I saw it at No. 6. We have not told each other yet. We just wave. The kitchen at No. 5"

---

## Seed 3. No. 3, The Shoemaker's House: "The Wrong Boots"

| Part | Content |
|---|---|
| **Ghost** | Joss Barlow (1866–1931), shoemaker |
| **Other people** | Minna Barlow (1870–1944), his wife, keeps the accounts. Ludo Penhall, baker. Conrad Wisp, clerk (*both not searched*). |
| **What happened** | 1. On Saturday 26 September 1931 two pairs of brown boots stand on the shelf, repaired. One is for Ludo, one for Conrad. 2. In the evening both men come at once and talk about the weather. Each takes the other's pair. 3. On Monday 28 September Joss sees the baker walk past in the clerk's boots. He is too proud to run after him. 4. He waits for an angry visit. Nobody comes. He dies in his sleep on Monday 5 October 1931. 5. One day later both men come to say thank you. For the first time in years nothing hurts. They have agreed to keep the boots. |
| **Saw / did not see** | He saw the wrong boots walk past. He never saw the two happy men. |
| **Gap / knot** | G8, an exchange / wrong belief |
| **Tie** | Small shoe hammer, **Fear: afraid** (for his good name). 4 beats. |
| **Needs** | To know that both customers were happier. |
| **Human detail** | He put one tiny nail in the shape of a smile under every left heel. Only children ever saw it. |

**Client call:** "Every night our shoes change places, Miss Quill. My left boot is upstairs, and my son's is in the bread box. We are a tidy family. We were."

**Special cards**
- *Shelf labels:* "PENHALL, narrow, soft in front." / "WISP, wide, strong heel." On the back of both, in pencil: "Brown. All men want brown."
- *Minna's account book, Tuesday 6 October 1931:* "L. Penhall and C. Wisp paid double. They will not give the boots back. They laughed. I could not."
- *Under the violet light, on the boot shelf:* two hands in flour, on the label WISP. The baker's hand was there last.
- *Letter to Joss, never opened:* "Sir, I have walked wrongly for thirty years. Thank you for your mistake. C. Wisp"

**False lead:** a broken hammer handle and a sharp note: "Never again!" It is about Minna's soup spoon, which he had used to stir glue.

**The painful belief:** "After forty years, they will only remember my mistake."
**Last words:** "Wide feet, a baker? I should have seen it. ...Double, you say? Put it on the shelf."
**Goodbye gesture:** set two boots side by side.

**Thank-you letter:** "Dear Miss Quill, our shoes stay where we put them. But my son found a small nail under his heel. It looks like a smile. He will not take the boots off, not even in bed. Please tell me that this will pass. The family at No. 3"

---

## Seed 4. No. 6, The Greengrocer's House: "The Best Rose"

| Part | Content |
|---|---|
| **Ghost** | Amelie Vint (1882–1947), grew roses in cabbage boxes |
| **Other people** | Rufus Vint (1879–1951), her husband. Stella Vint (1912–1980), their daughter. Edda Moor, a neighbour who also grew roses (*not searched*). |
| **What happened** | 1. In June 1935 Amelie has one perfect dark rose. The flower show is on Saturday 22 June. 2. On Friday 21 June, early in the morning, Rufus cuts it with her own scissors. It is Berta Crumm's birthday, the first one after her death (*new fact*). 3. He puts it on her grave in the Quiet Garden and tells nobody, because he is shy about it. 4. Amelie finds the cut stem and one shoe mark. She thinks of Edda, who wants to win. 5. Edda wins. Amelie never speaks to her again. 6. Amelie dies quietly on Sunday 4 May 1947. |
| **Saw / did not see** | She saw a clean cut and an empty stem. She did not see where the rose went. |
| **Gap / knot** | G2 / wrong belief |
| **Tie** | Rose scissors, **Longing: misses it**. 2 beats. |
| **Needs** | To know that the rose was given, not destroyed. |
| **Human detail** | She talked to the roses only about the weather. "They worry," she said. |

**Client call:** "There are rose leaves on our floor every morning, Miss Quill. In November. We have no roses. We have one plastic fern, and it looks nervous."

**Special cards**
- *Show list, Saturday 22 June 1935:* "Dark roses: first, E. Moor. A. Vint: did not come."
- *Garden keeper's book, Friday 21 June 1935, seven in the morning:* "Grave of B. Crumm: one dark rose. A man with a flat cap. He told me to say nothing about it."
- *Under the violet light, on a wrapping paper for leeks:* lost pencil, "Happy birthday, you impossible woman. R."
- *Scissors:* on the rings are small prints. On top is a broad thumb with a line across it. *The player knows this thumb from story case 1.*

**False lead:** Edda's letter: "Next year I will do anything to win." She meant more horse dung.

**The painful belief:** "Somebody hated me enough to cut it."
**Last words:** "For Berta. Of course. It was a good rose for that. ...He could have asked. I would have cut two."
**Goodbye gesture:** put a flower into water.

**Thank-you letter:** "Dear Miss Quill, no leaves today. I went to the Quiet Garden, as you told me. Berta's stone is next to a wild rose, a dark one. The keeper says that nobody planted it. I cut nothing. I only told it about the weather. The shop at No. 6"

---

## Seed 5. No. 7, The Front Room School: "Six O'Clock"

| Part | Content |
|---|---|
| **Ghost** | Winnie Oakes (1899–1969), nurse |
| **Other people** | Pip Oakes (1932–1997), her son, loves clocks. Harold Oakes (1894–1955), her husband. Frida Oster, a young mother (*not searched*). |
| **What happened** | 1. Winnie promises Frida: "I will be there at six in the morning. Not one minute later." 2. On Saturday 4 October 1952, in the evening, Pip repairs her watch as a surprise. He sets it by a clock that is one hour fast. 3. On Sunday 5 October the baby comes early and quickly, at half past five. Both are well. 4. Winnie arrives at six. Her watch says seven. She sees the baby, and thinks that she is an hour late. 5. When Frida thanks her, she thinks that it is only politeness. 6. Winnie dies in her sleep on Tuesday 14 January 1969. |
| **Saw / did not see** | She saw seven on her watch. She did not know that the watch was wrong. |
| **Gap / knot** | G5, the wrong hour / unfinished work |
| **Tie** | Pocket watch, **Fear: afraid** (to come too late). 5 beats. |
| **Needs** | To know that she was on time. |
| **Human detail** | After that day she went to every visit one hour early, and sat outside on the step with a sandwich. |

**Client call:** "Our alarm clocks all ring at five, Miss Quill. All of them. Also the broken one. We have to get up at six. We are very tired, and very early."

**Special cards**
- *Frida's diary, Sunday 5 October 1952:* "She came at half past five in the morning, faster than a train! The tower bell struck six, and Winnie was at my door. As she had promised."
- *Pip's repair book, Saturday 4 October 1952:* "Mother's watch. Clean. Set by the kitchen clock."
- *Next page, Monday 6 October 1952:* "Kitchen clock is one hour fast. Repaired. Did I set anything by it? I hope not."
- *Under the violet light, on the watch lid:* young fingerprints with clock oil, on top of older small ones.

**Puzzle idea:** torn repair page (family 4). **Hum:** an electric clock beside the watch.

**False lead:** Harold's note: "You were late again, dear. The soup is cold." It is about a dinner.

**The painful belief:** "They needed me at six, and I was not there."
**Last words:** "Six. The bell said six. ...Then I can sit down for a moment. Is that a sandwich?"
**Goodbye gesture:** set a watch to the right hour.

**Thank-you letter:** "Dear Miss Quill, we slept until six. All of us. The broken clock is only broken again. This morning a lady of fifty-three stopped at our door. She said that a nurse from this house had once been exactly on time. She brought a sandwich. The family at No. 7"

---

## Seed 6. No. 9, The Last House: "Lamp Nine"

| Part | Content |
|---|---|
| **Ghost** | Cyrus Hale (1849–1911), lamplighter |
| **Other people** | Mirabel Crook (1888–1962) from No. 8. Dorian Peck, lamp inspector of the town (*not searched*). Quiet mention: Barnaby Crook, her father. |
| **What happened** | 1. Since 1902 Cyrus has lit fifteen gas lamps every evening. From his bedroom he counts them before he sleeps. 2. On Friday 1 December 1911 he is weak. He lights eight lamps and gives up at number nine. He leaves his pole there and goes home. 3. From his bed he sees the dark place. He falls asleep. 4. Mirabel has seen it. She takes the pole and lights lamps nine to fifteen. It takes her until eleven at night, because she is small and must climb. 5. Cyrus dies in his sleep in the night from Friday 1 to Saturday 2 December 1911. 6. On Saturday morning Mirabel puts the pole back at his door. |
| **Saw / did not see** | He saw darkness after lamp eight. He did not see the light come. |
| **Gap / knot** | G1 / unfinished work |
| **Tie** | Lamp pole, **Promise: must finish**. 4 beats. |
| **Needs** | To know that all fifteen lamps were burning that night. |
| **Human detail** | He said good night to each lamp by name. Nobody knows who gave them names. Number nine was "Margaret". |

**Client call:** "The lights in our hall go off at night, one after the other, always the same seven. Then somebody sighs. We have new wires, Miss Quill. The sigh is old."

**Special cards**
- *Inspector's book, Friday 1 December 1911, eleven at night:* "Kettle Lane and river side: 15 of 15 burning. Lamp 9 lit late."
- *Mirabel's note to her bird, same night:* "My arms hurt. Seven lamps! He makes it look so light."
- *Under the violet light, on the pole:* large worn hands at the end. On top, very high up, two small hands and a little candle wax.
- *Dust on the hall wall:* the clean shape of a long pole. The pole itself is now used for the curtains.

**False lead:** a letter from the town: "Any lamp left dark costs one crown." It was never sent to him.

**The painful belief:** "On my last night I left them in the dark."
**Last words:** "Eight for me. Seven for the girl. ...Fifteen. Good night, Margaret."
**Goodbye gesture:** put out one last lamp.

**Thank-you letter:** "Dear Miss Quill, the hall lights stay on, all seven. The children have given them names. I took the old pole down from the curtains and hung it on the wall, over the clean place. It fits exactly. Now somebody has to buy a new curtain rod. The last house in the lane"

---

# Part 4. What was checked, and what is open

## 4.1 Checked

| Check | How | Result |
|---|---|---|
| Every possible proof pair in every pane | Small script, with the cards that can be reached when the pane is lit. It used the crossing tables, the "two kinds" rule and the halves of findings. | Tutorial: 45, 78 and 91 pairs tested, 3 + 3 + 3 valid. Story case 1: 105, 276 and 406 pairs tested, 3 + 4 + 4 valid. They are the pairs listed in 1.14 and 2.14. |
| CR2: no single card, finding or kind solves a pane | Same script | None does |
| CR5: remove one tool, count again | Same script | Each tool has at least one zero in each case (1.15, 2.21) |
| The meaning of each valid pair | By hand: I tried to defend each wrong answer against it | No fair defence found **by the writer** |
| Full dates with a weekday | Script, real calendar: Parts 1 and 2, and the dates in the seeds | All fit |
| Dates against 05, section 4.4 and section 8 | By hand | Kettle Lane built 1904, electricity 1921, office 1951–1979, Soup Prize 1927–1938 (so 1934 and 1935 are possible), gas lamps from 1902. Each ghost was alive and in the house on the day. |
| Length of cards (30 words, letters 60), goals (45 characters), findings (15 words), number of things in a room | Script, Parts 1 and 2 | All inside the limits |
| Puzzle solutions | By hand | P1 to P6 of story case 1 and P1, P2 of the tutorial have one solution each |
| Law 6: no meter card outside the ghost's place | By hand | Fits. See 2.4. |

**Not checked:** names (no search), closeness to other games, prices and daily objects of each year, the seeds with the solver, and the play time. No second reader has read the cases (CR13). Some level 2 and 3 hints and handbook lines are longer than 90 characters. They are shown on the hint page and in the handbook, not as dialogue.

## 4.2 New facts that are not in 05

| Fact | Where |
|---|---|
| Berta's soup prize number is 4, Rufus' number is 2. Berta was born on 21 June 1876. | Part 2, seed 4 |
| Rufus has a line across his thumb, from tying sacks | Part 2, seed 4 |
| Oriel Pane lent the ladle and later gave it away | Part 2 |
| The lamp in the office belonged to Jory | Part 1 |
| Jory's cap in the office is a **spare** cap | Part 1 |
| Minor names, not searched: Hanna Quist, Bruno Tansy, Tilda Groat, Ludo Penhall, Conrad Wisp, Edda Moor, Frida Oster, Dorian Peck, The Lane Bakery | Parts 1–3 |

## 4.3 Open questions

**For the designer**
1. The UV line of the tutorial is changed (1.23, point 1). Is the letter "A." allowed under CR1, as a planned false lead?
2. Board step 1 has only meter proofs. May the board use a simpler rule than the lantern (2.24, point 1)?
3. Law 6 must be in the handbook from chapter 1. Agreed?
4. The findings in 02, section 4.1 are 6–8 for a story case. I count the optional one inside the 8. Is this right for the closing bonus in `07_ECONOMY.md`?
5. Do doors and side arrows count as tappable things? I count a door in the picture, but not an arrow.

**For the director**
1. Jory's spare cap is silent in the tutorial because it was never his daily cap. In case 12 it can stay silent. Only Alma's apron is a real clue there. Is this fine?
2. Who is the second reader (CR13)? It must be somebody who has not read 02, section 7 with these answers.
3. Story case 1 is about 39 minutes in my estimate. The first cut is puzzle P3.
4. The paper test should start with the tutorial. The most doubtful points are: is M4 (the spare cap) understood, and does anybody say that W1 and V1 are a MATCH?
