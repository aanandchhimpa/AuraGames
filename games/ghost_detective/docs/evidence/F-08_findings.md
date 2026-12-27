# F-08: what the two real cases showed

Task F-08 wrote the Ferry House (02, 7.7) and the tutorial (06, Part 1) as data files. Both load, have no link problem, and their text files have every required key. This list says where the written design could not be stored, and where the documents do not agree. The error texts are those of `case_core` at commit d864456.

## A. The design needs it, the model cannot hold it

Most important first.

1. **A lantern line for a pair of proofs (02, 7.7).** 02 gives the detective's line for a pair: "C1 + V2: Ivo locked up on Friday. But Tobin landed at 11.40 at night." 9 such lines in 3 panes. The text keys have a line for an open answer (`panes.<p>.open.<a>`) and a note for one card (`panes.<p>.notes.<c>`), but none for a pair. A key such as `panes.P1.pairs.C1_V2` is refused by `expectedTextKeys(...).allows`. Stored as: the line of the first open wrong answer, or the note of one card of the pair. Two lines then say things that are true only with the other card of the pair.
2. **A tap that does something (06, 1.5, H1).** The first tap on the desk lamp turns the light on. A `story` hotspot has no effect: `rooms[0].hotspots[0].effects is an unknown key`. Stored as trigger T1 with `when: {"hotspotTapped": "H1"}` and `setSwitch`. It works, but the link is not visible at the hotspot. A `target` on a story hotspot is accepted without any check and does nothing.
3. **The handbook as a thing to get (06, 1.5, H4: "Gives: EMF meter, handbook").** `gives[1].id is "handbook", but must be one of: emf, uv, radio, memoryGlass, lightFilters, secondWand, longAerial, findingSlot`. Left out. The handbook pages of 06, 1.21 have no place in the case either: their text belongs to `common.json`, and only "House hum" and "Silence" say when they open.
4. **A table reply that is neither "known already" nor "seems to fit" (06, 1.13; 02, 7.7).** Examples: "Two silent things. The apron was worn every day. Was the cap?", "Look at the days." `pairNotes[1].result is "ownLine", but must be one of: knownAlready, seemsToFit, toLantern`. Stored as `knownAlready` with a `line`. 24 of the 46 notes of the tutorial are of this kind.
5. **Text of the case that has no key.** The ghost's line after 3 questions ("...enough... I am not used to this...", 06, 1.10), Nora's "Silence is also an answer." after the goodbye (1.19), the line "Add one more proof" of a folded pair with its case words ("They did not forget.", 1.17), the note in Alma's hand and the seven dots (1.20). All are left out.
6. **The radio answers only 3 questions, then waits for a new card or room (06, 1.10).** No field: `answerLimit is an unknown key`. Left out.
7. **A goal about the whole Farewell (06, 1.18, G16).** `goals[16].about is "farewell", but must be one of: room, hotspot, card, puzzle, finding, pane, belief`, and `goals[16].aboutId is missing: a goal about a belief must name it`. Stored as a goal about belief B1. The hints of B2 are then reached only through the belief itself.
8. **"The Farewell is finished" as a condition.** There is `farewellStep` with a number, and no document says if step 5 means "the gesture has started" or "is done". `doneWhen.farewellDone is an unknown key`. Stored as `{"farewellStep": 5}`.
9. **A goal that is "an open question, not a must" (06, 1.18, G7b).** `goals[7].optional is an unknown key`. Stored as a normal goal that is active together with G8. No document says which of two active goals the goal line shows.
10. **"After the first finding" (02, 7.7).** No condition for "any finding": `opensWhen.hasAnyFinding is an unknown key`. Stored as `any` over all four findings. It works, but a new finding must be added by hand.
11. **Fields that are required and that the case does not have.**
    - `ghosts[0].beats is missing`: the Ferry House shows no beats (02, 7.7). Invented: 3.
    - `chapter is missing`: the tutorial is in no chapter (03, 5.13). Written: 1.
    - `closingBonus is missing`: the studio tool writes it. Written: 0.
12. **A card with two times (06, 1.7, C0: 3 October 2005, and a Friday in June 1968).** `cards[0].when must be an object, but is a list`. Only the first is stored. The rent book ("until June 1979") has a month and no day; left out.
13. **Times without a date (02, 7.7).** The Ferry House has only days of the week. `When.day` is any text, so `{"day": "Thursday", "toDay": "Friday"}` is accepted, but no document says what form a day has. The Ferry House has no `when` at all.
14. **The wave ends of a voice piece have names in 06 ("flat / two points"), numbers in the model.** `voices[0].pieces[0].leftEnd must be a whole number, but is a string`. Numbers invented. The dial has no unit in 03: 06 says 0 to 100, `small_case.json` uses 310 and 655.
15. **The light of one room (06, 1.4: R3 is "early night").** A case has one `mood`. `rooms[2].mood is an unknown key`. Left out.
16. **The guided steps of 06, 1.22.** "Help" and "alone", the choice of two shapes at the first stamp, the hint button that glows once, the table that opens with M1 on it: none of this is data. `limitTaps` was not needed, because `activeWhen` already says what can be tapped.
17. **`ProofKind` has no "paper".** `cards[0].proof is "paper", but must be one of: thing, meter, light, radio, glass`. This is right by 02, 7.4 (things and papers are one kind), but 06, 1.7 and 02, 7.7 write "Paper" and "Thing" as two kinds in their tables. Stored: `proof: thing`, and `kind: paper` or `object`.

