# D12: what changed in the design documents

Task D12 fixed the places where the documents were unclear or did not agree. The faults are listed in `F-08_findings.md`. Two documents changed: `06_CASES.md` (version 2.2 to 2.3) and `02_GAME_DESIGN.md` (version 2.5 to 2.6). `03_ARCHITECTURE.md` was only read.

**Not changed:** no story, no truth sheet, no card text of an old card, no crossing table and no valid proof pair. A script compared the crossing tables, the findings and the lists of valid pairs of 06 before and after. The only difference is the new column "Kind" in the pair tables.

## 1. Every change

### 06_CASES.md (41 changes)

| # | Section | Before | After |
|---|---|---|---|
| 1 | Top | Version 2.2 | Version 2.3, with a list of 9 changes |
| 2 | Codes | P = puzzle | Z = puzzle, P = pane. New rows: M1h (hum strip), K1_letter (thing in a close-up), T (trigger) |
| 3 | Whole document | P1 to P6 for puzzles (74 places) | Z1 to Z6. "P" never means a puzzle. |
| 4 | Rule 2 | The call is known | Also says: in the tutorial C0 is the call card, but it is found in the desk |
| 5 | Rule 5 | Positions in percent | Adds the screen rule: every area inside x 300 to 2100. The tutorial stays inside 400 to 2000. |
| 6 | Rule 6 | A reason line belongs to an open answer | Also: a reply may belong to one pair of proofs. A pair line wins. |
| 7 | Rule 9 (new) | - | The four kinds of table reply: known already, seems to fit, own line, to the lantern |
| 8 | Rule 10 (new) | - | What "printed", "found", "stamped", "done" and "lit" mean |
| 9 | Rule 11 (new) | - | Goals: active when, done when, which goal is shown, optional goals, what a goal is about |
| 10 | Rule 12 (new) | - | The radio: 3 questions per visit, a rest line, stored with the voice |
| 11 | Rules 13, 14 (new) | - | One "show" action for each belief. One kind for each set-up step. |
| 12 | 1.1 | id `case_t_quiet_clerk`. 12 cards. | id `t00`. Chapter 1. Light mood. "12 cards and the hum strip". |
| 13 | 1.4 | "After M1 is stamped", "After pane 2 is lit". One light column. | "When M1 is stamped", "When pane 2 (P2) is lit". New column: the stored mood. R3 has its own mood, night. The circuit `front` is off at the start. |
| 14 | 1.4 | "After M1" was not explained | One sentence: in this case it always means "M1 is stamped" |
| 15 | 1.5, H2 | "After the first strip of the lamp" | "When the hum strip M1h is printed" |
| 16 | 1.5, H3 | "After H1" | "When H1 was tapped" |
| 17 | 1.5, H4 | Active "after the key I1 is taken". Gives "EMF meter, handbook". | Active when H1 was tapped. Locked until the key is used. Gives the EMF meter. A note says why, and that the handbook is a tab of the journal. |
| 18 | 1.5, H5, H6, H7 | "After M1" | "When M1 is stamped" |
| 19 | 1.5, H8 | "Opens after M1" | Active when H1 was tapped. Opens when M1 is stamped. |
| 20 | 1.5, H15, H16 | "after pane 1", "after pane 2" | "when pane 1 (P1) is lit", "when pane 2 (P2) is lit" |
| 21 | 1.5 | H5 80/55, H8 90/45, H15 82/35, H16 92/50 | H5 70/62, H8 80/45, H15 70/33, H16 80/50 (see part 2) |
| 22 | 1.5, close-ups | A list of things in words | A table of 7 things with id, position, kind, "active when", tap text and what it gives. K5 is only the view of puzzle Z1. |
| 23 | 1.6, I4 | "Turned: a little sugar on the end." | The final text: "A little cake sugar sticks to the end." |
| 24 | 1.7 | "Cards (12)". The hum strip "is not an extra card". | "Cards (12, and the hum strip)". New row M1h with its name and text. 13 entries in the data. |
| 25 | 1.7, C0, C2, W1, W2 | One time, in short words | C0 has two times. C0 and C2 have months without a day. W1 and W2 store the date 28 June 1968. |
| 26 | 1.7 | - | Notes: "Paper" is the kind "things and papers". C0 is the call card. The hum strip is a third entry in group 1. |
| 27 | 1.8 | - | The source of the cap is active when M1 is stamped. Each source lies on its hotspot. |
| 28 | 1.10 | "The ghost answers 3 questions. ... after a new card or a room change." | "3 questions per visit", the rest line, and when a new visit starts. Wave ends as numbers. |
| 29 | 1.13 | Pair table without a kind | New column "Kind" for all 46 pairs. A sentence says when the table opens (when V1 is found). |
| 30 | 1.14 | "Pane 1", "is heard", "is read" | "Pane 1 (P1)" and so on. "is found". A row "Pair lines" in each pane. Pane 2 has one: W1 + V1. |
| 31 | 1.17 | The line of W1 + V1 had no name | It is called a pair line |
| 32 | 1.18 | Columns: goal line, done when, 3 hints. Order G1 to G16. | New columns: "active when", "done when", "about". Order: G4, G6, G7, G5. G7b is optional. G16 is about the whole Farewell and is done when the Farewell is finished. |
| 33 | 1.18 | G6 "Put the torn paper together." G2 hint 1 named the wooden case. G8 hint 1 said "Alma is crossed out." | G6 "Find the torn paper. Put it together." New first hints for G2 and G8. A list says why each goal can be done when it is shown. |
| 34 | 1.19 | "F2 and F3 are also accepted and open V1" | F2 and F3 are accepted, and the game plays the action of V1. All three set-up steps are of the kind "object". |
| 35 | 1.20, 1.21 | Handbook pages without a condition. Loose lines. | Each page has "opens when". A new table of 5 free lines, with the moment for each. |
| 36 | 1.22 | G5 at 3:50. The table opens at 8:30 without a reason. | G6 at 3:50. At 8:30: V1 is found, the table opens, G5 is shown. A note says what is not data yet. |
| 37 | 2.1, 2.4 | id `case_01_soup_prize`. "21 cards". "Pane 1 lit". | id `s01`. "21 cards (2 optional) and 2 hum strips". "When pane 1 (P1) is lit". |
| 38 | 2.5 | "Positions are for the artist." Close-ups in words. | The screen rule. Clear words for H23, H25, H35. A table of 13 things in the close-ups, with id, kind, "active when", tap text and what it gives. |
| 39 | 2.7, 2.8, 2.10 | One replaced view. "After P1". No radio limit. | New rows M1h and M2h. "When Z1 is done". Wave ends as numbers, the limit and the rest line of Berta. |
| 40 | 2.13, 2.14, 2.16 | Pair table without a kind. Panes without ids. | Column "Kind". "Pane 1 (P1)" and so on. This case has no pair lines. The kinds of the set-up steps. |
| 41 | 2.19, 2.25, Part 4 | Goals with "done when" only. Loose words for pages. | Goals with "active when", "done when" and "about". 4 optional goals. G12 and G16 are also done when their pane is lit. Clear conditions for the pages. A table of 3 free lines. New checks, decisions and open points in Part 4. |

