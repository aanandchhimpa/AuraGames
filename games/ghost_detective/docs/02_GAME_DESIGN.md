# Game design

Version 2.6, 2026-12-27. Written by the Game Designer. Version 1 was 2026-12-26.

**Changes in version 2.6** (task D12: the faults found when the first two cases were written as data, `evidence/F-08_findings.md`. The full list is in `evidence/D12_changes.md`.)
- 7.7: the Ferry House is now also a complete test case: its kind, year and length, real dates, the rule for each pane, every tap text and every line of the goodbye. It has 16 cards and the hum strip. The story, the cards and the valid pairs did not change.
- 7.5 and 7.7: a lantern reply may belong to one pair of proofs. A pair line wins over the line of the open answer.
- 7.3: the table has a fourth reply, "a line of its own".
- 6.4: the radio answers 3 questions per visit, and each voice has one rest line.
- 3.4: which goal the goal line shows, and optional goals.
- 2: the goal at 3:50 is now the torn paper (06, 1.18).
- 9.3: one "show" action for each belief, and one kind for each set-up step.
- 4.1, 7.1, 7.4, 16.1 and 16.2: small words for the hum strip, the opening rule of a pane and the new data.

**Changes in version 2.5** (from the review of the data model): 7.5 (two proofs of one kind), 9.4 (the meter after the goodbye), 10.4 and 11.1 (no skip for second-hand objects and board steps), 16.2 (two new conditions).

**Changes in version 2.4** (contradictions between the documents, decided by the director)
- 10.2 and 17.2: puzzle codes are fixed in version 1.0. Hints may be fixed text. Changing codes are a "Later" idea (17.4).
- 9.3 and 9.4: a Farewell can be with a living person (story case 9).
- 13.1: the settings have a vibration switch. 13.2: the right column needs 1016 px.

**Changes in version 2.3** (numbers and wording only, from `07_ECONOMY.md` section 12.2)
- 9.5, 10.2–10.5, 11.1, 11.3, 11.6, 14.1, 14.2 and 14.4 now show the amounts, prices and limits of 07. If the two ever differ, 07 is right.
- 11.7: `08_SERVICES.md` already uses the list of 30 achievements in this document. The old note about a shorter list is gone.

**Changes in version 2.2** (from `06_CASES.md` 2.1 and `08_SERVICES.md` 2)
- 13.1: screen 29 "Save conflict" is removed. The game merges saves without asking (08, section 2.3).
- 7.5: if only one wrong answer is open, the lantern shows only the line of that answer.
- 7.5: a refusal is never a counted try when the only open wrong answer needs one more witness.
- 7.4 and 11.4: a step of the big board may use proofs of one kind only.
- 6.2: law 6 of the story bible is in the handbook from chapter 1.
- 4.1: an optional finding does not count in the 6–8 findings.
- 14 and 9.5: `07_ECONOMY.md` section 5 is the only list of ad places. The table of ad places here is now only a short pointer. The old note about 10 minutes in 08 is gone.
- 13.2: `09_UI_STYLE.md` checked the two side columns. They fit.

**What changed in version 2.1** (after the second paper playtest, `research/T2_paper_playtest.md`)
1. **The worked example is repaired** (7.7). Pane 2 has only one fair answer now. The night of the death is exact. Three cards without a job are gone. 16 cards, not 19.
2. **The lantern shows what is still open** when a proof is refused (7.5). It does not say if the chosen answer is right.
3. **Three new case-writing rules** (7.8): one meaning for each key sentence (CR13), a job for every card (CR14), and an answer to the pair that most people offer (CR15). CR3 and CR9 are stricter. New checks in 16.4.
4. Beats are shown only when a case needs them (6.2). Players can pin cards (7.1).

**What changed in version 2**
1. **Case-writing rules are new** (7.8). The paper playtest (`research/T1_paper_playtest.md`) showed that the old example could be solved from one paper, that wrong answers were not tempting, and that the EMF meter was not needed. The rules and the automatic checks (16.4) now prevent this.
2. **The worked example is rewritten** (7.7). It has a table that proves that it follows the rules.
3. **The two table stamps and the zero reading have exact meanings** (7.3, 6.2). Hard words have plain labels (6.8).
4. **The game is much larger**: 12 chapters, 12 story cases and more than 900 smaller things to solve. The full plan is in `10_CONTENT_SCALE.md`. This document gives the short version and points to it.
5. **Decided by the owner** (no longer open): 13+ only, no failed endings, the haunted office as tutorial, "remove ads" gives all optional rewards free, hint levels 2–3 and skips are free after patience.
6. New ad rule for short files (14.1), new screens (13.1), one tool bag button (13.2), new data fields (16.1), new risks (17.1).

**How to read this document**
- The fixed decisions are in `STUDIO_LOOP.md` section 2. This document does not change them.
- `10_CONTENT_SCALE.md` is called "10" here. When it holds the detail, this document only gives a summary.
- No real person has played this yet. Numbers marked **(start value)** are guesses to test. All amounts, hours and play times are start values, even where the mark is missing. Point amounts come from `07_ECONOMY.md` (called "07" here).
- Names of people, tools and objects are **working names**. No name has been checked for trademarks yet.
- Where I am not sure that something is fun, I say so. The tests are listed in section 12.4.

**The design in one minute**

Three tools answer three different questions:

| Tool | It answers | It never tells you |
|---|---|---|
| EMF meter | What is the ghost **tied to**, and with which feeling? | Who the ghost is |
| UV light | What did **hands** do here, and in which order? | Why they did it |
| Spirit radio | What does the ghost **remember**? | Whether the memory is true |

A ghost never lies, but it can be wrong about one thing. When the ghost's memory and the physical traces do not fit, the player has found what the ghost does not know. The player proves the truth, then gives that truth to the ghost. This is how the case ends.

So the tools make the deduction, and the deduction makes the ending.

**The size:** 12 hand-made story cases, one for each chapter. Around them are 300 shorter case files, 300 parcels and 320 single puzzles. All use the same tools and the same way of thinking.

---

## 1. Vision

1. You are a private detective for a special kind of client: the dead.
2. You enter a warm, strange, slightly crooked house. It is spooky, but you want to stay.
3. You do not fight or catch ghosts. You find out what they do not know.
4. Your tools are instruments. You learn to read them, and you get better at it.
5. **Different 1:** the tools give information you must interpret. They never say "clue here".
6. **Different 2:** the ghost is a witness who can be wrong. You compare its memory with the facts.
7. **Different 3:** the case ends when you help the ghost, using exactly what you proved.
8. The player should feel: "I worked that out myself, and it mattered to someone."

**Audience:** ages **13 and older only** (decided). The detective is a teen or an adult. Death is quiet and in the past. Nothing should look made for small children. Text must still be easy for a 13 year old who reads English as a second language.

### Pillars

Test every later decision against these. If an idea breaks a pillar, change the idea.

| # | Pillar | Test question |
|---|---|---|
| P1 | **Tools inform, the player concludes** | Could we replace this tool moment with a sign that says "clue here"? If yes, reject it. |
| P2 | **The ghost can be wrong, never lying** | Is there a gap between what the ghost believes and what is true? |
| P3 | **Kindness is the win** | Does the ending use what the player proved, to help the ghost? |
| P4 | **Every answer needs proof** | Can the player pass by guessing? If yes, add proof. |
| P5 | **Never lost, never locked** | Can the player see the goal, the unfinished rooms and a free hint right now? |
| P6 | **Respect the player's time and eyes** | No waiting, no ad in play, no tiny objects, no dark screens. |
| P7 | **A few deep systems, many cases** | "Many" means more than 900 things to solve. Ask two questions. Can a new case use this with new data and art only? **And is it new for the player, not only new data?** |

---

## 2. The first 5 minutes, tap by tap

**Decided by the owner:** the tutorial case happens in **the detective's own new office**. The detective has just rented it, and it is haunted. This saves art, because the office is used all the time. It also gives the office a memory. The writer decides the story details.

| Time | Screen | What the player taps | What the player learns |
|---|---|---|---|
| 0:00 | Privacy message, only where the law needs it | One choice | Nothing. We cannot remove this step. |
| 0:10 | Title. One large brass **Play** button. Small **Settings**. | Play | Where to start |
| 0:15 | Story picture 1: a street in the evening, one window glows mint. Two short lines. | Next | Mood |
| 0:25 | Story picture 2: the detective from behind, at a door, with a key and one bag | Next | Who I am |
| 0:35 | The office. Goal line at the top: "Switch on the light." Only the lamp can be tapped. | Lamp | Tap a thing and it reacts. The goal line tells me what to do. |
| 0:45 | The room is bright. The lamp goes off by itself. Then on again. One line: "That is not the wiring. I hope." | Lamp again, or the desk | The first small spooky moment |
| 1:00 | Goal: "Find out what the last tenant left." The desk is a close-up view. | Desk, then drawer | Close-up view and the Back button |
| 1:20 | The drawer holds a small brass key. Label: "Brass key". It flies into the bag. | Key | Picking up |
| 1:30 | Back in the room. A locked wooden case stands on the shelf. | Key in the bag, then the case | Select an item, then tap the target |
| 1:45 | The case opens. Inside is the EMF meter, with a card: "It hears what is still held." | Meter | My first tool |
| 2:00 | The meter is on. A brass wand floats above the finger. The needle moves. | Drag the wand to the lamp and hold it still | The needle shows strength |
| 2:20 | A paper strip prints even teeth. The handbook opens on "House hum: ordinary electricity". | Close | Not every signal is a ghost |
| 2:40 | Goal: "Is there anything under the hum?" The wall switch can be tapped. | Switch, then measure the lamp again | **The first real idea:** remove the false source, then measure again |
| 3:05 | The hum is gone. The needle still rises. The strip shows slow, round waves in groups of two. | - | Something not electrical holds this lamp |
| 3:20 | The strip becomes a card. The game asks: "What shape is this?" Two pictures: Hum, or Longing. Under Longing is the plain label "misses it". | Longing | I interpret the reading, not the game |
| 3:35 | The strip is stamped. A soft mint light appears behind the coat stand, and fades. | - | Good work brings the ghost closer |
| 3:50 | Goal: "Find the torn paper. Put it together." A door to the back room is now open. The map button appears. | Door | Rooms, map |
| 4:10 | The back room. Eight things to tap. Free play begins. | Anything | I am free now |
| 5:00 | The player has probably found the torn paper and a paper with a wiped line. The next goal points to the box with the UV light. The goal "What does it want with this lamp?" comes later, when the table opens (06, 1.18). | - | There is a second tool |

Rules for these 5 minutes:
- No sign-in window. Play Games may sign in silently. A manual button is in Settings.
- No text longer than 2 lines at once. Every story picture has **Skip**.
- Never more than one new thing at a time.

---

## 3. Core loop

### 3.1 One minute: look, suspect, measure, compare

1. **Look:** tap things in the room. Find an object, a paper or something strange.
2. **Suspect:** a small question comes up. "Whose coat is this?"
3. **Measure:** choose the tool that can answer that question. Choosing is part of the thinking.
4. **Compare:** put the reading next to another card. They match, or they conflict.
5. A finding is written. It opens a new question, a new place or a new thing to ask the ghost.

### 3.2 One case

#### Story case: 30–40 minutes

| Part | About | What happens | What the ghost does |
|---|---|---|---|
| 1. The call | 2 min | A client writes or calls. Goal: "Go to the house." | Nothing yet |
| 2. First rooms | 10 min | 3 rooms open. First objects, first readings, 2 puzzles. The people list fills up. | Traces: a moved cup, a lamp, breath on glass |
| 3. **Who is it?** | 6 min | Match readings with people. Light the first lantern pane. | A clear outline |
| 4. Deeper rooms | 8 min | 2 more rooms or places. 2–3 puzzles. Ask the ghost questions. | Pose "lost", then "upset" |
| 5. **What happened? What does it need?** | 6 min | Find the conflict between memory and fact. Light panes 2 and 3. | Colours get warmer |
| 6. The Farewell | 4 min | Give the truth to the ghost. | Pose "at peace" |
| 7. Results | 1 min | Seals, points, keepsake, one line about the next case | - |

Total: about 37 minutes for a player who is thinking. It has 5 natural stopping points.

#### The shorter forms

Shorter files use less of the same loop. The full table is in 10, section 2.5.

| Form | Minutes | What it has | Where it is played |
|---|---|---|---|
| **Story case** | 30–40 | Everything above | 5–7 rooms |
| **House file** | about 18 | 3 lantern panes, 3–4 findings, 1–2 puzzles, a short goodbye | 2–3 rooms of one address |
| **Cold file** | about 30 | Hard. 3 panes, 2 or more ghosts, 2 beliefs in the goodbye. It closes the story of a house. | 4–5 rooms |
| **Odd file** | about 25 | One special rule that breaks a habit. 1–3 panes. | 2–4 rooms |
| **Parcel** | about 6 | 3–5 objects in a box, one question, 1 pane, a closing line | Workbench, no rooms |
| **Cabinet puzzle** | about 4 | One puzzle, no case | Locked cabinet |
| **Daily letter** | about 1 | One reading, one question | Letter box |

A house file in time:

| Part | About | What happens |
|---|---|---|
| The call | 1 min | Two or three lines, then the first room |
| Look and measure | 7 min | 2–3 rooms, all open early. First finding. Pane 1. |
| Deeper | 6 min | One puzzle, questions to the ghost, the conflict. Panes 2 and 3. |
| Goodbye and small results | 4 min | One belief, one gesture, one new page for the house |

### 3.3 Across cases

1. Return to the office. After a story case, put the ghost's keepsake on the shelf.
2. Read the thank-you letter. After a story case, look at the strange seven-beat strip on the big board (section 11.4).
3. **When a story case is finished, two things open at once:** the next story case, and the files of this chapter. So the story never waits for side files.
4. Choose from the desk. **Up to 6 house files** lie there. When 4 are finished, the empty places are filled with new files. There is no clock.
5. An odd file arrives after every 10 finished house files. A cold file opens when all 5 house files of an address are finished (for 36 of the 48 addresses).
6. Parcels and cabinet puzzles of the open chapters are always free to choose.
7. Use points for a decoration or a second-hand object with its own small mystery.

**Chapters.** The game has 12 chapters. A chapter has 1 story case and, on average, 20 house files, 3 cold files, 2 odd files, 25 parcels and about 27 cabinet puzzles. The first cold files come in chapter 3. See 10, sections 2.2 and 2.3.

**How long is it?** Our estimate is about 164 hours, or about 5½ months at 1 hour a day for an average player. Fast players finish sooner. This is an estimate, not a promise (10, section 1.3).

### 3.4 How the player always knows the goal

- **Length label:** every file shows its length before it opens: **short (6 min), evening (18 min), long (30+ min)**. An odd file has the label "evening or longer".
- **Goal line:** one short sentence at the top. It shows for 4 seconds when it changes, then becomes a small paper tab. Tap the tab to see it again.
- **Which goal is shown.** A case has a list of goals in the order of play. Each goal says when it is active and when it is done. The goal line shows the first goal of the list that is active and not done. A goal is never shown before it can be done.
- **Optional goals.** A goal can be optional, for example the question that leads to an extra finding. It is never on the goal line. It shows only in the journal, as an open question.
- **Journal, first page:** the main goal and up to 3 open questions, for example "Who used the lamp last?"
- **Open questions are not orders.** The goal says what we need to know. It does not say which object to tap.
- When the player returns after more than 6 hours, a short "Last time" card shows 3 lines and the current goal.
- **Several files can be open at once.** Each one keeps its own place and its own "Last time" card. The large **Continue** button in the office opens the file that was played last. Other open files have a paper clip on the desk.

---

## 4. Rooms and exploration

### 4.1 Size of a case

| | Tutorial | Story case | House file | Cold file | Odd file | Parcel |
|---|---|---|---|---|---|---|
| Rooms and places | 3 | 5–7 | 2–3 | 4–5 | 2–4 | 0 |
| Tappable things in a room | 5–8 | 6–8, never more | 6–8 | 6–8 | 6–8 | 3–5 objects |
| Close-up views | 4–5 | 8–12 | 2–4 | 5–8 | 2–6 | 3–5 |
| Items that go in the bag | 3–4 | 6–10 | 1–3 | 4–6 | 1–4 | 0 |
| Evidence cards (with readings) | 10–12 | 18–24 | 9–13 | 16–22 | 10–18 | 4–7 |
| Puzzles | 2–3 | 5–6 | 1–2 | 3 | 1–3 | 0–1 |
| Findings | 3 | 6–8 | 3–4 | 6–8 | 3–6 | 1–2 |
| Lantern panes | 3 | 3 | 3 | 3 | 1–3 | 1 |
| Beliefs in the goodbye | 2 | 3 | 1 | 2 | 1–2 | a closing line |

**An optional finding** (the one for the kind truth, 9.4) is extra. It does not count in the 6–8 findings of a story or cold file.

**A hum strip** is extra, too. It is the first strip of a source, with house hum on it. In the data it is its own card entry, and the clean strip replaces it (7.1). We count it apart: "12 cards and the hum strip".

The close-up and bag numbers for files are new start values. The other numbers come from 10, section 2.5.

**The same address comes back.** The town has 48 addresses. A player sees each one about 7–8 times, always with another person, another time and other objects. We say this openly and use it: the player learns the life of a house. What must change on each visit is in 10, section 4.5.

### 4.2 Moving

- One room is one front-on picture. There is no walking figure.
- **Doors in the picture** are the main way to move. A tap on a door goes there.
- **Side arrows** do the same for the room on the left and on the right. They sit away from the phone edge.
- **Map:** one tap opens it. One tap on a visited room goes there at once.
- A room change takes less than half a second (start value). No loading text.

### 4.3 Tappable things

