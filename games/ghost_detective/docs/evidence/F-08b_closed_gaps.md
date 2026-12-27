# F-08b: the gaps of the first two real cases, closed

Task F-08b built the director's 14 decisions on the list in `F-08_findings.md`. The code is in `packages/case_core`, the rules are in `03_ARCHITECTURE.md`, sections 5 and 8.4. The tests of the new fields and rules are in `test/closed_gaps_test.dart`. The test run is in `F-08b_dart_test.txt`: 860 tests pass (803 before).

## 1. What was built

| # | Decision | In the model | Finding of F-08 |
|---|---|---|---|
| 1 | Lantern line for a pair of proofs | Optional text key `panes.<p>.pairs.<a>_<b>`, ids in the order of the file. `pairLineKey` gives the key. | A1, B4 |
| 2 | A tap that does something | Still a trigger on `hotspotTapped`. A `target` on a `story` or `item` hotspot is a link problem. | A2 |
| 3 | Handbook | `CaseFile.handbookPages`: `{id, opensWhen}`. Text `handbook.<id>.title` and `.body` are required. | A3 |
| 4 | Table reply of a third kind | `PairResult.ownLine`. It must have a `line`. | A4 |
| 5 | Free lines | Effect `{"say": "<id>"}`, text key `lines.<id>`. | A5 |
| 6 | Radio limit | `RadioMessage.askLimit` (1 or more), text key `voices.<v>.rest`. | A6 |
| 7 | Goal about the Farewell | `GoalFor.farewell`, without `aboutId`. | A7 |
| 8 | "The Farewell is finished" | Condition `{"farewellDone": true}`. 03 says: `farewellStep` n means step n has been reached. | A8 |
| 9 | Optional goal | `Goal.optional`. Rule in 03, 5.10: the goal line shows the first active goal that is not optional. | A9 |
| 10 | "After the first finding" | Condition `{"findingsAtLeast": n}`. | A10 |
| 11 | Fields that a case may not have | `beats` may be 0. `chapter` may be 0 for kind `tutorial` only. `closingBonus` is 0 if it is missing. | A11 |
| 12 | A card with more than one time | `EvidenceCard.when` is a list. JSON: one object, or a list. | A12 |
| 13 | Dial unit | `dial`, `leftEnd`, `rightEnd`: 0 to 100, else an error of reading. `small_case.json` and one test used other numbers and were changed. | A14 |
| 14 | Room light | `Room.mood`, default: the mood of the case. | A15 |

New in the code, and not in the list of decisions, because a decision needed it:

- **`findTextProblems(caseFile, keys, file:)`** checks the keys of a text file against `expectedTextKeys`. Decisions 1 and 5 ask for link problems about text keys ("a `lines.*` key that no effect names", "both cards exist and the pane exists"). The link check of a case does not see the text file, so these problems come from this function. It also reports every other missing or unknown key.
- **`CondFacts.farewellDone` and `CondFacts.findingsCount`**: the state answers the two new conditions through them.

## 2. Small rules that I added myself

A reviewer should look at these. Each has a test.

1. **`farewellDone` accepts only `true`.** The decision says "true/false". `{"farewellDone": false}` would be a NOT, which 03, 5.2 refuses, and it would be the only condition that goes from true to false. So `false` is an error of reading ("must be true"), like `freeTaps`.
2. **`farewellStep` and `farewellDone` in a case without a Farewell** are a link problem, and so is a goal about the Farewell there.
3. **`findingsAtLeast`** below 1 is an error of reading. Above the number of findings of the case it is a link problem.
4. **`beats` 0 with `showBeats: true`** is a link problem. `beats` below 0 and `chapter` below 0 are errors of reading.
5. **`closingBonus` 0 is not written** by `toJson()`, so a file does not grow when it is read and written. 03, 5.1 names this one "default 0" field.
6. **`askLimit` on a station** is a link problem, and a letter must have none.
7. **A goal about the Farewell with an `aboutId`** is a link problem. Its three hint keys are optional (for the time before the first belief). In the Farewell the belief that is open gives the hints.
8. **Two pairs that give the same pair name** are a link problem (`a_b` with `c`, and `a` with `b_c`). An id may hold a `_`, and the key joins two ids with `_`.
9. **A pair line also stands for a fold.** The decision says "shown instead of the open-answer line". 02, 7.7 gives two of its pair lines for pairs that fold into a finding (C1 + M2, W3 + V2), and 06, 1.17 has "They did not forget. Add one more proof." So 03, 8.4 says: the pair line is shown in step 5 in place of the open-answer line, and in step 2 as the case's own words for the fold.
10. **The pair key orders cards before findings.** The decision says "in the order of the case's card list". A pair may hold a finding, so findings follow, in the order of their list.
11. **A list of times with one entry is written as the object**, and an empty list is read as no time.
12. **`openHandbook` is not tied to `handbookPages`.** It may open a page of this case or of an earlier one, so it is still "left to S10".

