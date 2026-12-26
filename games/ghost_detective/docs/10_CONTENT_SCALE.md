# Content scale: how the game reaches six months of play

Version 1, 2026-12-26. Written by the Game Designer.

**How to read this document**
- `STUDIO_LOOP.md` section 2 is fixed. This document follows it.
- **(SV)** means *start value*: a guess that we must test. All play times, hours and counts in this document are start values, even where the mark is missing. Nothing has been played yet.
- All names are working names. None has been checked for trademarks.
- `02_GAME_DESIGN.md` is called "02" here.

**The plan in one minute**

1. Hand-made story cases alone cannot fill 180 hours. We would need about 290 of them.
2. We build **12 story cases** and about **900 smaller, different things to solve** around them.
3. The computer builds the *logic* of the small cases and proves that each one is fair. **A writer writes the *person* in every case.** No ghost story is used twice.
4. The town has **48 addresses**. Each address has its own written history and several ghosts from different years. So coming back to the same rooms is part of the story, not a repeat that we hide.
5. New tool skills and new kinds of case arrive in **12 chapters**, up to the last month.
6. Our count gives about **164 hours**, not 180. At 1 hour a day this is about **5½ months** for an average player. Fast players will finish sooner.
7. The biggest danger is not the amount. It is that case 150 *feels* like case 40. We can test this on paper before we write code. We should.

---

## 1. The honest arithmetic

### 1.1 Why story cases are not enough

- 180 hours is 10,800 minutes. A story case is about 37 minutes (02, section 3.2). 10,800 ÷ 37 = **about 290 cases**.
- One case needs 5–7 rooms. If every room was new, this would be about 1,750 rooms. At 10–25 hours for each room, that is 17,500–43,750 hours of art. It is impossible.

### 1.2 What we can build instead

| # | Content | How many | Minutes each | Hours |
|---|---|---|---|---|
| 1 | Tutorial case | 1 | 18 | 0.3 |
| 2 | **Story cases**, hand-made | 12 | 37 | 7.4 |
| 3 | **House files**, 2–3 rooms, one ghost | 240 | 18 | 72.0 |
| 4 | **Cold files**, hard, 4–5 rooms, close the story of a house | 36 | 30 | 18.0 |
| 5 | **Odd files**, one special rule each | 24 | 25 | 10.0 |
| 6 | **Parcels**, objects on your workbench, no rooms | 300 | 6 | 30.0 |
| 7 | **Locked cabinet**, single puzzles | 320 | 4 | 21.3 |
| 8 | Daily letters | 200 | 1 | 3.3 |
| 9 | Second-hand objects | 12 | 4 | 0.8 |
| 10 | Big board steps (linking mystery) | 12 | 6 | 1.2 |
| | **Total** | | | **about 164 hours** |

Items 1–7 are **933 separate things to solve**. The earlier puzzle game has 640+. But the number is only useful if they feel different. Sections 3 and 7 are about that.

Not counted: menus, decorating the office, replays, and reading old files. We do not use them to make the number look bigger.

### 1.3 How sure is this?

| Player | Assumption (SV) | Hours | Days at 1 hour a day |
|---|---|---|---|
| Fast, skips text | 65% of the time above | about 107 | 3½ months |
| Average | 100% | about 164 | 5½ months |
| Slow, reads everything | 135% | about 222 | 7+ months |

- A player who dislikes single puzzles and skips the cabinet has about 143 hours.
- **I cannot promise 180 hours for everybody.** To reach 180 on average we need about 53 more house files. I do not advise this now. First we must see if players still enjoy file number 100.
- We must never make cases slower to reach the number.

### 1.4 What each type costs

Two different costs:
- **Art** is counted in hours. These are human-scale estimates (from `R4_art_options.md` and the director). The AI team may be faster. The art test R6 gives the first real number.
- **Writing** is counted in words. For an AI team, typing words is cheap. **Checking** them is not.

| Content | New words shown or used, each | Words, total | New art, each | How it is checked |
|---|---|---|---|---|
| Tutorial | 3,000 | 3,000 | 3 office rooms | Full hand test |
| Story case | 4,000 | 48,000 | 1 own room, close-ups, 2 story pictures | Full hand test by several testers |
| House file | 450 | 108,000 | None. Uses the kit (section 4) | Solver + AI reader + human sample |
| Cold file | 900 | 32,400 | None | Solver + AI reader + human plays each one |
| Odd file | 800 | 19,200 | At most 1 close-up, from the 60 in section 4.1 | Human plays each one |
| Parcel | 120 | 36,000 | None. Uses the object library | Solver + AI reader + human sample |
| Cabinet puzzle | 25 | 8,000 | None. Drawn by code or from the library | Puzzle solver + human sample |
| Daily letter | 40 | 8,000 | None | Rule check |
| Second-hand object | 200 | 2,400 | 1 object, 1 close-up | Full hand test |
| Big board step | 250 | 3,000 | None | Full hand test |
| House history (section 3.2) | 300 | 14,400 | None | Writer and second reader |
| **Total** | | **about 282,000 words** | about 1,230 hours of art (section 4.6) | |

282,000 words is about the length of three novels. The real bottlenecks are therefore:
1. **Art time on one shared PC.** At 25 hours a week, 1,230 hours is about 49 weeks.
2. **Human play time.** To play everything once takes about 164 hours for one person. No solver can say if a case is touching or boring.
3. **Quality of writing** over hundreds of small stories.

Code is not in this table. The architect must estimate it.

---

## 2. The layers

### 2.1 What each layer is for