| Kind | What happens |
|---|---|
| Story thing | One short line. If it matters, it becomes a card. |
| Item | Picked up, with its name shown |
| Container (drawer, box, book) | Opens a close-up view |
| Lock or machine | Opens a puzzle |
| Switch | Changes the room, for example turns off a circuit |
| Door | Moves to another room |

- Every tap gets an answer, also on things without a clue. The answer is never "Nothing here."
- **No pixel hunting.** Every tappable thing is at least 150×150 px of 1080. Small clues are only in close-up views.
- **"Show what I can tap"** is free and always there, inside the Hint button. All tappable things get a soft outline for 2 seconds. It does not say which one matters.
- A thing that is finished can still be looked at, but it no longer appears in "Show what I can tap".

### 4.4 Close-up views

- A close-up is its own picture with its own detail. A **Back** button is at the bottom left. A tap outside the object also goes back.
- The tools work in close-ups. Fine UV traces are only in close-ups.
- A close-up holds at most 5 tappable things.

### 4.5 The maps

There are two maps. The **town map** is above the **house map**. The map button in a room opens the house map. One tap on its corner opens the town map. During a file, the town map only shows where we are. A tap there never leaves the file by accident.

**Town map**
- 8 streets, 48 addresses. It shows one street at a time, so that every house is large enough to tap.
- New streets open with the story cases of chapters 1–8.
- A dark house has no finished file. **One window becomes warm for each finished file.** At the end the town is bright.
- A tap on a house shows its history page (11.5) and its open files.

**House map**

The house map is a folded paper plan with small drawings. Each room shows one mark:

| Mark | Shape (not only colour) | Meaning |
|---|---|---|
| Not visited | Dotted outline | You have not been here |
| Clues left | Open eye | Something is still to be found that you can reach **now** |
| Waiting | Small padlock | There is something, but you need an item or an answer first |
| Cleared | Wax stamp with a tick | Nothing more here |

- "Clues left" includes readings. The map does not say which tool. The Level 1 hint does.
- Never show "clues left" for a thing the player cannot reach. That is the job of the padlock mark.
- The map also shows the current goal place, if the player already knows it.

### 4.6 Short backtracking

1. **Story and cold files** open in steps: 3 rooms, then 2, then 1 or 2. The player never has all rooms open with nothing known. House and odd files are small. They may open all rooms at once, or keep one closed.
2. An item is used at most one map tap away from where it is found.
3. When a finding changes an old room, the map mark of that room changes at once.
4. A room is needed again only if **the room or the player's knowledge has changed**. Never "go back to pick up what you did not need before".

---

## 5. Inventory and items

- The bag is a column at the **right side**. It shows 4 large slots and scrolls. There is no size limit, but a case is designed so that no more than 7 items are carried at once.
- **Pick up:** the item flies to the bag. The name shows for 2 seconds.
- **Use:** tap the item (it lifts up), then tap the target. Dragging also works.
- **Examine:** tap a lifted item again. A large picture opens. Some items can be turned around or opened. At least 2 items per case hide something this way.
- **Combine:** in the large picture, drag or tap a second item onto it. At most 2 combinations per case. The reason must be clear from real life (oil goes into a lamp).
- **Wrong use:** the item goes back, with a line that helps. "The key is too large for this lock." Never only "No."
- **Used items:** they leave the bag when they have no more use. If they are also evidence, the card stays in the journal.
- **Unused items:** nothing in the bag is useless. Every item has a use or is evidence.
- Items and cards are different. **Items** do things. **Cards** prove things. One object can be both.
- The player cannot lose, drop or destroy an item. This prevents dead ends.

---

## 6. Ghost tools

### 6.1 Common rules

1. Tap the tool on the left side. The room enters **tool view**. Tap the tool again to put it away. All tools are in one **tool bag** button. The last used tool is always beside it (13.2).
2. The player can switch tools at any time. There is no battery and no limit on use.
3. From chapter 2, the player can **hold two tools** at once.
4. Each reading is saved as a **raw card**: a strip, a photo or a radio line. The game never changes it.
5. The player adds the **interpretation** with stamps. Stamps can be changed at any time.
6. The handbook explains what each shape means. The player never has to remember it.
7. A result of **nothing** is also a card, if the object matters. Silence is evidence. Its exact meaning is in 6.2.
8. Every drag has a tap version. See section 15.
9. **Quick stamps.** After about 15 correct readings of a simple strip shape (start value), the notebook offers this stamp in one tap. After chapter 2, holding still takes less time. The player can turn quick stamps off. Mixed strips, strange feelings and new skills are never automatic, because there the player still thinks (10, section 5.3).

**The cover test (pillar P1).** For every reading in a case, this sentence must be complete: "This reading tells us ___. A careless player will think ___. To know the truth, they must compare it with ___." If the second or third part is empty, the reading is a beep. Change it or remove it.

- For story cases, the writer fills in the sentence.
- For files, the generator fills in the three fields `says`, `careless` and `compare`, and a person reads them.

At least two thirds of the readings in a case must pass the full test. The others may be simple warm-ups.

### 6.2 EMF meter: "What is the ghost tied to?"

**In the hand**
1. The room gets a little calmer in colour. A brass wand appears about 1.5 cm above the finger, so the finger never covers it.
2. The player drags the wand through the room. A large needle goes from 0 to 5. It rises near a source.
3. The player finds the highest place and **holds still for 1 second** (start value). The meter prints a paper strip.
4. If the finger moves, the strip is smeared. Hold still again. Nothing is lost.
5. The strip becomes a card. The player stamps the feeling and the number of beats.

**What a strip shows**

| Part of the strip | Meaning | When it is taught |
|---|---|---|
| **Even, square teeth** | House hum. Ordinary electricity. Not a ghost. | Tutorial |
| **Height** | How strong the tie is, 0–5 | Tutorial |
| **Shape** | What the ghost feels about this thing | Tutorial: Longing. Chapter 1: Promise, Fear. Chapter 2: Guilt. |
| **Beats in one group** (2 to 6) | Which ghost. Each ghost keeps the same number everywhere. | Used in the tutorial, then in every case that needs it |

| Feeling | Plain label in the game | Shape in the strip | Easy memory help |
|---|---|---|---|
| Longing | **misses it** | Slow, round hills | Breathing |
| Promise | **must finish** | Climbs like stairs, then stops at the top | A thing not finished |
| Fear | **afraid** | Thin, sharp needles close together | Shaking |
| Guilt | **blames itself** | Starts high, then sinks to nothing | A head going down |

- **One ghost can feel different things about different objects.** It can miss a ring and blame itself about a lamp. The beats stay the same.
- **The strongest strip in the case shows why the ghost stays.** The handbook says this. A strong Promise means unfinished work. A strong Guilt means that the ghost blames itself.
- **A ghost reaches only the place where it is now. Its things in another house are silent** (law 6 in `05_STORY_BIBLE.md`, section 3). The handbook says this from chapter 1, on the page "Silence". So a zero in another house clears nobody.

**Beats only when they matter.** If no finding, answer or board step of a file needs the beats, its strips show no number, and the game does not ask for it. This keeps the player's head free. Cases that teach beats (chapter 1), cases with two ghosts and the seven-beat strips always show them.

**What a zero means.** The handbook has this rule from chapter 1:

> A ghost always keeps a small pulse on a thing that it **owned and used every day**. If such a thing is silent, its owner is not the ghost.

- So a zero is strong evidence **against one person**. It needs a card that shows two facts: whose thing it was, and that it was used every day.
- When the player has found these facts, the name on the strip card changes, for example from "A coat" to "Tobin's everyday coat".
- A zero on a borrowed, new or unknown thing proves nothing. The game says: "Silent. But was it really worn every day?"
- A pulse does **not** prove the owner. A ghost can care about another person's thing.
- The handbook shows both rules side by side with two pictures: **"A silent everyday thing crosses its owner out. A pulse crosses nobody out."**

A drawing of a mixed strip:

```
House hum only:        _||_||_||_||_||_||_||_
Longing, 3 beats:      _/\_/\_/\________/\_/\_/\________
Both together:         the round hills ride on top of the square teeth
```

**The skill to learn**
- Beginner: follow the needle.
- Better: see the hum, find its source, switch it off, measure again.
- Good: read a mixed strip without switching anything off.
- Expert: count beats, compare feelings, and notice when a feeling is wrong for the story.

**How it misleads a careless player**
- A high needle near a fridge is only a fridge.
- **A strong tie does not mean ownership.** A ghost can be tied to someone else's ring by guilt.
- The ghost's own coat can read 0, if the coat was never its own.

**Seven ways to use it**

| # | Use | What the player must think |
|---|---|---|
| E1 | **Remove the hum.** Switch off a lamp or a circuit, then measure again. | What else could cause this? |
| E2 | **Which one?** Three similar music boxes. Only one has a pulse. | What is different about this one? |
| E3 | **Silence as proof.** The captain's coat reads 0. | Then the ghost is not the captain. |
| E4 | **Two ghosts.** Some things have 3 beats and others have 5. | Sort the things. Two lives become visible. |
| E5 | **Rings on the plan.** Measure from three rooms. Each reading draws a ring on the floor plan: a high needle gives a small ring, a low needle gives a large one. The rings cross at one place. | There is a space behind that wall. |
| E6 | **Test an idea.** Put the letter next to the photo and measure again. The feeling changes from Fear to Longing. | My idea about this pair was right. |
| E7 | **Ask, then measure.** Ask the radio a question. One object in the room answers with a pulse. | The ghost means this object, not that one. |

**The second wand (chapter 8)** measures two things at once.

| # | Use | What the player must think |
|---|---|---|
| E8 | **Together.** Two things pulse at the same moment. | They belong to one memory. |
| E9 | **In turn.** One answers after the other. | One thing led to the other. In which order? |
| E10 | **Against each other.** One rises while the other sinks. | The ghost must choose between them. Why? |

### 6.3 UV light: "What did hands do here?"

**In the hand**
1. The room turns blue, but stays readable (average brightness at least 40, see R7). A violet circle about one fifth of the screen wide sits above the finger.
2. The player drags the circle. Traces glow **only inside** the circle.
3. **Fresh traces** glow at once: bright, with a hard edge.
4. **Old traces** need patience. Hold the circle still for 2 seconds (start value), and a second, softer layer appears. A very faint shimmer shows that something is there.
5. To keep a trace, tap the shutter button. A square frame appears. Place it and tap again. The UV photo becomes a card. If the frame cuts the trace, the game says "The edge is missing" and the player tries again.

**What a UV photo shows**

| Part of the trace | Meaning |
|---|---|
| Bright and hard, or soft and pale | Newer or older |
| Which mark covers the other | The order. The mark on top came last. |
| Size, shape, a missing finger, a glove seam | Who, when compared with another mark |
| Big round wipe marks | Someone cleaned here. Ask what they removed. |
| A clean shape inside dust | Something stood here and is gone |
| Glowing lines in a broken thing | It was glued. Someone cared enough to repair it. |
| Ghostly ink in an empty line | Writing that was washed off or scratched out |

**The skill to learn**
- Beginner: sweep the circle and find bright marks.
- Better: hold still and find the old layer.
- Good: read the order of three marks on top of each other.
- Expert: ask what is missing, and compare hands with the comparison view.

**Comparison view:** open two UV photos, slide one over the other, turn it with a ring. If the marks fit, the player can say "same hand".

**How it misleads a careless player**
- Cleaning powder, tonic water and glue also glow. A bright patch is not always a clue about a person.
- The brightest mark is the newest mark. It is often the client or the police, not the person from the past.
- A handprint proves that a hand was there. It does not prove a bad act.

**Seven ways to use it**

| # | Use | What the player must think |
|---|---|---|
| U1 | **Who was last?** Two hands on one handle | The top mark is the last person |
| U2 | **Lost writing.** A line in a guest book looks empty | Someone or something removed this name |
| U3 | **Compare hands.** A glove from Room 2 and a print from Room 5 | Same seam, so same person |
| U4 | **The cleaned place.** Only one floor tile is wiped | Why clean only here? |
| U5 | **The missing object.** A clean oval in the dust | Which object has this shape? It is now in another room. |
| U6 | **The mended thing.** A broken cup, glued three times | This was loved, not thrown at someone |
| U7 | **The path.** Old footprints stop at a bookshelf | People walked through here. When, and how many times? |

**The light filters (chapter 6)** separate ink, glue and soap. Each has its own **pattern**, not only its own colour.

| # | Use | What the player must think |
|---|---|---|
| U8 | **Ink only.** Two texts lie on top of each other. | Which text was first, and who wrote over it? |
| U9 | **Glue only.** A photo was changed in the album. | What was here before? |
| U10 | **Soap only.** One place was washed again and again. | What could this person not stop cleaning, and why? |

### 6.4 Spirit radio: "What does the ghost remember?"

The radio does two jobs: **listen** and **ask**.

**Job 1: listen**
1. The radio stands large at the bottom of the screen. The player turns a big round knob with a finger, or taps the arrows at its sides.
2. A window shows the wave. There are three kinds:

| Wave | Meaning |
|---|---|
| Grey, wild fuzz | Nothing |
| Smooth and even, the same in every room | A real radio station. Not a ghost. |
| A line with gaps, like someone breathing | A voice |

3. Near a voice, letters appear but are mixed up. Fine tuning makes the words clear. The words are always written, so sound is never needed.
4. One message has 2–4 pieces at different places on the dial. The player collects the pieces.
5. **Join the pieces.** Each piece has a wave end that fits only one other piece, like torn paper. The player drags them into order. The order can change the meaning. The wave ends make it solvable in every language.

**Job 2: ask**
1. The radio has a slot. The player puts **one evidence card** in it.
2. The player chooses one of three questions. They unlock one by one.

| Question | Unlocks | Example answer |
|---|---|---|
| **Whose is this?** | Tutorial | "...not mine... he forgot it..." |
| **What happened?** | Chapter 1 | "...I waited... the door never opened..." |
| **When was it?** | Chapter 2 | "...the bells... seven..." |

3. A good question gives a radio card. A question about a thing the ghost does not know gives "...I never saw this..." This is also information.
4. The ghost answers **3 questions per visit**. Then the voice rests, and it says its rest line, for example: "...enough... I am not used to this..." Each voice has one rest line. A new visit starts when the player finds a new card **or** comes into the room again. There is no clock. The limit is a number in the case file, stored with the voice. This stops the player from asking everything about everything, and it can never block the case.
5. **From chapter 7, the player can also put a finding in the slot**, not only a card. The ghost then answers to a conclusion. This is a wider form of use R2.
6. The ghost **never says its own name**. The case file says when asking opens: from the start, or after pane 1. The writer uses this so that one question cannot give away pane 1.

**The most important rule:** the ghost tells what it **believes**. It never lies on purpose, but it can be wrong. The handbook says this on its first radio page. The tutorial proves it.

**It is wrong about one thing only.** The CONFLICT on the table shows which one. Everything else it says is true, and the player can use it as proof. What it says about itself and its own things is always true. In a case with two ghosts, each ghost can be wrong about one thing. Why it is wrong comes from one of 8 "gaps" (9.2).

**The skill to learn**
- Beginner: find the voice and make it clear.
- Better: know a real station from a voice by comparing two rooms.
- Good: ask about the right thing with the right question.
- Expert: notice what the ghost does **not** know, and which question makes it stop.

**How it misleads a careless player**
- A real weather report sounds like a warning from the dead.
- "He never came back" is a belief. A careless player writes it down as a fact.
- A message in the wrong order says something else.

**Seven ways to use it**

| # | Use | What the player must think |
|---|---|---|
| R1 | **Collect and join** a broken message | What was really said? |
| R2 | **Ask about an object** | Which card is worth a question? |
| R3 | **Sounds behind the voice:** seven bells, a train, rain. Shown as small pictures with a count. | So it was seven o'clock, near the station |
| R4 | **What the ghost does not know.** It has never seen the new wing of the house. | It died before the wing was built |
| R5 | **Voice or station?** The same words in every room | This is an old recording, not a ghost |
| R6 | **Where is it clearest?** Take the radio through three rooms | This is where it happened |
| R7 | **The question it avoids.** The line stops at one name | This name matters. Look for its traces. |

**The long aerial (chapter 10)** reaches two ghosts at once.

| # | Use | What the player must think |
|---|---|---|
| R8 | **Same question, two answers.** | Where do the two memories differ? |
| R9 | **Two halves.** Each ghost knows only one part of the event. | How do the halves fit? |
| R10 | **Only one knows.** One ghost answers, the other never saw it. | Who was in the room, and who was not? |

### 6.5 How the tools work together

**The three kinds of answer:** EMF gives a **bond**, UV gives an **act**, the radio gives a **memory**. One tool alone can never prove an answer in the deduction (section 7.4). And in every case, each main tool is really needed for at least one answer (rule CR5 in 7.8).

| Combination | Example | What it gives |
|---|---|---|
| Radio + UV | The ghost says "Nobody came." UV shows a hand on the outside of the door. | **Conflict.** Someone came, and the door was stuck. |
| EMF + ordinary clue | The ring belongs to Ada. The ghost's tie to it is Guilt. | The ghost is probably not Ada |
| EMF + radio | Ask about "the key". Of three keys, only one gives a pulse. | Which object the ghost means |
| UV + ordinary clue | A diary says "I burned the letter." UV shows the ink on the blotter below. | The text can be read after all |
| EMF + UV together | The UV lamp makes its own hum in the EMF strip. | A fair trap. Put the lamp away before you measure. |
| All three | Bond: Guilt about the lamp. Memory: "It went dark." Act: another hand lit it again. | The full worked example is in 7.7 |

### 6.6 How the tools stay fresh across the 12 chapters

This is a summary. The full schedule, with weeks and case shapes, is in 10, section 5.2.