### 02_GAME_DESIGN.md (24 changes)

| # | Section | Before | After |
|---|---|---|---|
| 1 | Top | Version 2.5 | Version 2.6, with a list of changes |
| 2 | 2, row 3:50 | Goal "What does it want with this lamp?" | Goal "Find the torn paper. Put it together." |
| 3 | 2, row 5:00 | The wiped line | Also the torn paper. The lamp question comes when the table opens. |
| 4 | 3.4 | Only "one short sentence at the top" | Which goal is shown. Optional goals show only in the journal. |
| 5 | 4.1 | - | A hum strip is counted apart: "12 cards and the hum strip" |
| 6 | 6.4, point 4 | "3 questions, then it gets quiet" | "3 questions per visit", the rest line, a stored limit |
| 7 | 7.1 | The old view is on the back | Also: in the data the old view is its own entry |
| 8 | 7.3 | 7 replies of the table | New reply: "a line of its own" |
| 9 | 7.4 | The opening rule only in words | In the case file it is a plain condition |
| 10 | 7.5, point 5 | The reason belongs to an open answer | Also: a pair line, and it wins |
| 11 | 7.7, start | "It has 16 cards." | "16 cards and the hum strip". A table: kind cold, chapter 2, year 1930, 15 minutes, mood night, no goals, no beats. The date of the fog. |
| 12 | 7.7, group 1 | "8 cards". The first strip had no name. | "8 cards, and the hum strip M2h", with its text |
| 13 | 7.7 | "After the first finding" | "At least one finding". Pane 1 opens at the same moment. |
| 14 | 7.7, W2 and W3 | "Lamp", "Duty sheet or log" | The cards are named: M2 (also as M2h) or V1. C1, or the log as C6 or V2. |
| 15 | 7.7, beats | No number is shown | Also: the ghost has no beats in the data. The radio limit and the rest line of Nell. |
| 16 | 7.7 (new part) | - | "The things to tap": 13 things with id, kind, tap text and what each gives. The puzzle with its code and its "how it works". |
| 17 | 7.7 (new part) | Only days of the week | "Card times": real dates for 8 cards. V2 has two times. |
| 18 | 7.7, the table | Pairs without a kind | A kind for each reply |
| 19 | 7.7, pane 1 | No opening rule. Lines only by pair. | "Opens when: at least one finding". Lines of the open answers. The 4 old lines are marked as pair lines. |
| 20 | 7.7, pane 2 | "W2 is heard". Lines only by pair. | "W2 is found". Lines of the open answers. 2 pair lines. |
| 21 | 7.7, pane 3 | No opening rule. Lines only by pair. | "Opens when: pane 2 is lit". Lines of the open answers. 1 pair line. |
| 22 | 7.7, goodbye | Only what happens | All words: the options, the wrong tries, Nell's answers, 6 hints, the last words, the results text, the letter |
| 23 | 9.3 | - | One "show" action for each belief. One kind for each set-up step. |
| 24 | 16.1, 16.2, CR11 row | The old lists | The new data: a ghost without beats, a room's own mood, two times on a card, the radio limit, "own line" pairs, pair lines, optional goals, handbook pages, free lines, "at least n findings", "the Farewell is finished". The hum strip in the groups. |