| Layer | What the player feels | Why the game needs it |
|---|---|---|
| **Story cases** (12) | "This is a big one. Something is behind all this." | Twists, the linking mystery, the best rooms. Research says story is the main reason for 5 stars. Each one opens a chapter and teaches its new skill. |
| **House files** (240) | "Who lived here before? I know this house." | The normal evening case: a full deduction and a goodbye in about 18 minutes. |
| **Cold files** (36) | "Now I understand the whole house." | The reward for knowing a house. Hard. Two ghosts or more. |
| **Odd files** (24) | "Wait, I have never seen one like this." | Surprise. Each breaks one habit of the player. |
| **Parcels** (300) | "Just one more." | A real deduction in 6 minutes, for the bus or before sleep. |
| **Locked cabinet** (320) | "My hands and my head, no story today." | A different kind of thinking when the player is tired of evidence. |
| **Daily letter** (200) | "A small hello." | 1 minute. Never required. |

We do not have a layer of "the same case but harder". That is repetition. An optional **hard lamp** mode (no "clues left" marks) may exist for replays, but it does not count as content.

### 2.2 How a chapter works

The game has 12 chapters. One chapter is about 13–14 hours, so about two weeks at 1 hour a day.

1. **The story case opens the chapter.** It shows a new street (chapters 1–8) and teaches one new skill.
2. **When it is finished, two things open at once:** the next story case, and the files of this chapter.
3. **Side files are never needed for the story.** A player who only wants the story can play all 12 story cases one after the other. This keeps the fixed rule: the next case opens by finishing the story.
4. **A choice of 6 house files is on the desk.** After any 4 are finished, the next group arrives. No clock is used. The player is never stuck on one file.
5. **An odd file** arrives after every 10 finished house files.
6. **A cold file** opens when all 5 house files of an address are finished (for 36 of the 48 addresses).
7. Parcels and cabinet puzzles of the open chapters are all free to choose.

If a player rushes the story, variety is still safe: the new kinds of thinking live in the files of each chapter, not in the calendar.

### 2.3 What one chapter contains, on average

| Story | House files | Cold files | Odd files | Parcels | Cabinet | Board |
|---|---|---|---|---|---|---|
| 1 | 20 | 3 | 2 | 25 | about 27 | 1 |

Chapters 1 and 2 have no cold files, because no house is complete yet. Later chapters have 3 or 4.

### 2.4 One week with a story case (example)

| Day | About 1 hour |
|---|---|
| Mon | Letter, 2 house files, 2 parcels, 1 cabinet puzzle |
| Tue | Letter, story case, board step, 2 parcels |
| Wed | 1 cold file, 1 house file, 2 cabinet puzzles |
| Thu | 5 parcels, 1 house file, 2 cabinet puzzles |
| Fri | Odd file, 1 house file, 2 parcels |
| Sat | 3 house files |
| Sun | 1 second-hand object, 2 house files, 2 parcels |

The player decides. The game only offers a mix. The desk always shows the length: **short (6 min), evening (18 min), long (30+ min)**.

### 2.5 The short forms of the case

The main loop of 02 stays: tools, table, lantern, goodbye. Smaller files use less of it.

| | Story | House file | Cold | Odd | Parcel |
|---|---|---|---|---|---|
| Rooms | 5–7 | 2–3 | 4–5 | 2–4 | 0 |
| Cards | 18–24 | 9–13 | 16–22 | 10–18 | 4–7 |
| Findings | 6–8 | 3–4 | 6–8 | 3–6 | 1–2 |
| Puzzles | 5–6 | 1–2 | 3 | 1–3 | 0–1 |
| Lantern panes | 3 | 3 | 3 | 1–3 | 1 |
| Two proofs from two sources | Yes | Yes | Yes | Yes | Yes |
| Farewell | 3 beliefs | 1 belief | 2 beliefs | 1–2 | A closing line. The object changes. |
| Kind truth | Yes | No | Yes | No | No |

---

## 3. The generator

### 3.1 The main decisions

1. **The generator works in our studio, not on the phone.** It makes many cases. We check them, keep the good ones, and ship a fixed list. Every player gets the same tested case number 87. A bad case cannot appear by chance.
2. **The generator never invents a person.** A writer writes a **seed** for every file. The generator builds the logic, the places, the false leads and the hints around it.
3. **One seed makes one case.** It is never used again with other names.
4. We make about 3 versions of each seed (SV). The checks reject weak ones. We keep the best one.

This means the generator saves *building and checking* work. It does not replace the writer.

### 3.2 House histories come first

Before any seed, the writer makes one page for each of the 48 addresses: who lived here, in which years, and how they are connected. Five or six people for each house, over about 100 years.

The seeds come from these pages. So the 5 house files and the cold file of one address belong together. The player slowly learns the life of a house. This is the best protection against "random cases".

### 3.3 What a seed contains (hand-written)

| Part | Example |
|---|---|
| Ghost, and 2–4 other people | Oda Fenn. Her nephew Lewin. The lodger Marta Roe. |
| What happened (3–6 simple events with time and place) | Every Sunday she set two cups. This Sunday she died in her chair at about 4. Lewin came later, found her, washed the second cup and put it back. |
| What the ghost saw, and did not see | She did not see him come. |
| Knot (02, section 9.2) | Missed goodbye |
| The tie: one object and one feeling | Tea tin, Longing |
| What it needs | To know that he came |
| The human detail that makes this case special | He always washed his own cup, because she had taught him |
| Texts: client call, 2–4 special cards, the painful belief, last words, thank-you letter | About 300–350 words |

The rest of the 450 words are the special lines for the answers and the reasons against wrong answers.

### 3.4 From the truth to the clues

The generator starts with the truth. Every clue is a **result** of something that happened. Nothing is placed only to confuse.