| Ch. | New for the tools | New kind of case |
|---|---|---|
| Tutorial | Hum, Longing. Fresh and old layer, lost writing. One voice, "Whose is this?" | Memory against a trace |
| 1 | Promise, Fear, counting beats, zero as proof, comparing hands, "What happened?" | Whose ghost? / The order of an evening |
| 2 | Guilt, two tools at once, rings on the plan, bells, "When was it?" | The hidden place |
| 3 | Mixed strips, paths, what the ghost does not know | The missing object |
| 4 | **Memory glass** (waits for the owner's yes, see 6.7) | One room, two dates |
| 5 | Two ghosts, the cleaned place | Two lives in one house |
| 6 | **Light filters** | The moved thing |
| 7 | Ask the radio about a finding | The client is wrong |
| 8 | **Second wand** | The unfinished task |
| 9 | Proving that something is absent | Nobody is here |
| 10 | **Long aerial** | Two witnesses |
| 11 | Cards from several addresses | The long walk |
| 12 | The changing beats of the linking mystery | All kinds, mixed, without a label |

- All equipment is earned in story cases. None is sold.
- **Rule for story and cold files:** at least 2 different uses of each main tool. Each **story case** also has at least one use that no earlier story case had.
- **Rule for house and odd files:** one clear key trick. The similarity gate (16.4) keeps the same idea far apart.
- There are 33 tricks: E1–E7, U1–U7, R1–R7 (21), and 12 from the new equipment.

### 6.7 More tools

| Idea | What it does | For | Against | Status |
|---|---|---|---|---|
| **Memory glass** | A framed glass plate. The player drags it over the room and sees the same place at one past moment. What is different? | A new question: "What was here before?" It can show the second age of an address, so art is used twice. | "Look at the past" exists in other games in many forms. Our frame and rules must be our own. | **In the plan from chapter 4. It waits for the owner's yes.** |
| **Draught candle** | A flame that leans when air moves | Finds hidden doors. Cozy look. | Overlaps with the EMF rings. Little deduction. | Later, maybe |
| Thermometer | Finds cold places | Well known | Only "walk until the number changes". A standard tool in ghost-hunting games. | **No** |

**Three uses of the Memory glass**

| # | Use | What the player must think |
|---|---|---|
| M-1 | **What has moved?** | Who moved it, and why? |
| M-2 | **Which day is this?** A calendar, flowers or snow can be seen in the glass. | Which dated paper fits this moment? |
| M-3 | **Two ages of one room.** A door is now a wall. | Which story belongs to which time? |

The Memory glass is **its own kind of proof** (7.4). If the owner says no, chapter 4 keeps its case shape "One room, two dates", with old photos and UV layers instead. The middle of the game is then weaker, and three tricks are missing.

### 6.8 Plain words and icons

A 13 year old must understand every word on a card. The feeling names stay, but the game always shows the plain label with them.

| Word in this document | What the game shows | Icon idea (shape, not only colour) |
|---|---|---|
| Longing | Longing: **misses it** | Round hills |
| Promise | Promise: **must finish** | Stairs |
| Fear | Fear: **afraid** | Needles |
| Guilt | Guilt: **blames itself** | A line that sinks |
| Source | **Kind of proof** | One icon on every card, see below |
| MATCH | MATCH: **these fit together** | Two closed rings |
| CONFLICT | CONFLICT: **these cannot both be true** | A broken ring |

| Kind of proof | Icon |
|---|---|
| Things and papers | A sheet of paper |
| Meter (EMF) | A needle |
| Light (UV) | A ring with rays |
| Radio | A wave with gaps |
| Memory glass (from chapter 4) | An empty frame |

A finding shows the icons of all kinds it was made from. The lantern shows two empty icon places, so the player **sees** that two different kinds are needed.

---

## 7. Deduction

### 7.1 The evidence journal

An open book on a desk. Five bookmarks:

| Tab | Content |
|---|---|
| **Case** | Goal, open questions, short story so far (3–6 lines, written automatically) |
| **People** | 3–6 people. Photo or silhouette, name, and facts the player has found. The player can cross someone out in pencil, freely. |
| **Evidence** | All cards: objects, papers, strips, UV photos, radio lines. Filter by room or by kind of proof. Each card has its icon (6.8). |
| **Findings** | What the player has concluded |
| **Handbook** | Strip shapes, UV signs, radio waves, and what each tool cannot tell |

- A card shows a large picture, a name, the room, and one or two facts. A tap opens it.
- **Pin:** the player can pin up to 4 cards (start value). Pinned cards always lie at the edge of the table and the lantern.
- A card that has no more use gets a small folded corner and moves to the end. So the table does not get crowded.
- Radio cards have the headline **"The ghost believes:"**. Papers have **"Written:"** and their day. UV photos have **"Trace:"**. This keeps belief and fact apart.
- **A newer view replaces the older one.** A clean strip replaces the strip with hum. The UV photo of a page replaces the card of the "empty" page. The old view stays on the back of the card. So nobody has to ask if "empty" and "written" are a match or a conflict. In the data the old view is a card entry of its own, and the new card names it as the one it replaces.

### 7.2 Step 1: read the card

The player stamps a strip with a feeling, and with a number of beats if the case uses them. The game does not say at once if the stamp is right. If a wrong stamp matters later, the detective says: "Let me look at this strip again." The game points to the card, not to the mistake.

### 7.3 Step 2: the table (compare two cards)

1. The table has two places. The player puts one card on each.
2. The player chooses one of two brass stamps.
3. If it is right, a **finding** is written in one clear sentence. A finding is a new card. It can go on the table again.

**Exact meaning of the stamps**

| Stamp | Meaning | Good example | Not an example |
|---|---|---|---|
| **MATCH** | Both cards can be true. They share the same person, thing or time. **Together they tell us something new.** | A glove with a patched thumb + a print with a patched thumb. New: whose hand it was. | Two UV photos, only because both are UV photos |
| **CONFLICT** | Both cards speak about the **same thing at the same time**, and they say different things. **Both cannot be true.** | "The boat never came" + "Landed 11.40, all safe" | "Dark at ten" + "bright at eleven". Different times, so both can be true. |

The first time the table opens, the handbook shows one picture example of each stamp. It also says: "**Only different is not a conflict.** A coat and a glove are different. They do not disagree."

**When both stamps are accepted.** Sometimes a careful person can defend either stamp. Example: the plan says "Thursday: Nell", and the trace shows that Ivo did the work. It is the same lamp (MATCH), but plan and act differ (CONFLICT). The writer or the solver marks such a pair as **both**. Both stamps then give the same finding.
- The main CONFLICT of a case never accepts both stamps. It must be clean.
- Not more than 1 of 4 findings in a case may be a "both" pair (start value).

**What the game says**

| Result | What the game says |
|---|---|
| Right | The finding, a stamp sound, points |
| Right pair, wrong stamp | "These two belong on the same table. But do they agree?" |
| **True, but nothing new** (the letters I.P. on the glove and the name on the duty sheet) | "Yes, that fits. I knew that already." It is not a mistake. |
| **Seems to fit, but is false** (an empty line in the log + "the boat never came") | A special line that shows the weak point: "An empty line does not prove that nothing happened. Look at this page again." It is not a mistake. |
| **A line of its own** (two silent things on the table) | The detective says one line about this pair: "Two silent things. The apron was worn every day. Was the cap?" It is not "I knew that already", and the pair is not false. Nothing opens. It is not a mistake. |
| **These two answer a lantern question** | "This is more than a note. Take these two to the lantern." It does not say to which answer. |
| One card is good, the other not | "This one matters. It needs a different partner." Only for the first try with this card, so it cannot be used to search. |
| No link | "I see no link between these." Many different lines, so that it does not feel empty. Free. No penalty. |

- **CONFLICT is the most important moment in the game.** The table lamp flickers, and the ghost reacts in the room.
- Good player thinking that we did not plan: for a story case the writer, and for a file the solver, lists every logical pair for a finding, not only one. A pair that a player could defend is accepted (10, S7). Testers must report each "but this should also work".

### 7.4 Step 3: the case lantern (the answers)

The case has a brass lantern with glass panes. All panes are dark at the start. Story cases, house files and cold files have **3 panes**. Odd files have **1–3**. Parcels have **1**.

| Pane | Usual question | Opens when |
|---|---|---|
| 1 | **Who is the ghost?** | The evidence for it can be found in open rooms and the player has at least one valid proof |
| 2 | **What happened, and why does it stay?** | Pane 1 is lit. If the answer needs the ghost's word about the event, the main CONFLICT must be found too. |
| 3 | **What does it need?** | Pane 2 is lit |

**In the case file,** the opening rule of each pane is a plain condition, such as "at least 1 finding" or "F1 is found and M2 is printed". The writer chooses it so that the pane never opens before a valid proof can be reached. The example in 7.7 shows one rule for each pane.

**The questions depend on the case shape.** For example, "Nobody is here" asks: Is there a ghost? What makes the signs? What does the client need? See 10, section 5.2.

To light a pane:
1. Choose an answer from 3–6 choices. The choices are people or short sentences. Choices of a closed pane are never shown.
2. Put **two proofs** under it. A proof is a card or a finding.
3. The two proofs together must cover **at least two different kinds of proof**: things and papers, meter, light, radio, or Memory glass. A finding counts for every kind it was made from. **One exception:** a step of the big board (11.4) may use proofs of one kind only. The case file names it.
4. The two proofs together must **cross out every other answer**. This is what "valid proof" means in all our documents (10, S3).
5. Press **Light it**.

If the two proofs are the two halves of one finding, the game folds them into that finding. One place is free again, and the player adds one more proof.

If the proofs are not enough, the lantern shows which answers are still open (7.5). The facts of the call are always known and need no proof place.

A small spark appears at the pane when the player has everything that is needed. So nobody tries to solve a pane too early without knowing it.

The lit lantern is then used in the ending. It is the light that leads the ghost (section 9).

### 7.5 When a pane stays dark: what is still open

**The main idea.** A proof works by **crossing out**. Two cards that fit the answer are not enough, if they also fit another answer. The game must show this, and not only say "no".

**What the player sees after "Light it"**
1. Each answer is a small glass plate below the pane.
2. The game checks the two proofs together. A plate that they cross out gets a chalk line. A small picture of the card that did it hangs on the plate.
3. Plates that are not crossed out stay clear. The line says: **"Your proofs leave open: Nell, Tobin."**
4. Under each proof place is a short note: "crosses out: Ivo" or "crosses out: nobody yet".
5. The detective gives **one reason**. It belongs to a wrong answer that is still open, not to a card: "The ghost misses this glove. So might a friend."
   - If the chosen answer is wrong and still open, the game uses its line. If not, it uses the first wrong answer that is open.
   - **If only one wrong answer is open, only the line of that answer shows.** The note "crosses out: nobody yet" is then hidden.
   - **A pair line.** A reply may also belong to **one pair of proofs**. The writer gives such a line to a pair that many people will offer (CR15). If the pair on the two places has a pair line, the game shows it, and not the line of the open answer. **A pair line wins.** The plates and the counting of tries stay the same. The tables in 7.7 show pair lines.
6. Both cards stay in place. The player changes one and tries again at once. When a card is removed, its chalk lines go away.

**Why this does not give the answer away**
- The chosen answer stays in the list like all other open answers. The game does **not** say "I think so too". So it does not tell if the chosen answer is right.
- The plates change only after "Light it", never while the player moves cards. So nobody can find the answer by dragging cards and watching.
- The game says what the player's own cards show. It never says which card is missing.

| What happened | What the game does | Does it count as a try? |
|---|---|---|
| The proofs leave more than one answer open | Shows the open plates and one reason | **The first time in each pane: no.** After that: yes. |
| Only one wrong answer is open, and it needs **one more witness** (for example: only the ghost knows if it asked for help). The case file marks these answers. | Shows one fixed line that names the missing point: "Did the owner ask for this? One witness knows." | **Never,** also not the second time. The Clear Mind seal is safe. |
| The proofs cross out the chosen answer itself | "This card speaks against Tobin himself." The card is shown. | Yes |
| Both proofs of one kind | "Both are meter strips. Bring one other kind of proof." The missing icon place blinks. And the note of the card, if it has one. | No |
| The two proofs are the halves of one finding | They fold into the finding. The open plates are shown. "Add one more proof." | No |
| The same try again | Not possible. The game remembers it. | No |

**After the second refusal in one pane,** the detective asks a question about one wrong answer that is still open: "What do we know about Tobin's own things?" If the player has chosen a wrong answer, the question is about this one. This is a small free help. It can tell a careful player a little about the chosen answer. We accept that, because the player is stuck.

- There is no game over, no lost life, no waiting and no lost points.
- **But thinking matters.** If no pane needed a counted try before it was lit, the player gets the **Clear Mind** seal on the results screen and bonus points.
- After each refusal, the player knows more than before. A wrong try is a small lesson, not a wall.

### 7.6 Why it is fair, and why guessing does not work

1. Guessing is slow. With 20 cards there are 190 possible pairs of proof. The feedback makes this shorter, so a stubborn player can still get through by trying. That is acceptable: they lose the Clear Mind mark, not the story. The open plates (7.5) appear only after "Light it", and each counted try is remembered.
2. Every pane has at least **3 valid proof pairs**. A parcel needs at least **2**, because it has few cards. "Valid" is defined in 7.4. If one card is in all of them, it must be on the main path, so nobody can miss it.
3. The solver makes the list of valid pairs for all files. For story cases, the writer makes it and the solver checks it.
4. Every wrong answer has at least one card that clearly speaks against it, **and** one that honestly points to it (CR3).
5. No answer needs knowledge from outside the game.
6. No answer depends on a face, a colour alone or a sound alone.
7. A finding never says more than its two cards say. The last step belongs to the player.
8. **Reader test:** a tester gets only the card texts on paper. If they cannot find the answers, the case is not fair. This test costs nothing and comes before any art.

### 7.7 Worked example: "The Lamp at the Ferry House"

This mini-case is invented for this document. It has 2 rooms and uses skills up to chapter 2. It shows every step. It is not a planned case. It has 16 cards and the hum strip of the lamp. A real house file with 2 rooms has 9–13 cards.

**It is also a test case for the data model.** It is never shipped. So it needs the fields of a real case:

| Field | Value |
|---|---|
| id | `ferry_house`. A word, not a number, because it is only a test. |
| Kind | cold. It has 2 beliefs and a set-up, which a house file must not have (9.3). It is smaller than a real cold file (4.1), and it has no choice about kindness and no kind truth. |
| Chapter | 2 |
| Year | 1930 |
| Length | 15 minutes |
| Light mood | Night |
| Address | None |
| Goals | **None.** The goal line stays empty in this test. |
| Ghost | Nell Marrow. **The ghost has no beats,** because the case shows none (see "Beats" below). |
| Main tools | Meter, light, radio |
| Asking opens | When pane 1 is lit |
| Size | 2 rooms, 2 close-ups, no items, 16 cards and the hum strip, 1 puzzle, 4 findings, 3 panes, 2 beliefs |

**The night of the fog** is the night from Thursday 13 to Friday 14 November 1930. The cards themselves name only the days of the week. The dates are stored with the cards (see "Card times").

*Changed in 2.1:* the ticket punch (C3, M3) and the doctor's note (C7) are gone, because no answer needed them. The numbers of the other cards stay the same.

**The call.** A letter from the new tenant (card C0): "The old oil lamp in the window burns every night, from dusk until half past ten. There is no oil in it, and no smoke. It looks as if somebody still has work to do. One of the three workers died here **in the night from Thursday to Friday**, the night of the great fog, before the sun came up on Friday. Nobody remembers who. **No living hand has lit this lamp since that night.**"

The call is known from the start. It is always part of the thinking, so it does not need a proof place.

**What really happened (the player does not know this).** Nell Marrow sold the tickets. Six nights a week she also lit the window lamp, so that the boat could find the landing. On the foggy Thursday she was very ill, but she came to work. She lit the lamp and sat beside it until ten. Then she slept. At half past ten she woke, and the flame was out. She was too weak to stand. She waited for the boat, and she died soon after. She believes that the boat was lost because of her. But before eleven Ivo, the young helper, came in. He thought that she was asleep, and he lit the lamp again. At 11.40 the boat landed safely. On Friday Ivo locked the house. Tobin, the ferryman, went up the river to tell Nell's sister, and left his coat behind.

**The gap** (9.2): the ghost was gone before the important thing happened. **The one wrong belief:** "The boat was lost."

**People:** Ivo Penn (helper), Nell Marrow (tickets), Tobin Ashe (ferryman).

**Room 1, waiting room:** window lamp, wall light with switch, coat on a hook, notice board, tool shelf.
**Room 2, ticket office:** duty sheet, pay book, letter rack, price list, poster, locked drawer.

#### The cards and their jobs

**Group 1: Room 1** (8 cards, and the hum strip M2h)

| Card | Kind | What it says or shows | A careless player thinks | Its job |
|---|---|---|---|---|
| C2 Notice | Paper | "**Friday.** The house is closed. We have no ferryman. No boats." | "The ferryman died!" | Points to Tobin |
| C4 Ferry coat | Thing | The letters T.A. Both elbows are thin. **Worn every day.** | "He never came back for it" | F1 |
| C5 Work glove | Thing | Large. The letters I.P. A sewn patch on the thumb. | - | F3 |
| M2 Lamp | Meter | First try: height 5, square teeth with something round on top. The player switches off the wall light and measures again: height 4, **Guilt (blames itself)**. The clean strip replaces the first one. The first strip is the hum strip M2h. It is its own card entry, with the text: "Height 5. Square teeth with something round on top." | "Strong ghost here!" | Pane 3, F2 |
| M4 Coat | Meter | **0.** Silent. | "The meter does not work here" | Pane 1, F1 |
| M5 Glove | Meter | Height 2, **Longing (misses it)** | "So the ghost is Ivo" | Points to Ivo |
| V1 Lamp key | Light | Hold still for 2 seconds. Below: small, pale prints. **On top:** one large print with a patch on the thumb. Over this print lies lamp smoke. So the lamp burned for hours **after** this hand. | "Ivo did something bad to the lamp" | Pane 2, F3 |
| W1 Voice, Room 1 | Radio | 3 pieces to join: "Fog... so much fog... I cannot see the landing..." | "The ferryman was lost in the fog" | Points to Tobin, goodbye |

When the player has **at least one finding** (any of the four), the office door opens by itself. Pane 1 opens at the same moment.

**Group 2: Room 2** (5 cards)

| Card | Kind | What it says or shows | A careless player thinks | Its job |
|---|---|---|---|---|
| C1 Duty sheet | Paper | "Week of the fog. Lamp, Monday to Saturday: N. Marrow. Lamp, Sunday: I. Penn. Boat: T. Ashe." | "Then it is Nell, finished" | F2, points to pane 3 answer c |
| C6 Landing log | Paper | From the locked drawer. Water has damaged the last page. The lines for Thursday and Friday look empty. | "No boat came" | Hides V2 |
| C8 Pay book | Paper | "**Saturday,** two days after the fog. Paid to I. Penn. Signed: I. Penn." | - | Pane 1 |
| C9 Note from the mill | Paper | "**Thursday, eleven at night.** I can see your lamp from the mill. It is very bright. Good work." | "It never went out" | Pane 2 |
| V2 Landing log | Light | Lost ink: "**THURSDAY, 11.40 AT NIGHT. LANDED. ALL SAFE. T.A.**" and "**FRIDAY, 8 IN THE MORNING. LOCKED UP. I.P.**" This photo replaces C6. | Does not check, because the page is "empty" | Panes 1 and 3, F4 |

**Puzzle:** the drawer has a 3-number lock. Three ticket prices are circled on the old price list on the wall. The player reads them in the order of the three boat stops on the poster next to it.

**Group 3: after pane 1** (2 cards). In this case, asking the ghost opens when pane 1 is lit.

| Card | Kind | The question | The answer | A careless player thinks | Its job |
|---|---|---|---|---|---|
| W2 The lamp | Radio | A card of the lamp + "What happened?" The cards of the lamp are the strip M2 (also while it still shows the hum strip M2h) and the photo of the lamp key V1. | "I was ill. I lit the lamp and sat alone beside it until ten. Then I slept. I woke at half past ten. **The flame was out.**" | "And it stayed dark" | Pane 2 |
| W3 The boat | Radio | Duty sheet or log + "What happened?" That is C1, or the log in its old view (C6) or its new view (V2). | "I waited and waited. The boat never came." | Writes it down as a fact | F4 |

**Beats:** this case has one ghost, and no answer needs the beats. So the strips here do not show a number, and the game does not ask for it (6.2). In the data the ghost has no beats at all.

**The radio limit:** 3 questions per visit (6.4). **Rest line of this voice:** "...I am so tired... let me watch the water..."

#### The things to tap (test data)

The ids are those of the test file. Every area must lie fully inside x 300 to 2100 of the 2400-wide picture, because a 16:9 screen shows only 240 to 2160 (03, section 3.2).

**Room 1, waiting room (`waiting`)**

| Id | Thing | Kind | A tap says | Gives |
|---|---|---|---|---|
| `window_lamp` | Window lamp | Container | Opens the close-up of the lamp key | Source of M2 (hum strip M2h while the wall light is on). Trace V1 in the close-up. |
| `wall_switch` | Switch of the wall light | Switch | On: "Click. The wall light hums a little." Off: "Click. No more hum from this wall." | Circuit `wall_light`, on at the start |
| `coat` | Coat on a hook | Story thing | "A ferry coat on a hook. T.A. is sewn in the collar." | C4. Source of M4. |
| `notice_board` | Notice board | Story thing | "One notice is still pinned up. The paper has gone brown." | C2 |
| `tool_shelf` | Tool shelf | Story thing | "Tools, rope, and one large work glove." | C5. Source of M5. |
| `office_door` | Door to the ticket office | Door | Closed: "Shut. I do not know enough to go in yet." Open: goes to the office. | Opens with at least one finding |

**Room 2, ticket office (`office`)**

| Id | Thing | Kind | A tap says | Gives |
|---|---|---|---|---|
| `duty_sheet` | Duty sheet | Story thing | "The duty sheet for the week of the fog. Very neat." | C1 |
| `pay_book` | Pay book | Story thing | "The pay book. The last entry is a Saturday." | C8 |
| `letter_rack` | Letter rack | Story thing | "One note is left in the rack. It came from the mill." | C9 |
| `price_list` | Old price list | Story thing | "Old prices. Three have a ring: Mill 5, Island 2, Town 3." | Clue for the puzzle |
| `poster` | Poster of the boat stops | Story thing | "Three stops down the river: Town, Mill, Island." | Clue for the puzzle |
| `drawer` | Locked drawer | Lock, puzzle Z1 | The puzzle opens | Behind it, when Z1 is done: the close-up of the log |
| `log_page` | Landing log, in the close-up | Story thing | "The landing log. Water got into the last page. Thursday and Friday look empty." | C6. Trace V2. |

**Puzzle Z1, the drawer:** 3 wheels, 0–9, start 0 0 0. Solution **3 5 2**: the prices of Town, Mill and Island, in the order of the poster. How it works: "Turn each wheel. The drawer opens when all three are right."

#### Card times (stored, with real dates)

| Card | Time |
|---|---|
| C0 The call | The night from Thursday 13 to Friday 14 November 1930 |
| C1 Duty sheet | Monday 10 to Sunday 16 November 1930 |
| C2 Notice | Friday 14 November 1930 |
| C8 Pay book | Saturday 15 November 1930 |
| C9 Note from the mill | Thursday 13 November 1930, 11 at night |
| V2 Landing log | **Two times.** Thursday 13 November 1930, 11.40 at night. Friday 14 November 1930, 8 in the morning. |
| W2 The lamp | Thursday 13 November 1930, half past ten at night |
| W3 The boat | Thursday 13 November 1930, at night. No hour. |
| C4, C5, C6, M2, M2h, M4, M5, V1, W1 | No time |

V1 and W1 have no time on purpose. The player must work out when the hand was on the key, and what the voice is looking for.

#### The table

| Finding | Cards | Stamp | Text |
|---|---|---|---|
| F1 | C4 + M4 | **Both stamps** (same coat / worn, but silent) | Tobin wore this coat every day, and it is silent. |
| F2 | C1 + M2 | MATCH (same lamp) | The ghost blames itself about the lamp. On Thursday, the lamp was Nell's job. |
| F3 | V1 + C5 | MATCH (same patch) | Ivo was the last person to touch the lamp key. After that, the lamp burned for hours. |
| F4 | W3 + V2 | **CONFLICT** (only this stamp) | The ghost believes that the boat never came. It landed at 11.40. |

F2 says two true things. It does **not** say that the ghost is Nell. A helper can also blame himself about a lamp.

| Pair without a finding | Kind of reply (7.3) | Reply |
|---|---|---|
| C4 + C1, C5 + C1 (name letters), C5 + M5 (same glove), C8 + V2 (Ivo), C9 + V1 (lamp) | Known already | "Yes, that fits. I knew that already." |
| C1 + F3 (Ivo's hand on Nell's night) | Known already, in its own words | "Yes. Ivo helped on a night that was not his." |
| C2 + V2 (no ferryman / Tobin landed) | A line of its own | "Look at the days. One is Thursday night. The other is Friday." |
| C6 + W3 (seems to fit, but is false) | Seems to fit | "An empty line does not prove that nothing happened. Look at this page again." |
| W2 + C9, W2 + V1, W2 + F3 | To the lantern | "This is more than a note. Take these two to the lantern." |

#### Pane 1: Who is the ghost? Ivo / Nell / Tobin

- Answer: **Nell.** Tobin is crossed out by **M4** or **F1**: his everyday coat is silent. Ivo is crossed out by **C8** or **V2**: he was alive on Friday and Saturday.
- **Valid pairs (4):** M4 + C8, M4 + V2, F1 + C8, F1 + V2. The coat strip is in all of them, so it is on the main path.
- **Opens when:** the player has at least one finding.

**Lines of the open answers** (7.5). They are used when the pair has no pair line.

| Answer | If it is still open | If the proofs cross out this answer, and the player chose it |
|---|---|---|
| Ivo | "Ivo is still possible. Who was alive after that night?" | "This card speaks against Ivo himself." |
| Tobin | "Tobin is still possible. What do we know about his own things?" | "This card speaks against Tobin himself." |

Note under a card that crosses out nobody: "This crosses out nobody yet."

**Pair lines (4).** What the lantern shows for proofs that people will really offer. Each line belongs to this one pair, and it wins over the line of the open answer.

| Proofs | Crossed out | Still open | The detective says |
|---|---|---|---|
| C1 + M2 (= F2, one place is free again) | nobody | Ivo, Nell, Tobin | "Blaming yourself about a lamp is a feeling. A friend can have it too. This crosses out nobody yet." |
| C5 + M5 | nobody | Ivo, Nell, Tobin | "The ghost misses this glove. So might a friend. This crosses out nobody yet." |
| C2 + W1 | nobody | Ivo, Nell, Tobin | "No ferryman on Friday. He may be dead, or only away. This crosses out nobody yet." |
| C1 + V2 | Ivo | Nell, Tobin | "Ivo locked up on Friday. But Tobin landed at 11.40 at night. The sun was not up yet." |

#### Pane 2: What happened to the lamp in that night?

**Opens when:** pane 1 is lit, W2 is found **and** F4 is found. Then the player knows the one thing that the ghost has wrong, and can trust the rest.

- a) It burned from dusk until morning and never went out.
- b) It went out before half past ten and stayed dark until morning.
- c) It went out before half past ten, and another hand lit it again.
- Answer: **c.** W2 crosses out a: the flame was out. C9 crosses out b: the lamp was bright at eleven.
- V1 also crosses out b, together with W2. The ghost lit the lamp and sat **alone** beside it until ten. So the hand on top came after ten. After that hand, the lamp burned for hours. And nobody has lit it since that night (C0).
- **Valid pairs (3):** W2 with C9, V1 or F3. The memory W2 is in all of them, so it is on the main path.