## 2. Positions that moved

A 16:9 screen shows x from 240 to 2160 of the 2400-wide room. The director's rule is: everything inside 300 to 2100. I kept every tutorial area inside 400 to 2000. This is the "middle 1600" of 03, section 3.2, so both rules hold. An area is 160 x 160.

| Thing | Before (percent) | After (percent) | After, middle in pixels | Why |
|---|---|---|---|---|
| H8, door to the back room (R1) | 90 / 45 | 80 / 45 | 1920, 486 | Its right half was off the screen |
| H5, coat stand (R1) | 80 / 55 | 70 / 62 | 1680, 670 | The door now stands where it was |
| H16, stairs door with the sign (R2) | 92 / 50 | 80 / 50 | 1920, 540 | It was fully off the screen |
| H15, tall cupboard (R2) | 82 / 35 | 70 / 33 | 1680, 356 | It reached x 2048, and the door moved beside it |
| Meter source of the sign (M3) | 2208, 540 | 1920, 540 | - | It lies on H16 |
| Meter source of the cap (M4) | 1920, 594 | 1680, 670 | - | It lies on H5 |

**Checked and not moved:** all other 17 hotspots of the tutorial have their middle between 20 % and 80 %, so they are inside. No two areas overlap. The 7 things in the close-ups and the two UV frames of the test file are inside. Story case 1 has no positions yet.