| From this true fact | The generator makes |
|---|---|
| A person touched a thing | A UV print. Later prints lie on top of earlier prints. |
| Someone cleaned | Wipe marks. Older prints below are gone. |
| A thing was moved | A clean shape in the dust, and the thing in another room |
| The ghost has a tie | An EMF strip: height, feeling, beats |
| The room has electricity | House hum on top of some strips |
| What the ghost saw | True radio lines |
| **What the ghost did not see + the natural wrong conclusion** | **The false belief.** So the ghost is wrong for a good reason, and never lies. **It is wrong only about this one thing.** Everything else it says is true, so the solver and the player can use it. |
| Ordinary life | Papers: notes, bills, tickets, labels |

**Eight reasons why a ghost can be wrong ("gaps").** Each seed has one:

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

**False leads** come from the same truth. The generator picks 1–4 from this list:

| # | False lead | The card that clears it |
|---|---|---|
| L1 | A high needle is only house hum | The switch, then a new strip |
| L2 | A strong tie to another person's thing | Its true owner on a paper |
| L3 | The brightest print is from the client or police | The time of their visit |
| L4 | Glue, soap or tonic water glows | An ordinary object nearby |
| L5 | A real radio station sounds like a message | The same words in a second room |
| L6 | An own coat is silent | A paper: the coat was borrowed |
| L7 | A paper tells an old plan that changed | A later paper |
| L8 | Two people have the same first letters | A second detail: glove, year, handwriting shape |
| L9 | The ghost's belief sounds like a fact | A trace against it |
| L10 | An object is in the wrong place | The shape in the dust |

**Rule:** a false lead without a clearing card is not allowed. The solver rejects it.

### 3.5 How the solver proves that a case is fair

The solver writes down **every possible story** for the case: each person as the ghost, with each "what happened", with each "what it needs". For a house file this is about 3–4 × 3 × 3 = 27–36 stories. Every card crosses out the stories that do not fit.

| # | Check | It must be true |
|---|---|---|
| S1 | **One answer** | With all cards, exactly one story is left |
| S2 | **Every wrong answer has a card against it** | This card also makes the detective's reply (02, section 7.5) |
| S3 | **Valid proofs** | A pair of cards is valid if it crosses out *all* wrong answers of this pane, using at least two sources. Every pane has at least 3 valid pairs (parcels: at least 2, because they have few cards). A card that is in all pairs cannot be missed. |
| S4 | **No single key** | No one card and no one source (papers, EMF, UV, radio) can cross out all wrong answers alone |
| S5 | **No guessing** | A simulated careful player starts with the open rooms. At each step there is something they can *know* or *reach*. They never need to choose blindly. |
| S6 | **No dead end** | A simulated player who acts in random order can always finish |
| S7 | **Every finding is safe** | For each pair of cards the solver knows MATCH, CONFLICT or no link. A pair that a player could defend is accepted. |
| S8 | **Puzzles** | Each puzzle has exactly one solution, or all solutions are accepted. Its clue is reachable first. |
| S9 | **Lazy robots fail** | See below |
| S10 | The checks of 02, section 16.4 | All pass |

**Lazy robots (S9).** These are simple programs that do not think. One always chooses the person with the strongest needle. One chooses the brightest print. One chooses the oldest person, one the person with the most text, one the first in the list. Over a whole chapter, no lazy robot may be right more than about 40% of the time (SV). If a robot wins, players will learn the same trick, and the game is dead.

**The limit of the solver.** It checks logic, not language. If a sentence says more than the writer thinks, the solver does not see it. So an AI reader, who gets only the card texts, must also solve every case. If its answer is different, the case goes back.

### 3.6 A small example: pane 1 of "The Second Cup"

Question: who is the ghost? Oda, Lewin or Marta?

| Card | Source | What it says | Crosses out |
|---|---|---|---|
| C6 Letter by Lewin, dated one year later | Paper | He was alive then | Lewin |
| M2 Marta's daily shawl gives 0 | EMF | Not her | Marta |
| W2 Asked about the shawl: "Not mine. Too bright for me." | Radio | Not her | Marta |
| W1 "I set two cups. Nobody came." | Radio | The ghost waited here | Nobody alone |
| F1 Lewin's hand is the last one on the second cup | UV + paper (MATCH) | He came that Sunday | Nobody alone |
| F2 W1 against F1 | Radio + UV + paper (CONFLICT) | The visitor came, but the ghost does not know it | Lewin |

| Pair | Crosses out both? | Two sources? | Result |
|---|---|---|---|
| C6 + M2 | Yes | Yes | **Valid** |
| C6 + W2 | Yes | Yes | **Valid** |
| F2 + M2 | Yes | Yes | **Valid** |
| F2 + W2 | Yes | Yes (F2 also contains UV and paper) | **Valid** |
| M2 + W2 | No, Lewin is still possible | Yes | "This card does not prove it." |
| W1 + W2 | No, Lewin is still possible | No, both are radio | Refused, with the normal line |

Four valid pairs. No card is in all of them. No single source is enough. The pane passes. Panes 2 and 3 are checked in the same way.

**Hints come from the same work.** Level 1 is the place of the next useful card. Level 2 is the rule that connects two cards. Level 3 is the answer with the solver's reasons. So a hint is always right, and it can never show a wrong code.

### 3.7 Difficulty

Each file gets a difficulty from 1 to 10. The first formula (SV) adds these parts:

| Part | Easy | Hard |
|---|---|---|
| Longest chain of thinking steps | 2 | 7 |
| People to choose from | 3 | 6 |
| False leads | 1 | 4 |
| Valid proof pairs | 6 or more | 3 |
| Cards that need a new or rare skill | 0 | 3 |
| Distance between two cards that belong together | Same room | Different rooms or tools |
| Puzzles | Easy | One hard |