**Lines of the open answers**

| Answer | If it is still open | If the proofs cross out this answer, and the player chose it |
|---|---|---|
| a | "Did the lamp ever go out? One witness sat beside it." | "This card speaks against your answer. The flame was out." |
| b | "Did it stay dark? Somebody saw the window later that night." | "This card speaks against your answer. The lamp was bright at eleven." |

Note under a card that crosses out nobody: "This does not say what happened to the lamp."

**Pair lines (2),** and one pair that the kind rule refuses:

| Proofs | Crossed out | Still open | The detective says |
|---|---|---|---|
| C9 + V1 | b | a, c | "Bright at eleven, and a second hand. But the hand may only have turned the flame higher. Did it ever go out?" |
| W2 + W3 | - | - | Two radio cards: "Bring one other kind of proof." Not a try. |
| W2 + C1 | a | b, c | "It went out. That is sure. What happened after half past ten?" |

#### Pane 3: The lamp still burns every night. What does the ghost need?

- a) To have the lost boat found.
- b) To know that the boat came home.
- c) To finish the work that it promised to do.
- Answer: **b.** V2 crosses out a: the boat was never lost. M2 crosses out c: a promise has the shape of stairs, but the strongest strip here is Guilt. The handbook says that the strongest strip shows why a ghost stays.
- **Valid pairs (4):** M2 or F2, together with V2 or F4. The lamp strip is in all of them, so it is on the main path.
- **c is the real rival.** The letter says that the lamp burns each night exactly in the hours of her last work. Answer a is easy to cross out at this point. That is allowed, because one wrong answer is still alive (CR3).
- **Opens when:** pane 2 is lit.

**Lines of the open answers**

| Answer | If it is still open | If the proofs cross out this answer, and the player chose it |
|---|---|---|
| a | "Is the boat still lost? One page of the log may know." | "This card speaks against your answer. The boat was never lost." |
| c | "Does it want news, or does it want to finish its work? What does it feel at the lamp?" | "This card speaks against your answer. The strongest strip is not a promise." |

Note under a card that crosses out nobody: "This does not say what the ghost needs."

**Pair line (1),** and one pair that the kind rule refuses:

| Proofs | Crossed out | Still open | The detective says |
|---|---|---|---|
| W3 + V2 (= F4, one place is free again) | a | b, c | "Good news for the ghost. But does it want news, or does it want to finish its work? What does it feel at the lamp?" Not a try. |
| C0 + C1 for answer c | - | - | Two papers: "Bring one other kind of proof." Not a try. |

#### The goodbye (steps are explained in section 9.3)

This small case has 2 beliefs.
1. **Call:** the player sets the scene. Wall light off, log open on the counter, the glove beside the lamp. Nell appears at the window in the pose "lost". The first voice (W1) plays again. Now we understand it: she was looking for the boat from this window.
2. **Listen and answer:**
   - Nell: "The flame was out." The player gives **F3**: the patched hand that lit it again.
   - Nell: "The boat never came." The player gives **V2** and moves the UV light over the empty line. The words appear, and she reads them herself. This is the strongest moment of the case.
3. **Let go:** the player puts a finger on the lamp key and turns it down slowly, together with her. The lamp goes dark. The window stays bright, because it is morning.

**The words of the goodbye**

| Set-up step | Kind | Right option | Wrong option | Wrong try |
|---|---|---|---|---|
| Wall light | Light | "Off" | "On" | "Too bright. She cannot see her lamp." |
| Landing log | Object | "Open on the counter" | "Closed" | "She cannot read a closed book." |
| Work glove | Object | "Beside the lamp" | "On the tool shelf" | "It is too far away. She must see whose hand it was." |

| | Belief 1 | Belief 2 |
|---|---|---|
| Nell says | "The flame was out." | "The boat never came." |
| Right card | F3 | V2 |
| Shown with | The hand: the player lays the glove beside the print. | The violet light on the empty line |
| Nell answers | "A patched thumb. Ivo. ...He lit it again? For me?" | "Thursday, 11.40 at night. Landed. All safe. ...Oh. They came home." |
| A wrong card | "I do not see it. The flame was out. I watched it go." | "That is kind of you. But I waited, and no boat came." |
| Hint 1 | "Somebody touched the lamp after her." | "Something was written that night." |
| Hint 2 | "Show her whose hand lit it again." | "Show her that the boat landed." |
| Hint 3 | "The finding about Ivo's hand, because the lamp burned for hours after it." | "The log under the violet light, because it says: landed, all safe." |

- **Last words:** "All safe. Then my work is done." / "Thank you, Ivo. Good night."
- **Results text:** "Nell Marrow thought that the boat was lost. It landed at 11.40. All safe."

**The thank-you letter** explains the last open thread: Tobin had gone up the river that Friday to tell Nell's sister. That is why there was no ferryman.

> "Dear Miss Quill, last night the lamp was dark, for the first time. I asked at the mill about that Friday. Tobin Ashe, the ferryman, had gone up the river at first light, to tell Nell's sister. So there was no ferryman, and there were no boats. I polished the lamp anyway. It seemed right. The tenant of the Ferry House"

#### Proof that the example follows the rules

**1. What each pane needs**

| Pane | Kinds of proof that are always needed | Valid pairs left without EMF | Without UV | Without radio | Lazy guess that fails |
|---|---|---|---|---|---|
| 1 Who? | **EMF**, and one of paper or UV | **0** (Tobin stays open) | 2 | 4 | "The brightest hand on the lamp": **Ivo, wrong.** "No ferryman on Friday": **Tobin, wrong.** |
| 2 What happened? | **Radio**, and one of paper or UV | 3 | 1 (W2 + C9) | **0** (a stays open) | "Believe only the ghost": **b, wrong.** "Believe only the miller": **a, wrong.** |
| 3 What does it need? | **EMF and UV** | **0** (c stays open) | **0** (a stays open) | 2 | "Believe the ghost": **a, wrong.** "Believe the letter": **c, wrong.** |

Each tool has at least one zero. So EMF, UV and radio are all needed (CR5). The table counts proofs only. Without UV or radio, F4 is also missing, so pane 2 would not even open.

**2. Every wrong answer is tempting and fair (CR3)**

| Wrong answer | Honestly points to it | Crosses it out |
|---|---|---|
| Tobin | C2, W1 | M4, F1 |
| Ivo | M5, V1 | C8, V2 |
| It never went out | C9 | W2 |
| It stayed dark | W2 | C9, or V1 with W2 |
| Have the lost boat found | W3, C6 | V2 |
| Finish the promised work | C0, C1 | M2 |

**3. Other meanings of the key sentences (CR13)**

| Sentence | Could it also mean...? | Why this is closed |
|---|---|---|
| "in the night from Thursday to Friday... before the sun came up on Friday" | Early on Thursday? | No. Both days are named. |
| "The flame was out" | Only her eyes were closed? | No. She was awake again and speaks about the flame. |
| "Sat alone beside it until ten" | Did Ivo touch the lamp earlier, while she sat there? | No. She was alone. |
| "The lamp burned for hours after this hand" (V1) | On another day? | No. Her own print from Thursday is below, and nobody lit it after that night (C0). |
| "Bright at eleven" (C9) | Eleven in the morning? | No. "Eleven at night". |
| "Signed: I. Penn" on Saturday | Did somebody else sign for him? | Accepted as fair. V2 shows the same: he locked up on Friday. |
| "No ferryman" (C2) | Dead, or away? | **Open on purpose.** It is a false lead. The last letter explains it. |

**4. The other rules**