**Ferry House (test file only, 02 gives no positions).** `office_door` lies at x 2100 to 2300. It is outside and must move. One place that does not touch the tool shelf: x 1900, y 180, 200 wide, 400 high. All other areas and the three meter sources are inside 300 to 2100.

## 3. Decisions I took myself

| # | Point | Decision | Why |
|---|---|---|---|
| 1 | "After M1" | In the tutorial it always means: M1 is stamped. The test file used "printed" for H5, H6, H7, the rent book and the cap. | One moment ends the guided part. The game asks for the stamp at once when the strip is printed, so the player sees no difference. |
| 2 | H4 | Active when H1 was tapped. Locked until the key is used. The "locked" line shows before that. | A thing that says "Locked" must be there to be tapped. The line is a fair clue for the key. |
| 3 | The handbook | Not a thing to get. The case gives only the meter. | The handbook is a tab of the journal (02, 7.1), and its pages open one by one. |
| 4 | G2, hint 1 | "Look in the desk. Read the letter, then try the drawer." | The hint must not send the player to the locked case. |
| 5 | Order of the goals | G4, G6, G7, G5. The goal ids did not change. | F1 needs the table. The teaching order (02, 12.2) opens the table after the UV step. |
| 6 | When the table opens | In the tutorial: when V1 is found | The script had the moment but no rule |
| 7 | G6, goal line | "Find the torn paper. Put it together." (37 characters) | G6 is now the first goal in the back room. The player has not seen the paper yet. |
| 8 | G8, hint 1 | "Read and measure the apron on the hook. Who paid the rent after 1968?" | Pane 1 opens only with the apron. The old hint was true only when the pane was open. |
| 9 | Story case 1, G12 and G16 | Also done when their pane is lit | The pane can be lit without F5 or F8. The goal line must not ask for them after that. |
| 10 | Story case 1, hum strips | Two: M1h (ladle) and M2h (hook) | 2.8 says "the same" for the hook. So both print a strip under the hood. |
| 11 | Point 12: "Lamp + What happened?" | W2 is given for M2 (also while it shows the hum strip) and for V1. W3 for C1, C6 and V2. | W2 is on the main path, so every card of the lamp must work. The proof tables stay true. |
| 12 | Point 13: the call of the tutorial | C0 is the call card, but it is found in the desk | 06 already works like this. Rule 2 now says it. |
| 13 | Point 14: the set-up of the tutorial | All three steps are "object" | One step, one kind. "It is on" is part of the picture. |
| 14 | Point 15: F2 and F3 in belief 1 | A belief has one "show" action, that of its first right card | One rule for every case. No new data. |
| 15 | Kinds of table reply | By the words of each line. The tutorial has 11 known already, 1 seems to fit, 25 own line, 9 to the lantern. | These are the kinds that the test file has now. |
| 16 | Ferry House, lantern | The 9 lines of 02 stay: 7 are pair lines, 2 are the kind rule. New lines for each open answer. | The old lines are true only for their pair. |
| 17 | Ferry House, dates | The fog night is Thursday 13 to Friday 14 November 1930. The week is Monday 10 to Sunday 16. Saturday is the 15th. | Checked with a calendar. V1 and W1 have no time on purpose. |
| 18 | Ferry House, things | The ids, kinds and "which thing gives which card" of the test file are now in 02. The code is 3 5 2. | So the test file and the document agree. |
| 19 | Things in close-ups | The tutorial has 7 with the ids of the test file. Story case 1 has 13 new ones. | 06 gave no ids. |
| 20 | Dates of the tutorial cards | C0 has two times. A month without a day is allowed (C0, C2). | The cards give no day. A stored day would say more than the card. |

## 4. The 48 placeholders

All have final English words now.