- **The ramp goes in waves, not in a straight line.** In each group of 6 files: 2 easy, 3 normal, 1 hard. The average rises slowly: about 2 in chapter 1, about 7 in chapter 12.
- After each new skill, difficulty goes down for a few files.
- The formula is only a guess. After the first test we compare it with real times and real wrong answers, and change the weights.

### 3.8 How we stop cases from feeling the same

A case has six main directions of variety:

| Direction | Values |
|---|---|
| **Case shape** (what kind of question it is) | 12 (section 5.2) |
| **Key trick** (the tool idea that opens the case) | 33: the 21 uses in 02 section 6, and 12 from new equipment |
| Gap (why the ghost is wrong) | 8 |
| Knot (why it stays) | 5 |
| Address and time of day | 48 × 3 |
| People and their relation | New in every seed |

**The honest count.** If we multiply everything, we get a very large number. That number means nothing. A player does not feel "same case, other wallpaper" as new.

What a player really feels is the **case shape together with the key trick**. That is 12 × 33 = 396 pairs. Many do not work together. I guess that about 40% do (SV). This gives **about 160 really different case ideas**. We have 300 case files (240 + 36 + 24). So each idea appears **about two times** in six months, with another gap, another house and another person.

I think this is good enough. It is not "never repeated". It is "you will not notice". Section 7.2 tests this.

**The similarity gate.** The studio tool compares each new file with all others:

| Rule (SV) | |
|---|---|
| Shape + key trick pair | At least 60 house files apart. At most 3 times in the game. |
| Same shape + trick + gap | Never twice |
| Same case shape | Never 2 times in a row |
| Same knot | Never 3 times in a row |
| Same address | At least 5 other house files in between |
| Same key object | Not again in the next 40 files |
| Same goodbye gesture | Not again in the next 12 files |
| Text | No shown sentence is the same in two files, except handbook and button texts and short standard replies |

If the gate says no, the file is changed or removed.

### 3.9 What must be written by hand

| Item | Amount |
|---|---|
| Story cases and tutorial | All of it |
| House histories | 48 pages |
| Seeds and texts for house, cold and odd files | 300 |
| Seeds for parcels | 300, about 120 words each |
| Standard reactions of the detective and the ghost ("no link", "wrong partner", "I never saw this") | About 600 lines, so that they do not repeat too soon |
| Goodbye gestures | About 20, used by the shorter files. Story cases have their own. |
| Rules for each case shape | 12 |
| One idea for each odd file | 24, built from about 12 rule switches in the data |

The generator does: placing clues, strips, prints, station noises, times and dates, puzzle boards, proof lists, hint structure, difficulty, and all checks.

### 3.10 Parcels and cabinet puzzles

**Parcels.** Somebody sends 1 box with 3–5 objects and one question: "Which of these belonged to my mother?" "Were these two sent by the same person?" "Is this thing haunted at all?" The player uses the tools on the workbench. One pane, two proofs. The same solver checks them.

**Cabinet.** Locks, torn letters, circuits and scales left by the dead. 16 puzzle types × 20 boards = 320. Each type has about 5 *twists* (a new rule, not only more pieces), so 80 different rules with about 4 boards each. No timer. All optional. Every one has a skip. No tile-matching, no sliding tiles.

---

## 4. Art reuse without sameness

### 4.1 The target

| Item | Number (SV) |
|---|---|
| **Base rooms built in Blender** | **45** |
| – Office rooms | 3 |
| – Special rooms, one for each story case | 12 |
| – Kit rooms (parlour, kitchen, bedroom, attic, cellar, shop, workshop, stairs...) | 24 |
| – Shared town places (station, churchyard, market, records room, post office, landing) | 6 |
| **Dressed rooms made from the kit rooms** | 120 (24 × 5 dressings) |
| **Different full room pictures** | **141** (120 + 3 + 12 + 6) |
| Light moods for each | 3 (evening, night with lamps, early morning) |
| Large furniture and props | 120. At most half from CC0 packs, always with our material and line. |
| Evidence objects | 240, each with 3 states (normal, marked with a name or letters, broken or mended) |
| Close-up views with free places for clues | 60 |
| Ghosts | 10 bodies × 36 signs (hat, tool, hair, flower), 3 poses |
| Living people | Photos and silhouettes only (R7) |

### 4.2 What a "dressing" is

A kit room is an empty room with fixed places for things: 3 large places, 4 medium places, 10 small places. A dressing changes:
- wallpaper, floor, trim and palette;
- the large furniture and where it stands;
- the window view and the door type;
- the mirror side (left and right exchanged);
- the age: about 1900, 1930, 1960 or today.

Two rooms with the same shell must differ in at least 4 of these 5 points. A script builds the scene, and Blender renders it as a complete picture. So shadows and lines are correct.

### 4.3 How rooms become addresses

- 48 addresses × 2 own rooms = 96 dressed rooms.
- 12 addresses get a **second age** for both rooms = 24 more. Total 120.
- A house file uses the 2 rooms of its address, and sometimes 1 shared town place.
- A cold file uses the address, a neighbour's address, and sometimes a shared place.
- A story case uses its own special room, 2 addresses of the street and 1 or 2 shared places. That is 6 or 7 rooms.

**The town opens in streets:**

| Chapter | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9–12 |
|---|---|---|---|---|---|---|---|---|---|
| New addresses | 8 | 8 | 8 | 6 | 6 | 4 | 4 | 4 | 0 new, but 3 old addresses each appear in **another age** |

### 4.4 The honest count of repeats

House, cold, odd and story cases together make about 360 visits to 48 addresses. So the player sees each address **about 7–8 times in six months**. The base shape of a kit room is seen more often, in different clothes.