| Rule | How the example follows it |
|---|---|
| CR1 | The call tells of a death but gives no name. No other card tells of a death. |
| CR2 | Each card, finding and single kind of proof crosses out at most one of the two wrong answers in a pane. |
| CR4 | No "she". Two answers in pane 3 are about the boat. The right answers are second, third and second. |
| CR6 | Ivo's print answers pane 2 and is used in the goodbye. W1 is explained in the goodbye, and the notice in the last letter. |
| CR7 | One of four findings accepts both stamps (F1). The main CONFLICT does not. The false pair C6 + W3 has its own line. |
| CR8 | The only zero, the coat, crosses out Tobin. |
| CR9 | The call, C1, C2, C8, C9 and V2 have a day or a week. All night hours say "at night" or name both days. |
| CR10 | Pane 2 uses the ghost's word, so it waits for F4. |
| CR11 | Groups of 8, 5 and 2 cards, and the call. The hum strip is a ninth entry in group 1, but the clean strip replaces it. The first finding comes in Room 1. |
| CR14 | Every card has a job in the last column of the card tables. |
| CR15 | Only pane 1 refuses the pair that most people offer first. Pane 2 accepts it. Pane 3 folds it into F4, and it is not a try. |

**Why this shows the idea works.** The needle alone says "lamp and glove". UV alone says "Ivo". The radio alone says "the boat was lost". Each tool alone leads to a wrong story. Only together do they tell the true one.

**Limits.**
- This was checked by hand. Version 2.1 has not been tested on paper yet.
- A player can still **guess** the name Nell. That is acceptable. The proof is the work, and a guess does not light the pane.

### 7.8 Case-writing rules

These rules are **binding** for the tutorial and for every story case, file and parcel. They come from the faults in the paper playtest. The checks are in 16.4. S1–S9 are the solver checks in 10, section 3.5.

| # | Rule | Why | Compared with S1–S9 |
|---|---|---|---|
| **CR1** | **No card names the ghost together with the event.** No single card may show who the ghost is (name, first letters, photo) and also the death or the key event. | One doctor's note solved two questions | New. S4 does not see this, because it looks at one pane at a time. |
| **CR2** | **No card, no finding and no kind of proof answers a pane alone.** If two cards together answer a pane, they are not a finding. The table sends the player to the lantern. | The last step belongs to the player | Stricter than S4. S4 speaks about cards and sources. We add findings. |
| **CR3** | **Every wrong answer is tempting and fair.** At least one card honestly points to it. At least one card clears it. Both can be found before the pane can be lit. The tempting card must be a true result of what happened. **When the pane opens, at least one wrong answer must still be possible** after the findings that opened it. | Wrong answers without support are easy to skip | Stricter than S2. S2 asks only for the card against it. |
| **CR4** | **Answers do not leak.** See the list below. | "She..." gave away question 1 | New |
| **CR5** | **Every main tool is needed.** For each main tool there is at least one pane that cannot be lit without it. See below. | The meter was never needed | New. Stricter than S3 and S4. |
| **CR6** | **No loose thread.** Every strong clue is used in a finding, in a valid proof or in the goodbye. Every false lead is explained before the file closes. | The helper's print led nowhere | New |
| **CR7** | **The stamps are clean.** Every pair follows the meanings in 7.3. Each pair that seems to fit but is false has its own helpful line. | Some pairs fitted both stamps | Stricter than S7. We also need the lists "both", "nothing new" and "seems to fit". |
| **CR8** | **A zero has a job.** Each zero card clears a person by the rule in 6.2, or it is a listed false lead with a clearing card. If it does neither, remove it. | Players did not know what a zero is for | New |
| **CR9** | **Time is written down exactly.** Every card that is used for order, age or "who was still alive" shows a day, and an hour if the hour matters. **A night that crosses midnight names both days:** "in the night from Thursday to Friday". Hours say "at night" or "in the morning". Never write only "Thursday, before sunrise". | A note had no day. "Thursday, before sunrise" had two meanings. | New |
| **CR10** | **Trust is clear.** If a proof uses the ghost's word about the event, the pane opens only after the main CONFLICT is found. The ghost's word about itself is always true. | Players must know which memory they can use | Follows 10, section 3.4. New as a check. |
| **CR11** | **Cards come in small groups.** At most 8 new cards before something is solved (start value). | 15 cards at once were too many | New |
| **CR12** | **Simple words.** A card has at most about 30 words (start value). Hard words have the plain labels of 6.8. | Hard words for a 13 year old | New |
| **CR13** | **A key sentence has one meaning.** A second reader lists every other meaning of each key sentence. Each other meaning is closed by the text, or it is a planned false lead. See below. | "Then it was dark" could mean closed eyes | New. The solver cannot see this. |
| **CR14** | **Every card has a job.** The job is written in the case file. A card without a job is removed. The same is true for a detail that the player must remember, such as beats. | Beats and the doctor's note did nothing | Stricter than CR6, which speaks only about strong clues |
| **CR15** | **The natural proof gets a good answer.** For each pane, the writer lists the pairs that most people will offer first. Each one is accepted, folded into a finding, or refused with its own reason and the open answers. **At most one pane in a case may refuse the most natural pair for the right answer.** | Good thinking was refused without a reason | New. Uses 7.5. |

**CR4 in detail**
1. No "he", "she" or name of the ghost in the answers of panes 2 and 3. Write "the ghost" or speak about the thing.
2. All answers of one pane have about the same length and the same form.
3. No answer repeats a card word for word.
4. In the pane about the ghost's need, at least two answers speak about the subject of its false belief. So the radio card alone does not choose the answer.
5. Answers of closed panes are hidden.
6. The order of the answers is mixed. The right answer has no fixed place.

**CR5 in detail: how it is checked**
1. The case file lists its **main tools**. Story cases and cold files: EMF, UV and radio. House files: at least two. Odd files and parcels: at least one. New equipment may be listed too.
2. For each main tool, the solver removes all cards of this tool and **all findings made with them**.
3. It counts the valid proof pairs again, for each pane.
4. In at least one pane the number must now be **zero**. If every pane can still be lit, the tool is decoration and the case is refused.
5. It does not need to be a different pane for each tool.

**CR6 in detail: a "strong clue"** is a strip of height 3 or more, a UV print with a personal sign, any radio card about the event, or anything behind a lock. A weaker card may be only a false lead, but then its explanation must come before the end.

**CR13 in detail: the second reader**
1. A **key sentence** is every sentence that crosses out an answer, points to a wrong answer, or says when something happened. The answers of the panes are key sentences too. So is the text of each trace and each finding.
2. The second reader did not write the case and does not know the answers.
3. For each key sentence, the reader writes down **every other meaning** that a fair person could see. Useful questions: Who? Which day? Which thing? Seen, or only believed? Before or after? Could the same trace come from another day?
4. For each valid proof pair, the reader also tries to **defend every wrong answer**. If this is possible with a normal, simple story, the pair is not valid.
5. The writer closes each other meaning with better words, or marks it as a planned false lead with a card that clears it.
6. The list stays in the case file. An empty list is not accepted. The reader must write at least "no other meaning found" for each sentence.

**CR14 in detail: the possible jobs**
- crosses out an answer, or is part of a valid proof;
- is part of a finding that is used later;
- honestly points to a wrong answer;
- opens a room, a puzzle or another card;
- is used in the goodbye, the kind truth or the linking mystery.

"It explains the mood" is not a job. Then it is a story thing in the room (4.3), not a card. A card for the kind truth or the linking mystery is marked as optional, so that the player does not think that an answer needs it.

**CR15 in detail:** the first list comes from the writer. After each paper test, the pairs that people really offered are added. If the natural pair is refused in two panes, rewrite the cards or the answers. Do not only write better excuses.

---

## 8. Puzzles

### 8.1 Families

All are made from data: a layout, a solution, a clue place and a difficulty. No sliding-tile puzzles and no tilting of the phone, because players hate them.

There are **16 types**: 12 families and 4 types that use our own tools. The column "Ch." shows when a type first appears as a file or cabinet puzzle (10, section 5.2). The tutorial already uses an easy torn note.

| # | Family | Ch. | What the finger does | Example (ours) | Easy → hard |
|---|---|---|---|---|---|
| 1 | **Number and letter locks** | 1 | Turn wheels | Ticket prices in the order of the boat stops (7.7) | 3 wheels, one clue → 4 wheels, two clues must be combined |
| 2 | **Symbol locks** | 4 | Turn rings with pictures | Four flowers in the order in which they bloom in a garden diary | Order is shown → order must be worked out |
| 3 | **Put in order** | 2 | Drag cards onto a line | Five photos of one tree in different years | 4 cards → 6 cards with one trap |
| 4 | **Torn and broken things** | 1 | Drag and turn pieces | A torn letter. The back holds a drawing that helps. | 6 pieces → 12 pieces from two letters |
| 5 | **Circuits** | 1 | Tap switches and turn joints | Switch off only the cellar circuit, but keep the cellar light on | 1 circuit → 3 circuits that share parts |
| 6 | **Scales** | 7 | Put weights on two sides | Which of 5 tea tins is heavier, because something is hidden inside? | 3 tins → 5 tins and only 3 weighings |
| 7 | **Overlay** | 3 | Lay a clear sheet on a picture, turn and move it | An embroidery pattern laid on the garden plan marks one window | Move only → move, turn and flip |
| 8 | **Codes** | 8 | Turn a letter wheel, type letters | A baker's price code: each letter of a word stands for a number | Key is given → key must be found |
| 9 | **Compare** | 1 | Slide one picture over another | Which of 4 keys made this mark in the wax? | 4 clear shapes → 6 close shapes |
| 10 | **Who was where** | 3 | Put small tokens in places | Five guests, five rooms, four true statements | 3 tokens → 5 tokens and one false statement |
| 11 | **Linked levers** | 9 | Pull levers, watch parts | A stage curtain: each rope also moves its neighbour | 3 levers → 5 levers |
| 12 | **Rings on the plan** | 2 | Measure in rooms, read the plan | Find the closed-up room (use E5) | One clear signal → a hum in one room must be removed first |
| 13 | **Hum hunt** (new) | 5 | Tap wires on and off | Find which wires to switch off, so that only the ghost's pulse is left | 4 wires → 8 wires that share a switch |
| 14 | **Layers** (new) | 6 | Drag hands into an order | Five hands touched one door. Look at what covers what. | 3 hands → 6 hands and one wipe mark |
| 15 | **Wave ends** (new) | 10 | Join voice pieces | Pieces from two speakers become two messages | 4 pieces → 8 pieces |
| 16 | **Small table logic** (new) | 11 | Place cards, cross out | Six cards, three possible stories, cross out two | 4 cards → 7 cards |

The sizes for types 13–16 are first ideas (start values).

**All 16 types are needed for the release.** Chapter 1 needs only types 1, 4, 5 and 9, so we can build them step by step. Two rules:
- A story case uses 5–6 puzzles from at least 4 families that are already open. It may show a family earlier than the table, in an easy form.
- A house file uses 1–2, a cold file 3, an odd file 1–3, a parcel 0–1.

**Twists.** Each type has about 5 twists. A twist is a **new rule**, not only more pieces. Example for circuits: "one wire changes its state each time you tap its neighbour." With 16 types this gives about 80 different rules, with about 4 boards for each rule. This makes the 320 puzzles of the locked cabinet (10, section 3.10). All of them are optional and have a skip.

### 8.2 Difficulty

| Level | Good player needs | Where |
|---|---|---|
| Easy | about 1 minute | Tutorial, first part of a case |
| Medium | 2–3 minutes | Middle of a case |
| Hard | 4–5 minutes | At most one per case |

**Difficulty of whole files.** Each file has a difficulty from **1 to 10**. The solver works it out from the length of the thinking chain, the number of people, false leads, valid proof pairs and new skills (10, section 3.7).
- The difficulty moves in **waves**. In each group of 6 files there are 2 easy, 3 normal and 1 hard file.
- The average rises slowly, from about 2 in chapter 1 to about 7 in chapter 12.
- After each new skill, the next few files are easier.
- The player does not see the number. The desk shows only the length.

### 8.3 Fairness rules

1. Every clue is in the world, and the player has already been able to reach it when the puzzle opens.
2. The clue and the puzzle share a visible sign: the same symbol, colour **and** shape.
3. When a paper matters for a puzzle, it becomes a card. The player can open the journal during a puzzle.
4. One correct solution, or all correct solutions are accepted.
5. No solution by a joke, a word game or a strange object use. Test: "Would a careful person try this in real life?"
6. The puzzle belongs to the place. There must be a reason why somebody made this lock.
7. A solved puzzle gives something real: a card, an item or a room. Never only points.
8. No reading of faces. No sound-only clues. No colour-only clues. No timer.

### 8.4 On every puzzle screen

| Button | What it does |
|---|---|
| **Back** | Leave. The state is saved. |
| **Reset** | Start position. Asks once if more than 10 moves are lost. |
| **How it works** | One picture and one sentence about the **controls and the rule**. Never the solution. |
| **Journal** | Opens the evidence |
| **Hint** | Three levels (section 10) |
| **Skip** | The price is shown on the button. Free after enough honest tries (section 10.4). |

A skipped puzzle still gives its card or item. The story continues. It gives no puzzle points. The player can replay it later from the journal.

---

## 9. The ghost and the ending of a case

### 9.1 How the ghost comes closer

The ghost's look follows what the player knows. This is a reward that cannot be bought.

| Stage | When | What the player sees |
|---|---|---|
| 0 Traces | Start | A cup has moved. A chair rocks. Breath on a window. |
| 1 Glow | First right strip | A soft mint light, without a shape |
| 2 Outline | Pane 1 lit | A figure with one clear shape sign, for example a hat. Pose "lost". |
| 3 Clear | Pane 2 lit | Eyes and details. Pose "upset", when a conflict touches it. |
| 4 At peace | The Farewell | Warm edges, pose "at peace" |

- No sudden scares. A ghost always fades in for at least 1 second.
- Between rooms, the ghost sometimes shows where it likes to be. This is mood and also a soft clue.

**Shorter version for house files:** Traces at the start, Outline when pane 1 is lit, and Clear when pane 2 is lit. At peace comes in the goodbye. There is no Glow stage. Parcels show no ghost, only a small change in the object. In a "Nobody is here" file, the signs stop when their real cause is found.

### 9.2 Five reasons to stay

These are the "knots". They keep the cases different. Each case uses a different one first.

| Knot | The ghost... | The Farewell is about |
|---|---|---|
| Wrong belief | thinks something that is not true | Showing the truth |
| Unfinished work | had a task | Finishing it together |
| Hidden secret | is afraid it will be found, or never found | Bringing it to light, or keeping it safe |
| Missed goodbye | waited for a person | Bringing the last words |
| Guarding | protects a thing or a person | Proving that they are safe now |

**Eight gaps: why the ghost is wrong.** Every case also has one of these (10, section 3.4). So the ghost is wrong for a good reason.

| # | Gap |
|---|---|
| G1 | It was gone before the important thing happened |
| G2 | It saw only one half of the event |
| G3 | Somebody told it something false |
| G4 | It mistook one person for another |
| G5 | It has the wrong day or hour |
| G6 | A message never reached it |
| G7 | It takes the blame for another person's act |
| G8 | An object was exchanged, and it does not know |

**Not every ghost is sad.** At least one third of the files are funny, proud, stubborn or silly (start value). A ghost may only want to win an old argument about soup. Three hundred sad goodbyes would make the player numb.

### 9.3 The Farewell (3–5 minutes)

It is an interactive scene, not a film. There is no timer.

| Step | What the player does | What it uses |
|---|---|---|
| **1. Call** | Prepare the room. Choose the right place and set 2–3 things correctly (light, object, window). | What the ghost is tied to |
| **2. Listen** | Hold the lantern near the ghost. It says one painful belief. | Its memory |
| **3. Answer** | Choose the card that answers this belief, and **show it with a tool or a hand**: light the lost ink, play the voice, place the letter. Three times. | What the player proved |
| **4. Choose** | One choice about kindness (see 9.4) | Who the player is |
| **5. Let go** | One slow gesture made for this case: turn down a wick, close a book, ring a bell, open a door. | The meaning of the case |

- A wrong card: the ghost's light shakes, the pose changes to "upset", and it says why this does not help. Then try again. The scene never fails.
- After two wrong cards for one belief, the right **kind** of card gets a soft edge, for example all UV photos.
- The three beliefs come from the deduction. A player who understood the case will find them easy. This is on purpose. The thinking was before. Now it should feel good.
- **One "show" action for each belief.** A belief can accept more than one card, for example a UV photo and a finding that was made from it. The first right card gives the action and the tool. If the player gives another accepted card, the game accepts it and plays the same action.
- **A set-up step has one kind:** light (on or off), door, window, place, or object (a thing is put somewhere, opened or closed). A lamp that is carried to a table and burns there is one step of the kind "object".

**Shorter versions**

| Form | Beliefs | Steps | About |
|---|---|---|---|
| Story case | 3 | All 5. Its own gesture. | 3–5 min |
| Cold file | 2 | All 5 | 3 min |
| Odd file | 1–2 | Depends on its special rule | 1–3 min |
| House file | 1 | Listen, Answer, Let go. One of about 20 shared gestures. | 1–2 min |
| Parcel | 0 | A closing line. The object changes a little. | 10 seconds |

The same shared gesture does not come back within the next 12 files (start value).

**A Farewell with a living person.** Some cases have no ghost, for example story case 9. Then the goodbye is with the living client.
- **What changes on screen:** the living person is in the room, not a ghost. There is no mint light and no fading. The beliefs are the person's own. After a wrong card the person looks down and says why it does not help.
- **What stays:** the steps and the number of beliefs for this form, the cards as answers, the choice, the gesture and the kind truth. The player still earns it with proofs from the case, and it still cannot fail.

### 9.4 Outcomes

Every ghost finds peace. **There is no failed ending** (decided by the owner). But the endings differ. In a case without a ghost, the living client finds peace, with the same outcomes (9.3):

| Outcome | How to get it | What is different | Where |
|---|---|---|---|
| **Peace** | Finish the Farewell | The full ending: farewell, results, letter from the client | All files with a goodbye |
| **Deep peace** | Also find the **kind truth** of the case | One more picture and a second letter. The keepsake is complete. In a cold file: one more page in the house history, no new picture. | Story and cold files only |