## 3. The two real cases after the change

**Ferry House**
- The ghost has `beats` 0 (was: 3, invented).
- The office and its door open with `{"findingsAtLeast": 1}` (was: `any` over four findings).
- 7 lines of 02, 7.7 are pair lines now: pane 1 C1 + M2, C5 + M5, C2 + W1, C1 + V2; pane 2 C9 + V1, W2 + C1; pane 3 W3 + V2. The other two of the nine lines (W2 + W3, C0 + C1) are the standard line "Bring one other kind of proof" and need no key.
- The notes of C1, M2, C2 and W1 in pane 1 are gone: they said what is true only for the pair. The note of F2 stays.
- The 5 open-answer lines that had held a pair line are placeholders now. 02 gives no line for an open answer of this case. So the file has 46 `TODO:` texts (was 41).
- C2 + V2 ("Look at the days.") is `ownLine`. C1 + F3 ("Yes. Ivo helped on a night that was not his.") stays `knownAlready` with its line: it says yes.
- `closingBonus` is left out.

**Tutorial**
- `chapter` is 0.
- R3 has `mood: night` ("early night"). R2 is "warm" in 06, which is no value of `Mood`: left as the mood of the case.
- C0 has two times: `2005-10-03` and `1968-06`.
- The voice has `askLimit: 3` and the line `voices.W1v.rest`.
- 25 of the 46 pair notes are `ownLine`; 11 are `knownAlready`, 1 `seemsToFit`, 9 `toLantern`. (F-08 counted 24. I count as "own line" every reply that does not say "yes" or "I knew that": `jp_is_jory`, `two_silent`, `only_different`, `a_can_be_alma`, `two_facts_jory`, `this_sign`, `a_secret`, `f1_nothing_new`. `a_secret` starts with "Yes" but sends the player on, so it is in.)
- G7b is `optional`. G16 is about the Farewell and is done at `farewellDone`.
- 7 handbook pages of 06, 1.21: `house_hum` opens with the first strip (M1h), `silence` with the first zero (M2 or M4), the other five have `{}`. The page ids and titles are mine. A text with "/" in 06 has a new line.
- The four texts that F-08 left out:
  - "...enough... I am not used to this..." is `voices.W1v.rest`, not a free line: decision 6 gives it this key.
  - "They did not forget. Add one more proof." is the pair line `panes.P2.pairs.V1_W1`, not a free line: a trigger cannot say "this pair was folded in the lantern".
  - "Silence is also an answer." is the free line `lines.silence_answers`, said by trigger T7 at `farewellDone`.
  - The note in Alma's hand is the free line `lines.alma_note`, said by trigger T8 at `farewellDone`.

## 4. Still a workaround, or still invented

- **T1** turns on the light at the first tap on the lamp. This is the form that decision 2 keeps. The link is still not visible at the hotspot.
- **The moment of Alma's note** (06, 1.20) is not given. T8 fires with T7 at the end of the Farewell. The seven dots are a picture and are not stored.
- **`{"day": "1968-06"}`** for "a Friday in June 1968": `When.day` is any text, and no document gives the form of a day without a date (see "Later").
- **The wave ends** are still invented numbers (06 has names: "flat / two points"). They are inside 0 to 100.
- **5 open-answer lines of the Ferry House** are placeholders (section 3).
- **The handbook page a trigger opens** (`openHandbook`) and the page that becomes readable (`handbookPages`) are written twice in the tutorial, with the same condition. A test holds them together.
- **F2 and F3 "open V1"** in belief 1 (finding B15) and the kind of the set-up steps (B14) are as before.
- Everything in part B of `F-08_findings.md` (the documents do not agree) is as before. This task changed no document but 03.

## 5. Later (decision 15, not built)

- **The teaching script** of 06, 1.22: "help" and "alone", the choice of two shapes at the first stamp, the hint button that glows once, the table that opens with M1 on it (finding A16).
- **Times without a date**: the Ferry House has only days of the week, and the rent book has a month and no day (findings A12, A13). The Ferry House still has no `when` at all.
- **A `paper` kind of proof** (finding A17). `ProofKind` keeps `thing` for papers and things.