The player *will* know the rooms. We cannot hide this, so we use it:
- Each visit is **another time and another person** of the same house.
- The player reads the house better each time. "The cup shelf was here in the other file."
- After the last case, the house looks lived-in and bright.

### 4.5 What must change on each visit

At least 4 of these:
1. Light mood
2. One or two of the 3 large furniture groups (each dressing has 3 swap patches)
3. The evidence objects and their places
4. State patches: open drawer, covered mirror, packed boxes, party table, snow or rain at the window
5. Which close-ups are active
6. Where the ghost stands
7. The entrance: the player starts in the other room

### 4.6 Art cost

| Work | Count × hours (SV) | Hours |
|---|---|---|
| Office rooms (the first are slow) | 3 × 20 | 60 |
| Special rooms | 12 × 15 | 180 |
| Kit rooms with places for things | 24 × 12 | 288 |
| Shared places | 6 × 12 | 72 |
| Dressings: choose, render, check | 120 × 1 | 120 |
| Furniture and props | 120 × 0.75 | 90 |
| Evidence objects | 240 × 0.5 | 120 |
| Close-ups | 60 × 2.5 | 150 |
| Ghost kit | | 100 |
| Story pictures | | 48 |
| **Total** | | **1,228** |

141 rooms made one by one would cost 1,410–3,525 hours. With the kit, the same rooms cost about 720 hours (the first five lines). UI, icon and store pictures are not included.

**Phone storage:** one room picture is about 1.2 MB (R7). 141 pictures are about 170 MB, before patches, close-ups and sprites. The architect must plan this early. If it is too much: load by chapter, render some rooms smaller, or store fewer light moods. Light moods should be made with colour and light layers in the game, not as 3 full pictures. This is not tested.

---

## 5. Variety of play

### 5.1 New equipment

All of it is earned in story cases. None is sold.

| Chapter | Equipment | What is new to think about | New tricks |
|---|---|---|---|
| 4 | **Memory glass** (02, section 6.7) | The same room at an earlier moment. What is different, and why? It can show the second age of an address, so the art is used twice. | 3 |
| 6 | **Light filters** for the UV light | Ink, glue and soap can be separated. Each has its own pattern, not only a colour. | 3 |
| 8 | **Second wand** for the EMF meter | Measure two things at once. Do they answer together, in turn, or against each other? | 3 |
| 10 | **Long aerial** for the radio | Ask two ghosts the same question. Where do their memories differ? | 3 |

Only the Memory glass is a new tool. The other three are parts for old tools. They need few new screens.

### 5.2 Schedule: what is new, and when

Weeks are for 1 hour a day. For faster or slower players only the order counts.

| Ch. | Weeks | New skill | New case shape | New puzzle types | How it plays now |
|---|---|---|---|---|---|
| 1 | 1–2 | Promise, Fear, counting beats, comparing hands | **Whose ghost?** and **The order of an evening** | Number locks, torn things, circuits, compare | Learn to trust nothing at first sight |
| 2 | 3–4 | Guilt, two tools at once, rings on the plan, bells | **The hidden place** | Put in order, rings on the plan | You measure *space*, not only things |
| 3 | 5–6 | Mixed strips, paths, what the ghost does not know | **The missing object** | Overlay, who was where | You search for what is *not* there |
| 4 | 7–8 | **Memory glass** | **One room, two dates** | Symbol locks | You compare *times* |
| 5 | 9–10 | Two ghosts, the cleaned place | **Two lives in one house** | Hum hunt (new, 13) | Sort first, then solve |
| 6 | 11–12 | **Light filters** | **The moved thing:** the ghost came with the furniture | Layers (new, 14) | The house is innocent. Follow the object. |
| 7 | 13–14 | Ask the radio about a *finding*, not only a card | **The client is wrong** | Scales | You doubt the living, too |
| 8 | 15–16 | **Second wand** | **The unfinished task** | Codes | You prove *connections* between things |
| 9 | 17–18 | Proving that something is absent | **Nobody is here:** it is only wires and wind, or a lonely client | Linked levers | "No ghost" can be the answer |
| 10 | 19–20 | **Long aerial** | **Two witnesses** who remember differently | Wave ends (new, 15) | You ask, and compare memories |
| 11 | 21–22 | Using cards from several addresses | **The long walk:** one case in three houses | Small table logic (new, 16) | You think about the whole street |
| 12 | 23–24 | The changing beats of the linking mystery | All shapes, mixed. No label says which one it is. | All, mixed | You decide what kind of case it is |

This is 24 weeks. The average in section 1.3 is a little less, about 23½ weeks.

**The four new puzzle types** use our own tools:
- **13 Hum hunt:** find which wires to switch off so that only the ghost's pulse is left.
- **14 Layers:** five hands touched one door. Put them in the right order by looking at what covers what.
- **15 Wave ends:** join voice pieces from two speakers into two messages.
- **16 Small table logic:** six cards, three possible stories, cross out two.

**Rules**
1. When a new shape arrives, about 6 of the next 20 house files use it. Then it joins the mix.
2. Old skills return every 2 chapters in a new combination.
3. **Each case shape has its own lantern questions.** For example, "Nobody is here" asks: Is there a ghost? What makes the signs? What does the client need?
4. **"Nobody is here" files must be announced as possible.** The handbook says it in chapter 9. The ending is still kind: we help the living client.

### 5.3 What must become faster

The same finger movement for the 400th time is boring, even if the case is new. So **what you have mastered becomes quick**:
- After about 15 correct readings of a simple strip shape (SV), the notebook offers this stamp in one tap. The player can turn this off.
- After chapter 2, holding still takes less time.
- Mixed strips, feelings that are wrong for the story, and all new skills are never automatic. Here the player still thinks (pillar P1).

---

## 6. Long-term goals without grind