- **The kind truth** is one hidden fact that nobody asks for. It is not needed to solve the case. It explains something lovely or sad. It needs 2 optional cards and one optional finding. In the example 7.7 it would be the patch on the glove: Nell had sewn it for Ivo, and he came that night to look after her.
- **The choice about kindness** is also only in story and cold files. Example: "Tell her everything" or "Tell her only that the boat came home." Both are right. The choice changes the ghost's last words, one line in the client's letter and one note in the detective's diary. No choice gives more points. House and odd files skip step 4.
- The player can replay only the Farewell from the case file, to see the other choice. The kind truth can also be found later. The case file keeps all progress.
- **The meter after the goodbye.** Every source that is tied to the ghost reads 0, if its strip is already printed. The seven-beat source does the same. A source whose strip was never printed keeps its old reading until the player prints it once. So no evidence can be lost by saying goodbye first. Strips that are already printed stay as they are. Other evidence that was not found yet can still be found. A seal that is found later still pays (07, section 2.2). This rule does not count in odd files with the rule "goodbye first".

### 9.5 Results screen

**Large results screen (story and cold files)**
- The case file closes with a stamp. A large **Case closed**.
- Seals. Each one shows how it was earned:

| Seal | For | Story, cold | House, odd | Parcel |
|---|---|---|---|---|
| **Sharp Eye** | All evidence found | Yes | - | - |
| **Clear Mind** | All panes lit without a counted wrong try (7.5), and without a Level 3 hint on a pane | Yes | Yes | - |
| **Kind Heart** | The kind truth found | Yes | - | - |

- Points, listed one by one, so the player sees why. The amounts are in 07, section 2.2. Each seal pays 20 points.
- The keepsake with one sentence.
- No time, no ranking and no "you are slower than others". Nothing is locked behind seals.
- One optional rewarded ad (A2 in `07_ECONOMY.md`, section 5).
- One button: **Back to the office**. There is **no "Next case" button here**. This keeps the ad away from the start of a case.

**Small results screen (house and odd files):** one stamp, the Clear Mind seal, the points, and one new line for the house history. One optional rewarded ad. One button: **Back to the office**. It takes about 15 seconds.

**Parcels, cabinet puzzles, second-hand objects, board steps and letters:** a small paper note with the points, on the same screen. No forced ad and no results-screen ad. (The letter box has its own optional ad, A3. See 14.2.)

**Achievements and handbook notes pay no points** (07, section 2.3). They are their own reward.

### 9.6 Hook to the next case

**Only after story cases.** In the office, after the letter, one small thing happens: the phone rings, a new file slides under the door, or the big board gets a new strip. It takes less than 15 seconds. The current case is always fully finished. The hook is about the next story, never a missing end.

---

## 10. Hints

### 10.1 What hints are for

A hint exists for every goal, puzzle, finding, pane and Farewell belief. The hint button always knows the current goal. If there are several, it asks: "What are you thinking about?" and shows up to 3 open questions.

### 10.2 The three levels

| Level | What it does | Example: the lock in 7.7 | Example: pane 1 in 7.7 | Cost |
|---|---|---|---|---|
| 0 Look | "Show what I can tap" | Outlines for 2 seconds | - | Always free |
| **1 Nudge** | Where to look, or which tool | "The price list on the wall has marks." | "One thing here was worn every day, and it is silent." | **Always free** |
| **2 Rule** | How the thing works | "Three prices are circled. The poster shows the order of the stops." | "A ghost keeps a pulse on its own everyday things. Whose thing is silent? Then look who was still alive after Friday." | **30 points** in files, **15** in small content. Or one rewarded ad, or patience. |
| **3 Answer** | The full answer with the reason | "4, 7, 2: landing, island, mill." | "It is Nell. The silent coat rules out Tobin. The pay book rules out Ivo." | **80 points** in files, **40** in small content. Or one rewarded ad, or patience. |

- "Files" are story, cold, odd and house files. "Small content" is parcels, cabinet puzzles, second-hand objects and board steps.
- Levels open in order. So a **full answer** (Level 2 and 3) costs 110 points in a file and 55 in small content. In the tutorial all hints are free.
- An opened hint is **saved forever**. It never costs again, also after a new phone with cloud save.
- **Puzzle codes are fixed for each case in version 1.0** (03, section 5.7). So a hint may be fixed text, written with the case. A reader can check every hint.
- Level 3 also explains **why**. The player should learn for the next time.
- **Hints for files are made from the solver's reasons.** Level 1 is the place of the next useful card. Level 2 is the rule that connects two cards. Level 3 is the answer with the reasons. So a hint always fits the solution. A person reads a sample of the texts.

### 10.3 Patience is free (decided by the owner)

Nobody ever has to pay or watch an ad. Two ways are always open. Short content has shorter times, because 10 minutes is longer than a whole parcel.

| Hint (all start values) | Story and cold files | House files, odd files, parcels, cabinet puzzles, second-hand objects, board steps |
|---|---|---|
| Level 2 is free after | 4 active minutes on this goal, **or** 3 different honest tries | 2 active minutes on this goal, **or** 3 different honest tries |
| Level 3 is free after | 10 active minutes on this goal, **or** 6 different honest tries | 5 active minutes on this goal, **or** 6 different honest tries |

- "Active" means that the game is open and the player does things. It is not a waiting timer. The player keeps playing.
- **The first refusal in a pane counts as a try for patience**, although it does not hurt the Clear Mind seal (7.5). Patience is always kind.
- The button shows it honestly: "Free soon. Keep trying."
- A player who finishes one **story case** also earns enough points for at least 3 full answers (Level 2 and 3). A **house file** pays for about 1.5 full answers. The exact rules are in 07, sections 3.1 and 4.

### 10.4 Skip

- Only puzzles can be skipped, not panes. A Level 3 hint already gives the answer to a pane.
- Costs **100 points** in files and **50** in parcels and cabinet puzzles. Second-hand objects and board steps need no skip (07, section 4). The price is more than a Level 3 hint. **Free with patience** under the same rule as Level 3 (decided by the owner).
- No ad for a skip. This keeps the number of ad buttons low.

### 10.5 The rewarded ad

- Button text: **"Watch 1 ad: open this hint"**. One ad, one level, always.
- If the hint is already free with patience, the ad button is hidden. Nobody should watch an ad for a free thing.
- If no ad can be loaded, the button is hidden. The game never shows a dead button.
- If the ad stops with an error after it started, the player gets the hint.
- No cooldown on hints. A stuck player should not wait.

### 10.6 How the game notices that a player is stuck

| Sign (start value) | Meaning |
|---|---|
| 90 seconds without a new card, item or room | Slow |
| The same wrong item use 3 times | Confused |
| 4 room changes without anything new | Lost |
| 3 wrong table pairs in a row | Guessing |

Two signs together: the hint button glows softly, once. No pop-up. No voice. If the player ignores it, it waits 3 minutes. The glow never leads to an ad. It leads to the free Level 1.

---

## 11. Progression and meta

### 11.1 Points

Working name: points. There is only one currency. It cannot be bought with money.

| Sources | Size | Why |
|---|---|---|
| Findings and panes | Large | We pay for thinking |
| Puzzle solved without a skip | Medium | We pay for effort |
| Case finished, seals | Large | We pay for finishing |
| Evidence cards | Small | We pay for care |
| Letter of the day (11.6) | Small | A reason to return |
| Second-hand mysteries (11.3) | 40 points, once each | |
| Optional ad on the results screen | Small, fixed | |

**All amounts are in 07, section 2.** Achievements, handbook notes, house histories and keepsakes pay **no points**.

**Each layer has its own total, but points for one minute are about equal in all layers: about 10.** If parcels paid best, players would only play parcels.

| Layer | Points in total (07) |
|---|---|
| Tutorial | 180 |
| Story case | 340, with all seals 400 |
| Cold file | 270, with all seals 330 |
| Odd file | 240, with the seal 260 |
| House file | 170, with the seal 190 |
| Parcel, board step | 60 |
| Cabinet puzzle | 25, 40 or 55 (easy, medium, hard) |
| Second-hand object | 40 |
| Letter | 10 |

| Sinks | Price in points (07, section 3) |
|---|---|
| Hint Level 2 / Level 3 / skip, in files | 30 / 80 / 100 |
| Hint Level 2 / Level 3, in small content | 15 / 40 |
| Skip, in parcels and cabinet puzzles only | 50 |
| Second-hand objects for the office | 600 each |
| Decorations: frames, lamps, rugs, wallpaper | 250 to 3,400 (11.3) |

**Balance rules:** playing one story case gives much more than one day of ads. Ads are help, never the main income. `07_ECONOMY.md` plans all six months, because about 930 items pay points. No case and no puzzle opens for points.

### 11.2 The office

The office is the home screen. It is a room, not a menu. The player taps real things:

| Thing in the room | Opens |
|---|---|
| Desk with up to 6 files, large **Continue** button | Choose a house, cold or odd file. Continue opens the last file. |
| Case shelf | Story cases and all finished files, by chapter, with stamps and seals |
| Parcel table with the workbench | Parcels. Also practice with the tools and the handbook. |
| Locked cabinet | Single puzzles |
| Town map on the wall | Streets, houses, house histories |
| Register of names | One line with the last words of every ghost |
| Keepsake shelf | Keepsakes, each with a short memory |
| Big board | The linking mystery |
| Letter box | Letter of the day, thank-you letters |
| Catalogue | Second-hand objects and decorations |

These are 10 things. A new one appears only when its content opens, so the first office is quiet. If 10 are too many for one picture, the parcel table, cabinet and register stand in the back room. The office has 3 rooms.

### 11.3 Decorations that mean something

- **Keepsakes** are earned, never bought. They show whom you helped. 1 from the tutorial, 12 from story cases and 36 smaller ones from cold files.
- **Second-hand objects** are bought with points: an old clock, a doll's house, a sewing box. Each one has a **tiny mystery**: 1 strip, 1 UV photo or 1 radio line, and one question with two proofs. It takes 3–4 minutes. The reward is a one-page story, and the object then changes a little, for example the clock starts to tick.
- This makes a sink that is also **content**. It uses the same systems, and needs one object, one close-up and about 200 words.
- For release: **12 of them**, one for each chapter.
- **Simple decorations** change the look only: wallpaper, lamp, rug. They never give power. 60 in total (start value), 5 for each chapter, most made by changing colours and patterns. New ones appear when their chapter opens.

| Class (07, section 3.2) | Each chapter | Chapters 1–4 | Chapters 5–8 | Chapters 9–12 |
|---|---|---|---|---|
| Small thing (frame, cushion, plant) | 2 | 250 | 300 | 350 |
| Lamp | 1 | 800 | 900 | 1,000 |
| Rug or curtains | 1 | 1,400 | 1,600 | 1,800 |
| Wallpaper and floor for one office room | 1 | 3,000 | 3,200 | 3,400 |
| Second-hand object, with its mystery | 1 | 600 | 600 | 600 |

- The first small thing is a gift in the tutorial.
- **New colours:** when the player owns everything in the catalogue, an owned decoration can get another colour set for 100 points (07, section 7).
- The office remembers. A solved story case changes a small detail, for example a new photo or a flower.

### 11.4 The linking mystery

- In every story case, there is **one thing that gives a strip with seven beats.** Ghosts in our cases have 2 to 6 beats. Nobody has seven.
- The seven-beat strip has nothing to do with the case. The detective notes it, and it goes to the big board.
- The player can find the tools' origin, the last tenant and the seven beats on this board. It uses the same table: MATCH and CONFLICT between cards **from different cases**.
- A board step may use proofs of **one kind only**, for example only meter strips. This is the one exception to the rule of two kinds (7.4).
- The board grows slowly, in **12 steps**: 1 strip and 1 question for each story case.
- It has **three parts of 4 cases**. Each part ends with a real answer: after case 4, after case 8 and after case 12. In chapter 12 the beats begin to change, and the mystery becomes the main case. It ends there.
- The writer decides who or what it is. Design needs: (a) it is discovered **with a tool skill**, not told in a film, (b) each case gives one real answer, not only new questions, (c) the release finishes it.
- Side files are never needed for the board.

### 11.5 Collectibles

- **Kind truths:** 48 in total: 12 in story cases and 36 in cold files (9.4).
- **House histories:** each finished file writes one page about its house. After 5 house files the house is complete, and the player sees how its lives touched each other. In 36 houses this opens the cold file.
- **Register of names:** one line with the last words of every ghost. A quiet book to read again.
- **Handbook notes:** when a player reads a strip shape correctly 5 times without help, the handbook page gets a note by the detective, with a drawing. It is a mastery reward. New skills in later chapters add new pages. After about 15 correct readings, the quick stamp opens (6.1).
- We do not hide small random objects in rooms. That would be pixel hunting. (Ghost Case has hidden owls. We do something else.)
- We never ask "collect 50 of these".

### 11.6 Daily reward: the letter of the day

- One letter in the letter box each day. It has one strip, trace or wave, and one question: "What is this?" It takes up to 1 minute.
- Right or wrong, the player gets the same fixed reward: **10 points**. A right answer also adds progress to the handbook notes. It shows the explanation.
- **Missed days are kept:** up to 3 letters wait. There is no streak, no calendar and no "you will lose".
- There is a **fixed set of 200 letters**, made and checked in the studio. After that, old letters come back and are **marked as old**. They pay the same 10 points.

### 11.7 Achievements

Rules from Google: at least 10, at least 4 that every player can reach in the first hour, each with its own icon. We plan **30** (start value), spread over all chapters. **The list below is the only list.** `08_SERVICES.md` section 2.2 uses it. It adds the Google Play Games points, the counting goals and the icon rules. Achievements pay no points in our game.

| # | Working title | Earned by | First hour? |
|---|---|---|---|
| 1 | Moving In | Finish the tutorial case | **Yes** |
| 2 | Not the Wiring | Remove a hum and find the pulse under it | **Yes** |
| 3 | That Cannot Both Be True | Make the first CONFLICT finding | **Yes** |
| 4 | First Light | Light the first lantern pane | **Yes** |
| 5 | Second Layer | Find an old UV trace by holding still | **Yes** |
| 6 | Good Listener | Join 5 radio messages | |
| 7 | Case Closed | Finish story case 1 | |
| 8 | Silence Speaks | Use a zero reading as proof | |
| 9 | Clear Mind | Earn the Clear Mind seal | |
| 10 | Sharp Eye | Earn the Sharp Eye seal | |
| 11 | Kind Heart | Find a kind truth | |
| 12 | Three Seals | Earn all three seals in one case | |
| 13 | Steady Hand | Print 25 clean strips | |
| 14 | By the Book | Earn all handbook notes for one tool | |
| 15 | Crossing Rings | Find a hidden place with rings on the plan (**chapter 2**) | |
| 16 | Own Two Feet | Finish a story case without a Level 2 or 3 hint | |
| 17 | Second-Hand Stories | Solve 2 second-hand mysteries | |
| 18 | Another Way to Say It | See both choices of one Farewell | |
| 19 | Seven Beats | Put the first two seven-beat strips together on the big board (chapter 2) | |
| 20 | The Whole Street | Finish all 12 **story cases**. Side files are not needed. | |
| 21 | One Warm House | Finish all 5 house files of one address | |
| 22 | The Whole House | Finish a cold file (chapter 3 or later) | |
| 23 | Return to Sender | Finish 10 parcels | |
| 24 | Open Cabinet | Solve one cabinet puzzle of 8 different types | |
| 25 | Then and Now | Use the Memory glass for a proof (chapter 4, **only if the owner says yes**) | |
| 26 | Two Voices | Sort the things of two ghosts correctly (chapter 5) | |
| 27 | What Is Under the Ink | Use a light filter for a proof (chapter 6) | |
| 28 | They Answer Together | Prove a connection with the second wand (chapter 8) | |
| 29 | Only the Wind | Prove that nobody is here (chapter 9) | |
| 30 | Two Memories | Find where two witnesses differ (chapter 10) | |

- No achievement for watching ads, for spending or for coming back many days in a row.
- Every achievement must be possible in the released version. None needs all 900 items.
- Check: the tutorial plus the start of story case 1 is under one hour, so numbers 1–5 fit. Number 5 must be **required** in the tutorial.

---

## 12. The tutorial case

### 12.1 Frame

- **Decided by the owner:** the tutorial is the haunted office. Place: the detective's new office, the back room and the stairs. 3 rooms.
- Length: 15–20 minutes. It is a real, complete small story with a real ending.
- No ads at all: no interstitial and no rewarded buttons. Hints are all free here.
- The ghost is friendly. It becomes the first keepsake.
- The case-writing rules (7.8) also count here. The first proof of pane 1 is already in place, but the player must still choose the second one.

### 12.2 Teaching order

One new thing at a time. Each new thing is used once with help, once alone, and later once in a combination.

| # | Teach | How (by doing) | Help |
|---|---|---|---|
| 1 | Tap, goal line | Switch on the lamp | Only one thing can be tapped |
| 2 | Close-up, pick up, use | Drawer, key, locked case | Soft outline |
| 3 | EMF: hum and pulse | Lamp and wall switch | The handbook opens once |
| 4 | Read a strip | Choose Hum or Longing | Two choices only |
| 5 | Doors, map marks | Go to the back room, see "clues left" | One line |
| 6 | Free search | 8 things in the back room | None |
| 7 | First puzzle, puzzle buttons | A torn note (family 4, 6 pieces) | "How it works" opens once |
| 8 | UV: fresh and old layer | A paper with a lost line. Holding still is necessary. | One line: "There is something under it. Keep the light still." |
| 9 | Table: MATCH | The strip of the lamp and the strip of a second object. Same beats. The stamp shows its plain words: "these fit together". | The first card is already on the table |
| 10 | Pane 1 with two proofs | Who is it? 3 choices. **Each proof must cross somebody out.** One thing with a pulse looks like a proof, but crosses out nobody. The open plates show this. | The first proof is already in place, with its chalk line. A refusal costs nothing here. |
| 11 | Radio: find the voice, ask "Whose is this?" | One voice with 2 pieces, then one question | Arrows at the dial |
| 12 | **Table: CONFLICT** | The ghost's belief against the lost line. The stamp shows: "these cannot both be true". | **No help.** This is the big moment. |
| 13 | Panes 2 and 3 | Alone | Hint button glows once |
| 14 | The Farewell | 2 beliefs, not 3 | The ghost's words are very clear |
| 15 | Results, office, keepsake, first purchase | The first simple decoration is a gift | - |