## B. The documents are unclear or do not agree

1. **The id of the tutorial.** 06, 1.1: `case_t_quiet_clerk`. 03, 2.2: `t00`, and no title in an id. Written: `t00`. (The model accepts the id of 06.)
2. **P means puzzle in 06 and pane in 03.** 06 has puzzles P1, P2 and "pane 1". 03, 2.2 has `P1` (pane) and `Z1` (puzzle). Written: puzzles `Z1`, `Z2`, panes `P1`–`P3`.
3. **12 cards or 13.** 06, 1.7: the first strip of the lamp "is not an extra card". 03, 5.6: the hum strip is its own `EvidenceCard`. Goal G3 ("first strip") and hotspot H2 ("after the first strip") need it as a card, so the file has 13 entries (`M1h`). The Ferry House has 17 for 16. The group of `M1h` is 1, so group 1 has 3 entries, not 2.
4. **Lantern lines: by answer or by pair.** 02, 7.5 and 06, rule 6 say that the reason belongs to an open answer. 02, 7.7 still gives it by pair (A1).
5. **When pane 1 of the Ferry House opens.** 02, 7.4: with at least one valid proof. 03, 5.9, the example: `{"hasFinding": "F1"}`, which is not a valid proof alone. Pane 3 has no rule in 7.7. Written: the example of 03, and "pane 2 is lit".
6. **The kind of the Ferry House.** 02 does not say. It has 2 rooms like a house file, but 2 beliefs and a set-up, which a house file must not have (02, 9.3; 03, 5.16). Written: `cold`. It has no address.
7. **"After M1" (06, 1.4 and 1.5).** Room R2 opens "after M1 is stamped". H8 "opens after M1". H5, H6, H7 and the rent book are active "after M1". Printed or stamped? Written: stamped for the door and the room, printed for the others.
8. **The order of the goals.** The table of 06, 1.18 has G5 (finding F1) before G6 and G7. The script of 1.22 gives G5 at 3:50, but the table opens only at 8:30, after G6 and G7. So G5 cannot be done when it is shown. 06 gives "done when" for a goal, but never "active when". Written: a chain in the order of the table.
9. **H4 is active "after the key I1 is taken", but it has a text for "locked".** With the key in the bag the case is already as good as open. Hint 1 of G2 sends the player to the case before the key. Written as 06 says.
10. **Things inside close-ups have no ids, kinds or places (06, 1.5).** 7 hotspots were invented. Three of them need a tap text that 06 does not give.
11. **Places at 90 % and 92 % of the width (H8, H16, and the EMF source of the sign).** 03, 3.2: a 16:9 screen shows only the middle 1920 pixels, 240 to 2160. H8 has its middle at 2160 and H16 at 2208. Both doors are cut or out of sight there.
12. **"Lamp + What happened?" (02, 7.7, W2).** The lamp is the strip M2, the hum strip and the photo V1. Written: M2 only. "Duty sheet or log" for W3: written for C1, C6 and V2.
13. **Which cards of the tutorial are "the call".** 06, rule 2 calls C0 the call. But C0 is found in the desk, it is in group 1, and it is not known at the start. Written: `kind: call`, not `startsKnown`.
14. **The set-up of the tutorial Farewell** moves the lamp and the coat stand from R1 to R2. `SetupKind` has `place`, `light`, `object`. "The lamp on the round table (it is on)" is all three. Written: `object`.
15. **F2 and F3 "are also accepted and open V1" (06, 1.19).** `rightCards` holds them, but `showWith: uv` says nothing about a finding that is shown as its card V1.
16. **04, row F-08 and 03, 5.1 want `content/cases/ferry_house.yaml`.** No tool reads YAML yet (F-20). Only JSON was written.

## C. What worked without a problem

A lock with a key, a lock with a puzzle and a close-up behind it on the same area, an item that opens a puzzle, an item only for the Farewell, a machine that waits for a pane, a door that the meter reads, the hum strip with `replaces`, a card that changes its name, a silent source with a weak hum and its own line, two answers that give one card, a first proof, a finding made from a finding, the wrong-card lines of the Farewell, and all hints. The valid pairs of all six panes follow from the cross-outs, and the table "without EMF / UV / radio" of 02, 7.7 comes out as written.