| Goal | How it grows | What the player gets |
|---|---|---|
| **The town map** | 48 dark houses. One window becomes warm for each finished file. | A bright town at the end. The best picture of six months of work. |
| **House histories** | Each finished file writes one page. After 5 files the house is complete. | You see how the lives in this house touched each other. In 36 houses this opens the cold file. |
| **The linking mystery** | One seven-beat strip and one board step for each story case. **Three parts of 4 cases. Each part ends with a real answer.** The end is in chapter 12. | The main story. Never paid, never waiting. |
| **The register of names** | One line with the last words of every ghost | A quiet book to read again. No art needed. |
| **Keepsakes** | 12 from story cases, 1 from the tutorial, 36 smaller ones from cold files | They stand in the office. |
| **Office** | About 60 decorations for points (SV), most made by changing colours and patterns. Some appear only after a chapter. | A room that looks like *your* office |
| **Second-hand objects** | 12, one for each chapter | A small story, then the object works again |
| **Handbook notes** | For every shape, trace and new skill | Mastery, and quick stamps |
| **Seals** | Three for story and cold files. One (**Clear Mind**) for house and odd files. None for parcels. | Pride. Nothing is locked behind seals. |
| **Achievements** | About 30 (SV), spread over all chapters. The first 5 stay in the first hour. | See section 8 |

**What we refuse:** streaks, seasons, limited-time events, waiting, "collect 50 of these", or a case that opens only for points.

**When everything is finished,** the game says so honestly: a last scene, a bright town, and thanks. It does not pretend that there is more.

---

## 7. Risks and honest verdict

### 7.1 Where generated files can feel hollow

| # | Risk | How bad | What we do |
|---|---|---|---|
| 1 | **The player sees the machine.** After 60 files they know the pattern: strip, print, conflict, goodbye. | **Very high. The biggest risk.** | 12 shapes, new equipment, the similarity gate, odd files. Test in 7.2. |
| 2 | **300 sad goodbyes become numb** | High | Not every ghost is sad. At least one third of the files are funny, proud, stubborn or silly (SV). Parcels have no goodbye scene. |
| 3 | Small texts feel like forms | High | One special human detail in every seed. No seed without it. |
| 4 | AI writing repeats itself: same names, same letters, same last words | High | Text check for repeated phrases. Name list without doubles. A second reader for every chapter. |
| 5 | The solver says "fair", the player says "unclear" | Medium | AI reader for every file, human sample |
| 6 | Too much art for one weak PC | High | Measure the first 3 rooms. Then calculate again. |
| 7 | Nobody tests 164 hours | High | All story, cold and odd files by a human. At least 10% of house files and parcels, about 10 hours. If more than 1 of 10 is bad, the whole group goes back. |
| 8 | We work for many months before we know if players like the heart of the game | High | Paper test before code. Then chapter 1 completely, with a gate, before chapters 2–12. |
| 9 | A story case is clearly better than a house file, and players feel the difference | Certain | Do not hide it. Call them "files", show the length, and let the story be the highlight. |

**About risk 7.** The four AI players in the studio plan can check logic and text. They cannot tell us if month 4 is boring. Only people can.

### 7.2 Test on paper, before any code

| # | Test | How | Good result (SV) | If it fails |
|---|---|---|---|---|
| P1 | **Does the format work?** | T2 and T3 in 02, section 12.4 | As written there | Fix the heart first. Stop this plan. |
| P2 | **Can we make them?** | The writer makes 12 house files by following section 3 by hand. Printed cards, simple drawings of strips and prints. | All 12 pass S1–S4 when checked by hand | Change the rules |
| P3 | **Hand-made or built?** | 3 free hand-made small cases and 3 built by the rules. 5 people play all, in mixed order, and give 1–5 for "I cared" and "I had to think". | Built cases are at most 0.7 points lower | More hand-written parts, fewer files |
| P4 | **Do they feel the same?** | 10 files over several days. Four of them share a shape in pairs. Ask: "Were any two the same case?" | At most 1 of 5 people names a pair | More distance, or fewer files |
| P5 | **Is the tenth still interesting?** | After file 3, 6 and 10 ask: "One more?" | At least 4 of 5 say yes at file 10 | The amount is wrong. See 7.3. |
| P6 | **Lazy player** | Tell one person: "Solve it without reading." | They fail most of the time | Better false leads |

P4 and P5 decide if six months is possible. They need about 3 hours from each person, and paper. **I advise doing them before the generator is built.** AI players can do a first pass, but they do not get bored, so they cannot answer P5.

### 7.3 The numbers for release

| | **Recommended** | Smallest amount that I would still call "large" | Story only |
|---|---|---|---|
| Story cases + tutorial | 12 + 1 | 8 + 1 | 12 + 1 |
| House files | 240 | 120 | 0 |
| Cold files | 36 | 12 | 0 |
| Odd files | 24 | 8 | 0 |
| Parcels | 300 | 150 | 0 |
| Cabinet puzzles / types | 320 / 16 | 160 / 12 | 0 / 12 |
| Letters | 200 | 100 | 0 |
| Base rooms / room pictures | 45 / 141 | about 32 / about 95 | about 45 or more |
| **Average hours** | **about 164** | **about 79** | about 8 |
| **At 1 hour a day** | **about 5½ months** | about 2½ months | about 1 week |

- The middle column is **below** the owner's decision. It is only a safety line. If tests P4 or P5 fail, the owner must decide between fewer files and weaker files. I would choose fewer.
- **If we must cut, cut in this order:** cabinet puzzles, parcels, second-hand objects, house files in chapters 9–12. Never cut story cases, odd files or testing.

### 7.4 Verdict