- **Tutorial (7), in 06:** the tap texts of `K1_letter`, `K1_drawer`, `K1_rent_book` and `K4_candle` (1.5), the turned side of I4 (1.6), the name and the text of M1h (1.7).
- **Ferry House (41), in 02, 7.7:** the results text, the last words and the letter (3). Both switch texts, 9 tap texts and the line of the closed door (12). "How it works" of the puzzle (1). 5 lines "the proofs cross out your answer" and the open line of answer a in pane 3 (6). 6 options and 3 wrong tries of the set-up (9). For each belief: the answer, the wrong-card line and 3 hints (10).

Limits: goal lines have 45 characters or less, hints 90 or less.

## 5. What changes data that is already in the test files

**`quiet_clerk.json` and its text file**
1. Areas: H5 to x 1600, y 590. H8 to x 1840. H15 to x 1600, y 276. H16 to x 1840. Source of the sign to 1920, 540. Source of the cap to 1680, 670.
2. "M1 is stamped" and not "has M1" for: H5, H6, H7, the rent book in K1, the source of the cap.
3. H4: active when H1 was tapped (it was: has the key).
4. Goals: the order is G4, G6, G7, G5. G5 is active when V1 is found. G7b is optional and active when V1 and C3 are found. G8 is active when F1 is found. G16 is about the whole Farewell and done when the Farewell is finished.
5. Texts: the line of G6, hint 1 of G2, hint 1 of G8, the 7 placeholders.
6. New: the pair line W1 + V1 in pane 2, the rest line of the voice, 5 handbook pages with conditions (Longing, Beats, Fresh and old, Table, Voice), the free lines `after_goodbye` and `alma_note`, the mood "night" for R3, the second time of C0 and the time of C2.
7. The kinds of the 46 pair notes already agree.

**`ferry_house.json` and its text file**
1. `office_door` must move inside the screen.
2. Pane 1, the office and its door open with "at least 1 finding".
3. The ghost has no beats.
4. 8 cards get a time. V2 has two.
5. Texts: the 41 placeholders. The keys `open.<answer>` get the new lines of the open answers. The 7 old lines become pair lines. The notes of single cards go; each pane has one default note.
6. Radio: W2 also for V1 and for the hum strip M2h. The limit and the rest line.

## 6. What I could not fix

1. **YAML or JSON** (point 16 of the findings). 04 and 03 want a YAML file. No tool reads YAML yet. Both documents are outside this task.
2. **The teaching script as data** (left for later, as told). "Help" and "alone", the two shapes at the first stamp, the hint button that glows once, and the table that opens with M1 on it are still only words in 06, 1.22.
3. **A "paper" kind of proof** (left for later, as told). 06 still writes "Paper" in the card tables. A note says that it is the kind "things and papers".
4. **The "silent" line of one room.** Story case 1 has its own line for a measure in R4, R5 and R6 (06, 2.4). The data has one such line for the whole case. It is listed in 06, 4.3.
5. **The Ferry House is not a true cold file.** It has 2 rooms and no choice about kindness. 02 now says so. I did not add rooms or a choice, because that would change the example.

## 7. Still unclear, for the director

1. **300 to 2100, or the middle 1600?** 03, section 3.2 says that all clues and doors are in the middle 1600 pixels (400 to 2000), and that the tool refuses others. The decision for D12 says 300 to 2100. The tutorial now fits both. In the Ferry House test file the duty sheet (300 to 500) and the tool shelf (1750 to 2050) fit only the wider rule.
2. **The goal at 3:50** is now about the torn paper. The lamp question comes at 8:30. If the owner wants the lamp question first, the table must open earlier, and the teaching order of 02, 12.2 must change.
3. **Does a new visit also start with a new card?** I kept both ways of 02: a new card, or coming into the room again.
4. **Story case 1 was never written as data.** Its new tables (13 things in close-ups, goals, hum strips) are not tested by a file yet.