### 12.3 What the player knows at the end

1. A high needle is not always a ghost.
2. The UV light needs patience.
3. The ghost can be wrong.
4. An answer needs two proofs of different kinds. Together they cross out all other answers.
5. Hints are safe and start free.
6. I helped someone, and I want to open the next file.

### 12.4 What I am not sure about, and the cheapest test

All tests can be done before final art, with paper, simple pictures or the grey version of the tutorial.

**What is done:** T2 and T3 were tried twice on paper with **AI-acted players** (`research/T1_paper_playtest.md`, `research/T2_paper_playtest.md`). The second test confirmed that each tool is needed. It also found two sentences with double meaning and refusals without a reason. These tests find logic holes. They do not show that real people have fun. The example 2.1 must be tested again, first by AI players who have not seen it, then by real people of 13 and older.

| # | Doubt | Cheapest test | If it fails |
|---|---|---|---|
| T1 | Can people tell the strip shapes apart on a small phone? | Show 8 strips at phone size to 5 people. Goal: 7 of 8 right with the handbook. | Fewer shapes (3), larger strips |
| T2 | Is "two proofs of different kinds" clear, or annoying? | Paper cards of the example in 7.7. Watch 5 people. | One proof in the tutorial and story case 1, two later |
| T3 | Is MATCH / CONFLICT real thinking, or trying all pairs? | Count wrong pairs in the paper test. More than 5 per finding means guessing. | Show only the cards of one open question |
| T4 | Do players find the old UV layer without anger? | Grey room, measure the time until they hold still | Shorter time, stronger shimmer |
| T5 | Is joining radio pieces fun or a chore? | Tutorial has 2 pieces only. Ask "again?" afterwards. | Pieces join by themselves. Keep only tuning and asking. |
| T6 | Is holding the wand still nice on a cheap phone? | Owner's phone, 10 strips | Tap to place the wand. No holding. |
| T7 | Is the limit of 3 questions felt as unfair? | Ask after the tutorial | Remove the limit. Count unneeded questions for no reward or loss. |
| T8 | Is a story case really 30–40 minutes, and a house file about 18? | Time the grey version with 3 new players | Add or remove one room |
| T9 | Do players accept that a pulse is **not** a proof? (Pane 1 in 7.7 refuses "her lamp, and it blames itself".) Do the open plates (7.5) help? | In the paper test, show the open answers after each refusal. Ask: "Was this fair? What will you try now?" Goal: lit within 2 more tries. | Say the rule earlier, in the tutorial |

**Tests for the large plan** (full table in 10, section 7.2; P1 there is T2 and T3 here)

| # | Doubt | Cheapest test | If it fails |
|---|---|---|---|
| P2 | Can we make files by the rules? | Write 12 house files by hand. All must pass S1–S4. | Change the rules |
| P3 | Do built files feel worse than hand-made ones? | 5 people play 3 of each, mixed | More hand-written parts, fewer files |
| P4 | Do files feel the same? | 10 files over several days. "Were any two the same case?" | More distance, or fewer files |
| P5 | Is the tenth file still interesting? | Ask "One more?" after file 3, 6 and 10 | The amount is wrong. The owner must decide. |
| P6 | Can a lazy player win? | "Solve it without reading." | Better false leads |

T2, T3, P4 and P5 are the most important. T2 and T3 test the heart of the game. P4 and P5 decide if six months is possible. They need only paper. **I advise doing them before the generator is built.**

---

## 13. Screens

### 13.1 List

| # | Screen | Purpose | Main elements |
|---|---|---|---|
| 1 | Privacy message | Consent where the law needs it | Google's own form |
| 2 | Title | Start | Logo, large Play, Settings |
| 3 | Story picture | Tell the story | Picture, 1–2 lines, Next, Skip |
| 4 | Office (home) | Base | Section 11.2, Continue, points |
| 5 | Case shelf | Look back, replay, story cases | Chapters as shelves. Filters for about 300 files: street, kind, seal missing. Story cases stand in front. The next one is open. |
| 6 | Case file | Start or continue one case | Client letter, length label, Start / Continue, Replay Farewell (story and cold), Restart (asks twice) |
| 7 | Room | Explore | Picture, side columns, goal tab (13.2) |
| 8 | Close-up | Detail | Picture, Back |
| 9 | Item view | Examine and combine | Large item, turn, Back |
| 10 | Tool view: EMF | Measure | Wand, needle, strip |
| 11 | Tool view: UV | Find traces | Light circle, shutter, frame |
| 12 | Tool view: radio | Listen and ask | Dial, wave window, card slot, 3 questions, pieces |
| 13 | Compare view | Two traces | Two photos, turn ring, "Same" / "Not the same" |
| 14 | Journal | Know what I know | 5 tabs (7.1), button to the table and the lantern |
| 15 | Table | Compare cards | Two places, cards, MATCH, CONFLICT |
| 16 | Case lantern | The answers | 1–3 panes, answer plates with chalk lines (7.5), two proof places with icon places, pinned cards, Light it |
| 17 | House map | Move, see marks | Paper plan, rooms, marks, ring view for E5, corner to the town map |
| 18 | Dialogue | Calls, letters, thoughts | Small portrait or object, name, max. 2 lines, Next, Skip, text history |
| 19 | Puzzle | Solve | Puzzle, buttons from 8.4 |
| 20 | Hint | Help | Question, levels 0–3, price, ad button, "Free soon" |
| 21 | Farewell | The ending | Ghost, belief, cards, lantern, gesture |
| 22 | Results, large and small | Reward | Section 9.5 |
| 23 | Big board | Linking mystery | Strips, photos, table for these cards, 12 steps in 3 parts |
| 24 | Letter box | Letter of the day | Up to 3 letters |
| 25 | Catalogue | Spend points | Objects, prices in points |
| 26 | Workbench | Practise | Tools, handbook, 5 practice objects |
| 27 | Shop page | One purchase | "Remove ads", exactly what it does, price, Restore |
| 28 | Settings | Comfort | Sound, music, vibration (on / off), text size, comfort options, left-handed, language, Play Games, cloud save, privacy options, privacy policy, credits |
| 30 | Achievements | Google's own screen | Opened from Settings and the office |
| 31 | Town map | See the town grow | One street at a time, houses with warm windows, story marks |
| 32 | Desk | Choose the next file | Up to 6 house files, plus cold and odd files. Each shows address, one line and length. |
| 33 | Parcel table | Solve a parcel | Box, 3–5 objects, tools, one pane |
| 34 | Locked cabinet | Choose a single puzzle | Drawers by puzzle type, boards, solved marks |
| 35 | Register of names | Read again | Name, house, last words |
| 36 | House history | Know one house | 5 pages, years, people, mark for the cold file |
| 37 | Tool view: Memory glass | See one past moment | Framed plate, shutter (only if the owner says yes) |

Filters, second wand and long aerial are parts inside screens 10, 11 and 12. They need no new screens. Number 29 is not used any more. The other numbers stay the same.

### 13.2 The room screen

Landscape. The middle of the picture stays free (R7: middle 1600 px). Large buttons sit in the side columns.

| Place | Elements |
|---|---|
| Left column, top to bottom | Journal, Map, **Tool bag**, last used tool, Back (only when needed) |
| Right column, top to bottom | Settings, 4 bag slots, Hint |
| Top middle | Goal tab. It opens for 4 seconds when the goal changes. |
| At the side of the picture | Room arrows, inside the edge |

**Tool bag.** The game may get a fourth tool in chapter 4, and four tools do not fit in the column. So there is one tool bag button from the start. A tap opens the tools as large pictures. The last used tool stays in the column and needs only one tap. With two tools in the hands, both are shown on one split button. This layout never changes later, so the player does not have to learn it twice.

Left: five elements of 150 px with gaps of 20 px need 830 px of 1080. Right: Settings, the 4 bag slots and Hint need 1016 px. `09_UI_STYLE.md` section 5.1 checked both. They fit. The right side is tight. New parts for old tools (filter, second wand, aerial) are small switches inside the tool view.

### 13.3 Flow

```
Privacy (if needed) -> Title -> [first time: story -> tutorial case] -> Office
Office -> Case shelf -> Case file -> Room
Office -> Desk or Town map -> Case file -> Room
Room <-> Close-up / Item / Tool / Map / Puzzle / Hint / Dialogue
Room <-> Journal <-> Table <-> Case lantern
Case lantern (all panes lit) -> Farewell -> Results -> [one ad, if allowed] -> Office
Office <-> Parcel table -> one pane -> closing line -> Parcel table        [never an ad]
Office <-> Locked cabinet -> Puzzle -> Locked cabinet                       [never an ad]
Town map <-> House history
Office <-> Big board / Letter box / Workbench / Register / Catalogue / Settings / Shop page
```

The Android Back button closes the top screen. In a room it goes to the pause menu. It never quits without asking, and it never shows an ad.

---

## 14. Ads and purchase

**`07_ECONOMY.md` section 5 is the only list of ad places, amounts and limits.** This section gives the idea. If the two differ, 07 is right.

### 14.1 The one forced ad

It can appear at **one place only:** after the results screen, when the player leaves it with **Back to the office**, and before the office opens. **All** of these must be true:

| Rule | |
|---|---|
| Kind of file | After a **story, cold, odd or house file**. **Never** after a parcel, a cabinet puzzle, a letter, a second-hand object or a board step. |
| Tutorial | Never. The first 20 minutes start at the end of the tutorial. |
| Distance | At least **20 active minutes** since the last full-screen ad of any kind, also a rewarded one (start value, the owner must confirm). "Active" is the same as in 10.3. The count continues after the game was closed. |
| Replays | Never after a replay |
| Loading | If the ad is not already loaded, there is no ad. The player never waits for one. |
| Leaving early | Leaving a case early, for example with the Back button, never shows an ad |

So a player who watched the rewarded ad on the results screen never gets a forced ad right after it.

### 14.2 Rewarded ads (all optional)

There are three places: **A1** in the hint window, **A2** on the results screen of a story, cold, odd or house file, and **A3** at the letter box. The button texts and all rules are in `07_ECONOMY.md`, section 5.

| Place | Reward | Limit |
|---|---|---|
| **A1** | Exactly this one hint level | One ad for each level. No daily limit. |
| **A2** | Story 40, cold 30, odd 25, house 20 points | Once for each file, not on replays, and **5 a day** |
| **A3** | 20 points | 1 a day |

- **A2 never appears** after parcels, cabinet puzzles, letters, second-hand objects or board steps, and never in the tutorial.
- **A2 and A3 are hidden** when the player owns everything in the catalogue and has 1,000 points or more.
- No other places. No ad button in a room, in the journal, at the lantern or in the Farewell.
- Saying no is one tap. There is no second question.
- No random rewards.

### 14.3 The purchase

One product: **Remove ads**. One time, forever, restored on a new phone.

| | Before | After purchase |
|---|---|---|
| Forced ad after results | Yes | **Gone** |
| A1, A2, A3 | Watch an ad, get the reward | The same button gives the same reward **without an ad**, with the same limits (**decided by the owner**) |
| Cases, story, tools, endings | All | All. Nothing is sold separately. |

Why: a known complaint is "I paid and I still see ads for hints". A buyer never sees an ad again. The shop page says this clearly in one sentence.

### 14.4 An honest note about income

- A player who plays 1 hour a day will see **about 1.6 forced ads a day** in our example week (07, section 6.1), with the 20-minute rule. This is an estimate from the length of the files. Players may finish faster or stop.
- We do not know how much this earns. We need real numbers from a test.
- `08_SERVICES.md` now uses the same 20 active minutes.
- I do not advise more ads. A game for six months lives from players who stay.

---

## 15. Accessibility and comfort

| Need | What we do |
|---|---|
| Weak eyesight | 3 text sizes. The smallest is 40 px of 1080. All papers have a "plain text" button. |
| Colour blindness | Nothing depends on colour alone. UV traces have a hatched pattern and a bright edge. Each light filter has its own **pattern**: lines for ink, dots for glue, waves for soap. Ghost traces have a moving, wavy edge. EMF uses shapes. MATCH and CONFLICT have different stamp shapes. Map marks and proof icons have different shapes. |
| Hard words | Plain labels and icons for feelings, stamps and kinds of proof (6.8) |
| No hearing, or phone on silent | All radio words and background sounds are shown as text and small pictures. No clue is sound only. |
| Shaky or tired hands | "Easy hands": tap to place the wand, the light or the dial. No holding. Wider tuning. Larger touch areas. **Quick stamps** (6.1) save many small movements over the months. |
| Left-handed | Swaps the two side columns, and the wand and the light point to the other side of the finger. |
| One hand | Everything works with taps only. Landscape with one hand is still not easy. We say this honestly. |
| Sensitive to light or fear | "Calm mode": no flicker, no shaking, softer ghost sounds, slower fades |
| Slow readers | Text never moves on by itself. Text history in every dialogue. |
| Skippers | Skip on all story text. The goal and the cards still hold every fact that is needed. |
| Time pressure | **There is none in the game.** |
| Short sessions | The game saves after **every** action. The player returns to the exact room, tool and puzzle state, also with several open files. "Last time" card after a long break. Parcels and cabinet puzzles are made for a few minutes. |
| Phone call or low battery | Saved already. Nothing to do. |

The UV view and night rooms are never dark. The rule from R7 is an average brightness of at least 40.

---

## 16. Data model sketch

This is for the writer and for the architect. It is not code. One case is one file, plus pictures and text tables. Story cases are written by hand. Other files come from the studio generator, which starts from a hand-written seed (10, section 3). The phone never makes cases. It only gets the finished, checked list.

### 16.1 What a case file contains

| Part | Fields the writer fills in |
|---|---|
| **Case** | id (never changes after release), **kind** (tutorial, story, house, cold, odd, parcel), title, client letter, palette, knot and gap (9.2), number of ghosts, beats of each ghost (none, if the case shows no beats), keepsake, hook text (story only) |
| **Place in the game** | chapter, address, **age** of the house, **light mood**, opens when, length label |
| **Variety** (studio use) | seed id, case shape, key trick, difficulty 1–10, mood (sad, funny, proud...), goodbye gesture, key object |
| **Main tools** | list for rule CR5 |
| **Odd-rule switches** | for odd files: which normal rules are changed. Switches in the data, never code for one case. |
| **Asking opens** | from the start, or after pane 1 |
| **Truth** | The true story in 10 lines (3–6 events with time and place). What the ghost saw. What the ghost believes. The one difference. Not shown to players. |
| **People** | id, name, role, picture type (photo, silhouette, painting), facts with the card that reveals each one |
| **Rooms** | id, name, base picture, place on the map, neighbours, opens when, circuits, **swap groups** (which furniture and state patches are on), its own light mood if it is not that of the case |
| **Hotspots** | id, room or close-up, area, kind (4.3), text, needs, gives, picture change, active when |
| **Items** | id, name, picture, examine text, combines with, used at, leaves the bag when |
| **Cards** | id, name, picture, kind (object, paper, strip, UV photo, radio line), **kind of proof**, text, **day and hour** (one time or two; a time can be a span, or only a month), room, group (CR11), replaces which card (a hum strip is its own entry), names the ghost yes/no, tells the event yes/no (both for CR1), **job** (CR14), optional yes/no |
| **EMF sources** | position, height, feeling, ghost (gives the beats), hum circuit, changes when |
| **UV traces** | close-up or room, layer (fresh, old), form, who, picture, frame area, active when |
| **Radio messages** | rooms, dial position, pieces with wave ends, right order, background sounds, number of questions per visit, rest line |
| **Radio answers** | card + question → text and radio card. Standard texts for all other cards. |
| **Puzzles** | family, twist, layout, solution, clue cards, difficulty, gives, "how it works" text |
| **Findings** | id, all valid card pairs, MATCH, CONFLICT or both, text, what it changes |
| **Other pairs** | "nothing new" pairs, "seems to fit" pairs with their line, pairs with a line of their own, "take it to the lantern" pairs |
| **Panes** | question, opens when, answers, right answer, valid proof pairs. For each wrong answer: one line, the card **for** it and the card **against** it. For each card and finding: which answers it crosses out. Natural pairs with their reason lines (CR15). Pair lines: a reply for one pair of proofs (7.5). |
| **Reader list** (studio use) | each key sentence, its other meanings, how each one is closed, who read it (CR13) |
| **Goals** | id, text, active when, done when, optional yes/no, what it is about (a hotspot, a card, a puzzle, a finding, a pane or the whole Farewell), three hint texts, stage of the ghost |
| **Handbook pages** | page, opens when |
| **Free lines** | a line that belongs to no thing, card or pane: id, when it is spoken (once), who speaks |
| **Farewell** | scene setup, beliefs (0–3), right cards, texts for wrong cards, choice (story and cold), gesture, last words |
| **Endings** | results text, letter for each choice, extra letter for the kind truth |
| **Seven beats** | story cases only: which object, which strip, big board question |
| **House page** | one page for the house history, line for the register of names, explanation of each false lead |

**Other data files:** address (street, rooms, ages, history page), parcel (objects, question, one pane), cabinet board (type, twist, layout, solution), letter (reading, question, answer), second-hand object, board step.

### 16.2 Conditions