1. **Is six months possible?** Nearly. About 5½ months for an average player, by our own estimate. No update is needed in this time.
2. **Is it "never repeated"?** The people, the texts and the answers: yes, never repeated. The rooms: seen about 7–8 times, with changes. The case ideas: each about twice.
3. **What is the trade?** A large game takes much longer before the first player sees it. The research says small new games usually stay small, and that hours do not replace story quality. The money risk is zero, but the time risk is large.
4. **My recommendation:** accept the numbers in the first column as the goal. Build **one complete chapter first** (tutorial, story case 1, 20 house files, 25 parcels, about 27 cabinet puzzles). Test it with real people. Build the other eleven only after that. This does not change the size of the release. It only protects it.

---

## 8. Effect on the other documents

### 8.1 `02_GAME_DESIGN.md`: every section that must change

| Section | Change |
|---|---|
| Header, "The design in one minute" | Add one line: 12 story cases plus files. |
| 1, pillar P7 | "Many cases" now means 900+ items. Add the question: "Is this new for the player, not only new data?" |
| 3.2 One case | Say that 30–40 minutes is for story cases. Add the short forms (2.5 here). |
| 3.3 Across cases | The next *story* case and the chapter's files open together. |
| 3.4 Goal | Add the case length label. "Last time" card for several open files. |
| 4.1 Size of a case | Add columns for house, cold, odd files and parcels. |
| 4.5 Map | Add the town map above the house map. |
| 4.6 Backtracking | Steps "3 rooms, 2, 1" are only for story and cold files. |
| 6.1 Cover test | For files, `says`, `careless` and `compare` are filled by the generator and read by a person. Add quick stamps (5.3). |
| 6.2, 6.3, 6.4 | Add second wand, light filters, long aerial, and "ask about a finding". Add their tricks. |
| 6.6 Freshness table | Replace the table of 5 cases with the 12 chapters (5.2 here). The rule "2 uses of each tool in a case" is only for story and cold files. |
| 6.7 More tools | Memory glass becomes part of the plan, in chapter 4, if the owner agrees. Candle stays "later". |
| 7.4 Lantern | Parcels have 1 pane. Odd files have 1–3. The questions depend on the case shape. The Memory glass counts as its own source. |
| 7.6 Fairness | Parcels need 2 valid pairs, not 3. Define "valid proof" as in S3. The solver makes the list. |
| 8.1 Puzzle families | All 12 are needed for release, plus 4 new types. Add twists. The sentence "First release: build families 1, 3, 4..." is no longer true. |
| 8.2 Difficulty | Add the 1–10 scale and the waves. |
| 9.1 Ghost comes closer | A shorter version for house files. |
| 9.2 Knots | Add the 8 gaps. Add happy and funny ghosts. |
| 9.3 Farewell | Short version: 1 belief, library of about 20 gestures. |
| 9.4 Outcomes | Kind truth and choice only in story and cold files. |
| 9.5 Results | Small results screen for files and parcels. Seals as in section 6. |
| 9.6 Hook | Only after story cases. |
| 10.2 Hints | Texts for files are made from the solver's reasons. |
| 10.3 Patience | 10 minutes is longer than a whole parcel. Shorter times for short content, for example 2 and 5 minutes, or the same number of honest tries. |
| 11.1 Points | New amounts for each layer. |
| 11.2 Office | Add the desk with 6 files, the parcel table, the locked cabinet and the register. |
| 11.3 Decorations | 12 second-hand objects, about 60 decorations. |
| 11.4 Linking mystery | 12 steps in three parts, not 5. The answer comes in chapter 12, not in Case 5. |
| 11.5 Collectibles | Kind truths: 48 (12 story, 36 cold). Add house histories. |
| 11.6 Daily letter | A fixed set of 200. After that, old ones return and are marked as old. |
| 11.7 Achievements | More, over all chapters. Number 20, "The Whole Street", now needs over 100 hours: limit it to the story cases. Number 15 moves to chapter 2. |
| 12.4 Tests | Add P2–P6. |
| 13.1, 13.3 Screens and flow | Add: town map, desk choice, parcel table, cabinet, register, house history, Memory glass view. Change "Case shelf": it needs chapters and filters for 300 files. |
| 13.2 Room screen | A fourth tool comes. The tools must go into one bag button, or the column must be tested again. |
| 14.1 Forced ad | New rule needed. See 8.2. |
| 14.2 Rewarded ads | "Once per case" is now 300 times or more. A2 only after story, cold, odd and house files, never after parcels or cabinet puzzles. |
| 14.4 Honest note | "1 or 2 ads in total" is no longer true. |
| 15 Accessibility | Filters need patterns. Quick stamps help tired hands. |
| 16.1, 16.2 Data | Add chapter, address, age, light mood, swap groups, seed, shape, trick, gap, difficulty, odd-rule switches. |
| 16.4 Checks | Add S1–S9 and the similarity gate. |
| 17.1 Risks | Risk 9 ("the release is short") is gone. Add the risks of 7.1 here. |
| 17.2, 17.3, 17.4 | Question 4 is now urgent. Add section 9 of this document. "Memory glass" and "a case with a false client" leave the Later list. (Our client is *wrong*, not lying.) |
| 18.3, 18.4 | New numbers. "Tutorial + 5 cases for 1.0" is out of date. |

### 8.2 Economy (`07_ECONOMY.md`)

1. **Points per minute must be about equal in all layers.** If parcels pay best, players will grind parcels.
2. About 930 paying items come in. Hints, 12 objects and 60 decorations go out. Plan the full six months, not only the first week.
3. The rule "one case pays for 3 answers" is for story cases. A house file should pay for about 1.
4. **Forced ad.** Fixed rule: at most one between cases. With short files this would still be too many. My proposal: only after story, cold, odd or house files, never after parcels, cabinet puzzles or letters, and at least 20 active minutes after the last full-screen ad (SV). At 1 hour a day this is about 2 a day. `08_SERVICES.md` now says 10 minutes. One number must be chosen.
5. No layer is sold. Nothing opens for points except decorations and second-hand objects.

### 8.3 Story (`05_STORY_BIBLE.md`, `06_CASES.md`)

1. A linking mystery with 12 steps in three parts. Each part must have a real answer.
2. A town with 8 streets and 48 addresses, over about 100 years.
3. 48 house histories **before** any seeds.
4. A name list: about 1,000 invented names, no doubles in one chapter, no real or famous people.
5. A mood plan, so that at least one third of the files are light or funny.
6. Every date must fit: age of the house, clothes, telephones, electricity. (No house hum before electricity!)
7. 13+: death is quiet and in the past. No crime against children, no self-harm, no gore.
8. `06_CASES.md` should hold 12 story cases in full, and the 20 house files of chapter 1.

### 8.4 Architecture (`03_ARCHITECTURE.md`, `04_PHASE_PLAN.md`)

1. **The generator, solver, similarity gate and lazy robots are a separate studio tool.** They should run without Unity, because this PC can run only one Unity process. They are not in the app.
2. The tool must be repeatable: same seed, same settings, same case.
3. A case that has been released has a fixed id. A later fix must not break saved games.
4. The odd rules are switches in the data. No code for a single case.
5. App size and loading by chapter. Check Google's current size limits before the design is fixed. I did not check them.
6. **"No update needed" and offline play:** all content must be in the first installation, or be fetched once by itself. The player must not meet a missing chapter.
7. The save holds 900+ finished items, several open files, and opened hints. `08_SERVICES.md` expects under 50 KB for 6 cases. This must be calculated again. Finished files should be stored in a very small form.
8. Text: about 282,000 words. The language decision must come before the text system. Each further language multiplies the work and the checking.
9. The room picture system: base picture, swap patches, light layers, places for objects. Test it with one kit room before 24 are built.

### 8.5 Services and UI

- `08_SERVICES.md`: achievement list for 12 chapters (now about 15, made for 6 cases), points per achievement, ad spacing, save size, cover text of the save.
- `09_UI_STYLE.md`: the desk with 6 files, town map with 48 houses that are large enough to tap (one street at a time), and a case shelf for 300 files.

---

## 9. Originality check

**All statements about other games in this table come from my general knowledge. They are UNCHECKED.** A researcher must look at them before we build. The Ghost Case line uses our research files.

| Our idea | Similar to | How ours is different |
|---|---|---|
| Many small logic cases, one after another | Daily murder-logic puzzles in books and on websites (unchecked) | No grid of suspect, weapon and room. The player makes the evidence with tools and proves an answer with two sources. |
| Built detective cases | Detective games with generated cities (unchecked) | Ours are built in the studio, written by a writer, and fixed. The player gets no random case. |
| Identify the ghost with tools | Ghost-hunting games with ghost types (unchecked) | No ghost types. Each ghost is one person with one life. |
| Many single puzzles beside a story | Puzzle adventure series with a gentleman or a professor (unchecked) | Our puzzles are locks and things left by the dead. Four types come from our own tools. No strangers who ask riddles. |
| Reading a frozen scene and filling in the truth | Deduction games with word gaps (unchecked) | No word gaps. Cards, two stamps, three lantern panes. |
| Town that becomes bright | Many restoration and decoration games (unchecked) | No building with stars or money. A window becomes warm because a person was helped. |
| A house through 100 years | Several story games about one house (unchecked) | Many houses, and each life is a case to solve. |
| Memory glass | Several "see the past" games (unchecked) | Must be compared before we draw it: name, frame, and how it moves. |
| Objects sent in a parcel | Mail-order mystery boxes and repair games (unchecked) | Tool readings and one proof. No repairing. |
| Detective, ghosts, map | Ghost Case (our research) | See 02, section 17.3. A town of 48 houses and hundreds of files makes the distance larger. |

**Rules for the writer:** no names, sentences, puzzle texts or codes from other games or puzzle books. Well-known logic puzzles must not be used with new names. The chapter names, layer names and tool names need a search before they are final.

---

## 10. Questions

### 10.1 For the owner

1. **Time or date?** The full amount needs a long time before release. Our first estimate for art alone is about 1,230 hours. Is "large, but later" right for you? My advice: yes, but only after chapter 1 has been tested by real people.
2. **5½ months, not 6.** Is about 164 hours for an average player enough? My advice: yes. More files would make the game longer, not better.
3. **You will see the same houses again**, about 7–8 times each, always with another person, another light and other objects. Is this OK?
4. **Memory glass** as a fourth tool in chapter 4: yes or no? My advice: yes. Without it, the middle months are weaker.
5. **Languages:** English only for the first release, or also Hindi or others? My advice: English first.
6. Can you find **5 real people (13+)** for a paper test of about 3 hours each? This is the cheapest way to learn if the idea works.
7. **Forced ads:** at most one after a house file or a longer case, and never within 20 minutes of the last one. OK?

### 10.2 For the director

1. Can paper tests P1–P6 be done before the generator is built? P4 and P5 decide the whole plan.
2. May I plan a gate after chapter 1 is complete, before chapters 2–12?
3. After R6: what is the real time for one room? If a kit room takes more than about 20 hours, the plan must be cut or changed.
4. Who reads 300 seeds with fresh eyes? The writer must not check their own work.
5. Should the loop's Player agent "Riya, 10" be changed? Our audience is 13+.
6. `02_GAME_DESIGN.md` needs the changes in 8.1. Should they be made before or after the owner reads this document?
7. Who checks the "unchecked" games in section 9, and Google's limits for app size and achievements?