"Active when", "needs" and "opens when" use one simple list of facts: has item, has card, card is stamped (right or wrong), hotspot was tapped, has finding, pane lit, puzzle solved, switch is on, room visited, file finished, chapter open, number of finished files at this address, has equipment, at least n findings, the Farewell is finished. They can be combined with AND and OR. No scripts.

### 16.3 One example entry

```
trace  V1
  place:    closeup_lamp_key
  layers:   old   = small_prints (person: nell)
            fresh = large_print_patch (person: ivo), covers: small_prints
            top   = lamp_smoke, covers: large_print_patch
  gives:    card V1  "Trace: two hands on the lamp key"
  says:     Ivo's hand was the last one, and the lamp burned for hours after it
  careless: Ivo did something bad to the lamp
  compare:  C5 (glove), W2 (the ghost sat alone until ten)
```

The fields `says`, `careless` and `compare` are the cover test from 6.1. They are required for every reading.

### 16.4 Automatic checks for each case

The build must stop with a clear message if one of these fails. S1–S9 are explained in 10, section 3.5.

**A. General checks**
1. A simulated player can finish the case from start to end.
2. A simulated player who does things in random order never gets stuck (S6).
3. Every pane has at least 3 valid proof pairs (parcels: 2), and all of them can be reached before the pane. A card that is in all pairs cannot be missed (S3).
4. Every proof pair covers at least two kinds of proof (S3).
5. Every wrong answer has a line and a card against it (S2).
6. Every goal, puzzle, finding, pane and belief has three hint texts.
7. No room has more than 8 tappable things. No area is smaller than 150×150 px.
8. Every item has a use or is a card.
9. Every reading has its cover test filled in.
10. No missing text and no missing picture.

**B. Solver checks**

11. **S1:** with all cards, exactly one story is left.
12. **S4:** no single card and no single kind of proof answers a pane.
13. **S5:** a careful player never has to guess.
14. **S7:** each pair of cards has a known result. Every pair that can be defended is accepted.
15. **S8:** each puzzle has one solution, or all solutions are accepted. Its clue can be reached first.
16. **S9:** the lazy robots fail. Over a chapter, none is right more than about 40% of the time (start value).

**C. Checks for the case-writing rules (7.8)**

| # | Rule | What the check does |
|---|---|---|
| 17 | CR1 | Refuses a card that has both marks: "names the ghost" and "tells the event" |
| 18 | CR2 | S4 again, now for every finding alone |
| 19 | CR3 | Every wrong answer has a card **for** it. This card can be reached before the pane can be lit, and it comes from a true event. |
| 20 | CR4 | Refuses "he", "she" and the ghost's name in panes 2 and 3. Warns if one answer is more than about 40% longer than another (start value), or shares a long phrase with a card. Checks that two answers of the "need" pane share the subject of the false belief. Over a chapter, each answer place is right about equally often. |
| 21 | CR5 | **Removes one main tool with all its cards and findings, and counts valid pairs again. At least one pane must have zero.** Repeats for each main tool. |
| 22 | CR6 | Lists every strong clue that is in no finding, no valid pair and no goodbye. The list must be empty. Every false lead has an explanation text. |
| 23 | CR7 | The main CONFLICT accepts one stamp only. At most 1 of 4 findings accepts both. A pair of a belief card and an old view, or two cards that agree on something false, must have its own line. |
| 24 | CR8 | Every zero card clears a person (with an "owned and used every day" card) or is a listed false lead |
| 25 | CR9 | Every card in a proof about order, age or "still alive" has a day. Refuses "before sunrise", "at night", "midnight" and similar words, if the text does not make clear which two days they join. |
| 26 | CR10 | If a proof uses the ghost's word about the event, the pane waits for the main CONFLICT |
| 27 | CR11 | No group has more than 8 new cards |
| 28 | CR12 | Card length, and a list of hard words without a plain label |
| 29 | CR3 | Counts the answers that are still possible when the pane opens. At least two must be left: the right one and one wrong one. |
| 30 | CR13 | Refuses a case without a filled list of "other meanings" for each key sentence, or if one line is still open. Refuses it if the writer and the second reader are the same. |
| 31 | CR14 | Refuses a card without a job. Checks the job: is the card really in this proof, finding or goodbye? If beats are shown, something must need them. |
| 32 | CR15 | Every listed natural pair has a result and a reason line. At most one pane refuses the most natural pair for the right answer. |
| 33 | 7.5 | For **every** possible pair of proofs in every pane, the game can name the open answers. The solver makes this list. |

The computer cannot fully check meaning. So checks 17, 19, 20, 22, 30 and 32 also need a reader. The solver only knows what the writer says that a card means. If a sentence has two meanings, the solver sees one. So the second reader of CR13 works **before** the solver. An **AI reader** who sees only the card texts must solve every case (10, section 3.5). A person reads all story, cold and odd files, and at least 10% of house files and parcels.

**D. The similarity gate** compares each new file with all other files. For example: the same shape with the same key trick is at least 60 house files apart, and the same shape never comes twice in a row. The full list is in 10, section 3.8. If the gate says no, the file is changed or removed.

---

## 17. Risks, questions, later

### 17.1 Risks

| # | Risk | How bad | What we do |
|---|---|---|---|
| 1 | The deduction is too hard for casual players | High | Paper tests T2 and T3 before code. Strong tutorial. Free Level 1 hints. |
| 2 | The deduction is too easy, and feels like a form to fill in | High | **The first paper test found this fault.** Rules CR1–CR5 and CR13–CR15, and a new paper test. Good players should make at least one wrong assumption per case. |
| 3 | Writing quality. Every reading needs a double meaning. | High | Truth sheet and cover test for each case. Reader test on paper. |
| 4 | Too many systems for a small team | High | Build order: rooms, EMF, UV, table, lantern, radio, Farewell. Then **one complete chapter** before chapters 2–12. |
| 5 | Three tools on every object becomes a routine | Medium | One sweep covers a whole room. Radio has 3 questions. New skills in every chapter (6.6). Quick stamps. |
| 6 | A logical answer is not accepted | Medium | The solver lists all valid pairs. A refusal always names an answer that is still possible. Testers report "this should work too". |
| 7 | It looks too close to Ghost Case | Medium | Section 17.3, and the picture comparison in the art test |
| 8 | UV needs extra pictures (old and fresh layer) | Medium | At most 5 UV places per case, mostly in close-ups |
| 9 | **The player sees the machine.** After 60 files the pattern is known: strip, print, conflict, goodbye. | **Very high. The biggest risk.** | 12 case shapes, new equipment, similarity gate, odd files. Tests P4 and P5. |
| 10 | **Hundreds of sad goodbyes become numb** | High | At least one third light or funny ghosts. Parcels have no goodbye scene. |
| 11 | Small texts feel like forms, or AI writing repeats itself | High | One special human detail in every seed. Check for repeated phrases. A second reader. |
| 12 | The solver says "fair", the player says "unclear" | **High.** Both paper tests found this. | Second reader before the solver (CR13), AI reader for every file, human sample |
| 13 | Too much art for one weak PC (about 1,230 hours, first estimate) | High | Measure the first 3 rooms. Then calculate again. |
| 14 | Nobody tests 164 hours | High | Human play of all story, cold and odd files, and a sample of the rest |
| 15 | Many months of work before we know if players like it | High | Paper tests, then chapter 1 with a gate |
| 16 | The case rules (7.8) make each case harder to write | Medium | Write 12 files by hand first (P2). If a rule refuses too many good cases, we discuss the rule. |

More about risks 9–15: 10, section 7.1. If we must cut, the order is in 10, section 7.3. Story cases, odd files and testing are never cut.

### 17.2 Decisions and open questions

**Decided by the owner (2026-12-26)**
1. Ages 13+ only.
2. No failed endings. Every ghost finds peace.
3. The haunted office is the tutorial.
4. "Remove ads" also gives all optional rewards without ads.
5. Hint levels 2–3 and skips become free with patience.
6. The release is large, for about 6 months of play.

**Open for the owner** (questions 1 and 3–7 are explained in 10, section 10.1)
1. **Memory glass** as a fourth tool from chapter 4: yes or no? My advice: yes. This is now urgent, because chapter 4 is built around it.
2. **Forced ads:** never within **20 active minutes** of the last full-screen ad. Is this number OK? My advice: yes.
3. A large release needs a long time. Is "large, but later" right, with chapter 1 tested first?
4. Our estimate is about 5½ months, not 6. Is this enough?
5. Players see the same houses about 7–8 times, always with another person. Is this OK?
6. Languages: English only at first? My advice: yes.
7. Can you find 5 real people (13+) for the paper tests?

**Open for the director**
1. Who runs the third paper test, with the example of version 2.1? The players must not know the older versions. The test sheet must show the open answers after each refusal (7.5).
2. Can P2–P6 be done before the generator is built?
3. **Closed. Decided by the director (2026-12-27):** puzzle codes are fixed for each case in version 1.0, and hints may be fixed text. Reason: this is simpler, it can be tested, and a reader can check every hint. Codes that change for each player are in the Later list (17.4).
4. The forced ad starts after the tap on "Back to the office". R2 allows the order results, ad, menu. Please read the Google page again before release, to be sure that this moment is safe.
5. The side columns and the tool bag (13.2) must be tested on a 16:9 phone.
6. Is a 7th file allowed on the desk? I say: the desk never holds more than 6 house files. When 4 are finished, 4 new ones come. 10, section 2.2 can also be read as "6 new ones".

### 17.3 Where we are close to another game, and how we differ

The parts about Ghost Case, Elmwood, Echoes and Adventure Escape come from our research files. The parts marked * come from my general knowledge and were not checked.

| Our idea | Similar to | How ours is different |
|---|---|---|
| Detective helps restless ghosts, map, office | Ghost Case | Our tools make the evidence. The ghost is a witness who can be wrong. The office is a haunted home, not a police station. The map shows clue marks. |
| Comparing two cards on a table | Elmwood ("connect the clues"), Echoes (case board) | Ours needs a decision: MATCH or CONFLICT. Most pairs are tool readings. No photo wall with red string on this screen. |
| Three answers for a case | Duck Detective* and other deduction games* where you fill words into a sentence | We have no sentences with gaps. The player chooses an answer and must support it with two proofs of different kinds. |
| Giving a card to a character | Courtroom games* where you show proof against a lie | Our ghost does not lie, and we do not attack it. The proof comforts. |
| EMF, UV, radio | Ghost-hunting games* where tools name a ghost type from a list | We have no ghost types and no list to tick. The tools are about one person's life. |
| Final scene with the ghost | Ghost Case (ritual with good and bad ending) | No ritual, no wrong move that ruins the end. Three beliefs, three answers, one gesture. |
| Hint levels and paid skip | Elmwood, Adventure Escape | Level 1 always free, all levels free with patience, hints saved forever |
| Hidden extras | Ghost Case (owls) | A hidden **truth**, found by thinking, not a hidden object |
| Looking into the past (Memory glass) | Several games* | Must be checked for closeness before we draw it: name, frame, and how it moves |
| Many small logic cases | Daily murder-logic puzzles* | No grid of suspect, weapon and room. The player makes the evidence with tools. |
| Built case files | Detective games with generated cities* | Ours are built in the studio, start from a writer's seed, and are fixed and checked |
| Single puzzles beside a story | Puzzle adventure series* | Our puzzles are locks and things left by the dead. Four types come from our own tools. |
| A town that becomes bright | Restoration and decoration games* | No stars or money. A window becomes warm because a person was helped. |
| Objects in a parcel | Mail-order mystery boxes and repair games* | Tool readings and one proof. No repairing. |

The full list is in 10, section 9. A researcher must check all lines with * before we build.

**Visual warning:** red string on a cork board is a cliché. R7 suggests red string on the map. I advise no red string on the table or the big board. Use brass stamps and glass panes. They are our own signs.

### 17.4 Later (out of scope now)

- Draught candle
- More second-hand mysteries, seasonal letters
- A hard mode for replays: no "clues left" marks, no spark at the lantern
- A case where the client lies on purpose. (In chapter 7 the client is **wrong**, not lying. That is in the plan.)
- A case where the ghost does not know that it is dead (needs careful writing for ages 13+)
- Player's own notes with free text
- Photo mode for the office
- Voice acting
- A tool to make cases for players
- Tablet layout with journal and room side by side
- Codes that change for each player or each new game. Hints must then read the real code of this player.

---

## 18. Self-check

### 18.1 Complaints from the owner's research (Part A)

| # | Complaint | How this design avoids it |
|---|---|---|
| 1 | Energy timers | None. The radio's 3 questions reset by moving or finding, not by a clock. |
| 2 | Forced Match-3 | None. All puzzles belong to the place and the case. |
| 3 | Home screen full of events | The office has at most 10 quiet things, and they appear one by one. No events, no timers, no red dots except a letter flag. |
| 4 | Visible AI art | Art is R6 and R7's job. The design avoids what looks cheap: large faces, walking people, groups. **Not solved by design alone.** |
| 5 | Rigged drops, useless hints | No random rewards. Hints have three clear levels, and Level 3 gives the full answer and the reason. |
| 6 | Bad ads | One place for a forced ad, only after longer files, never within 20 active minutes of the last one. One ad per reward. "No" is one tap. Ads in play: never. |
| 7 | Dark scenes, tiny objects | Brightness rule also for UV. 150 px areas. Close-ups for small clues. "Show what I can tap". |
| 8 | Accidental taps | Buttons in side columns, gaps, arrows inside the edge. No ad or shop button in rooms. |
| 9 | No sign of finished rooms | Four map marks (4.5) |
| 10 | Lost items, dead ends, no Play button | Items cannot be lost. Automatic case checks (16.4). Large Play button. Save after each action. |
| 11 | Mini-games without skip | Every puzzle has Skip. No sliding tiles, no tilt. |

### 18.2 Mistakes from the verified research (Part B)

| Mistake | How this design avoids it |
|---|---|
| Waiting keys for chapters | The next story case opens when the last one is finished. Always. No clock for side files. |
| Several long ads for one hint, ads after paying | One ad, one level. Buyers never see an ad (decided). |
| Tiny objects, random tapping | See 7 and 9 above |
| Dialogue too long or too often | At most 2 lines at once. Skip. History. The ghost speaks in short pieces. |
| A story that never finishes | Every case has a full ending. The linking mystery has three real answers and ends in chapter 12, in the first release. |
| Short or sudden ending | The Farewell, results, letter, keepsake and a changed office |
| Unclear clues | Card texts, handbook, exact meaning of the stamps, fairness rules, reader test |
| Tools are a gimmick | Cover test, two kinds of proof, conflict between memory and trace. **CR5: a case is refused if one main tool is not needed.** |

### 18.3 The owner's earlier complaint: "too shallow"

| Problem in earlier games | Answer here |
|---|---|
| Rewards without effort | Most points come from findings, panes and puzzles. Nothing is collected by only tapping, except small points for cards. |
| No variety | 33 tool uses, 16 puzzle types with about 80 rules, 12 case shapes, 8 gaps, 5 knots. **Honest limit:** each case idea appears about twice in six months, with other people (10, section 3.8). |
| Weak endings | The player plays the ending with their own proofs |
| No skill to learn | Each tool has four skill steps. The handbook notes show the progress. |
| No choices that matter | Which question to ask, which proof to use, what to tell the ghost |

### 18.4 Fixed decisions

| Decision | Kept? |
|---|---|
| No energy, no Match-3, no ad in play, no ad in the tutorial | Yes |
| At most one forced ad between cases | Yes, and stricter (14.1) |
| Next case opens by finishing the story | Yes. Side files are never needed. |
| 3 hint levels, first free, saved | Yes. Levels 2 and 3 and skips are also free with patience. |
| One purchase: remove ads, with free optional rewards | Yes |
| Large release for about 6 months | **Nearly.** Our estimate is about 5½ months for an average player. |
| Ages 13+ only | Yes |
| No failed endings, haunted office tutorial | Yes |
| Works without sign-in | Yes |
| Zero budget, original | Yes. Names must still be checked, and the lines with * in 17.3. |

### 18.5 Faults from the paper playtests

**First test (T1)**

| Fault | Answer in version 2 |
|---|---|
| The doctor's note solved two questions | CR1, CR2. The note is gone. |
| Wrong answers were not tempting, and "She" was a leak | CR3, CR4. Every wrong answer in 7.7 has a card for it. |
| Question 3 repeated the radio card | CR4. Two answers are about the boat, and the ghost's belief leads to the wrong one. |
| The EMF meter was not needed | CR5. Panes 1 and 3 cannot be lit without it. |
| Pairs that fit both stamps, or fit but are false | 7.3 and CR7 |
| "Source" was not understood | Icons, "kind of proof", and no lost try (6.8, 7.5) |
| Zero readings had no use | 6.2 and CR8. The silent coat rules out Tobin. |
| Ivo's print was a loose thread | CR6. It is part of pane 2. |
| A paper had no day | CR9 |
| Hard words | 6.8 and CR12 |
| Too many cards at once | CR11. Three groups. |

**Second test (T2)**

| Fault | Answer in version 2.1 |
|---|---|
| Pane 2 had two fair answers | W2 says "The flame was out", with a time. The answers name the time too. CR13, checks 30. |
| "A Thursday, before sunrise" had two meanings | "In the night from Thursday to Friday". CR9, check 25. |
| Good-feeling proofs were refused without a clear reason | Open plates and one reason (7.5). The first unfinished proof in each pane is free. CR15. The punch is gone. |
| Pane 3: the natural pair did not cross out the rival, and the answer was easy to guess | The pair folds into F4 and the game asks for the feeling. Answer c is a stronger rival. **Guessing is harder, but still possible.** |
| Too much to remember | 16 cards, no beats in this case, pinned cards. CR14. |

**Not proven yet:** that real people enjoy this version, that a refusal in pane 1 now feels fair (T9), and that file number 100 is still interesting (P5).
