# Content scale: how the game reaches six months of play

Version 1.3, 2026-12-27. Written by the Game Designer. Version 1 was 2026-12-26.

**New in version 1.1:** section 11, "Batches". It says what is built first and what 200, 300 and 500 hours would need. Nothing else has changed.

**New in version 1.2:** sections 1–10 now say that art is drawn by code, not built in Blender. Old art hours are marked. The room picture size and the download sum follow `03_ARCHITECTURE.md`, section 8.3. Section 11 has not changed.

**New in version 1.3:** old notes in 7.4, 8, 10.2, 11.2 and 11.6 now agree with 02, 03, 07 and 08. No amount of content has changed.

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
8. **We build it in batches** (section 11). Batch 1 is chapters 1–4, about 53 hours. It is finished and tested before batch 2 starts.

---

## 1. The honest arithmetic

### 1.1 Why story cases are not enough

- 180 hours is 10,800 minutes. A story case is about 37 minutes (02, section 3.2). 10,800 ÷ 37 = **about 290 cases**.
- One case needs 5–7 rooms. If every room was new, this would be about 1,750 rooms. At 10–25 hours for each room, that is 17,500–43,750 hours of art (old guess, made for Blender; to be measured in task F-36). It is impossible.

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
- **Art** is drawn by code: Python scripts write SVG, which is baked to WebP. It is counted in hours. **All art hours in sections 1–10 are old guesses, made for Blender; to be measured in task F-36.** They came from `R4_art_options.md` and the director, on a human scale.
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
| **Total** | | **about 282,000 words** | about 1,230 hours of art (section 4.6; old guess, made for Blender; to be measured in task F-36) | |

282,000 words is about the length of three novels. The real bottlenecks are therefore:
1. **Art time on one shared PC.** At 25 hours a week, 1,230 hours is about 49 weeks (old guess, made for Blender; to be measured in task F-36).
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
| **Base rooms drawn by code** | **45** |
| – Office rooms | 3 |
| – Special rooms, one for each story case | 12 |
| – Kit rooms (parlour, kitchen, bedroom, attic, cellar, shop, workshop, stairs...) | 24 |
| – Shared town places (station, churchyard, market, records room, post office, landing) | 6 |
| **Dressed rooms made from the kit rooms** | 120 (24 × 5 dressings) |
| **Different full room pictures** | **141** (120 + 3 + 12 + 6) |
| Light moods for each | 3 (evening, night with lamps, early morning), made in the app from one picture (03, section 3.3) |
| Large furniture and props | 120, all drawn by our scripts in one line and colour style |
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

Two rooms with the same shell must differ in at least 4 of these 5 points. A Python script draws the whole scene as SVG, with its lines and shadows. The art bake turns it into one complete WebP picture. Claude 3D Builds may be used only as a shape reference. No AI image generators.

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

**Every hour number in this section is an old guess, made for Blender; to be measured in task F-36.** The counts are still right.

| Work | Count × hours (old guess, Blender) | Hours (old guess, Blender) |
|---|---|---|
| Office rooms (the first are slow) | 3 × 20 | 60 |
| Special rooms | 12 × 15 | 180 |
| Kit rooms with places for things | 24 × 12 | 288 |
| Shared places | 6 × 12 | 72 |
| Dressings: choose, bake, check | 120 × 1 | 120 |
| Furniture and props | 120 × 0.75 | 90 |
| Evidence objects | 240 × 0.5 | 120 |
| Close-ups | 60 × 2.5 | 150 |
| Ghost kit | | 100 |
| Story pictures | | 48 |
| **Total** | | **1,228** |

141 rooms made one by one would cost 1,410–3,525 hours. With the kit, the same rooms cost about 720 hours (the first five lines). All these numbers are an old guess, made for Blender; to be measured in task F-36. UI, icon and store pictures are not included.

**Phone storage:** one room picture is planned at about **0.4 MB** (03, section 8.3; the test picture had 0.22–0.43 MB). 141 pictures are **about 56 MB**, before patches, close-ups and sprites.

| Download part (03, section 8.3; start values) | MB |
|---|---|
| Flutter engine, code, plugins | 30 |
| Room pictures: 141 × 0.4 MB | 56 |
| Swap and state patches: 141 × 6 × 25 KB | 21 |
| Close-ups: 60 × 0.25 MB | 15 |
| Evidence objects: 240 × 3 states × 20 KB | 14 |
| UV traces, ghosts, story pictures, office, UI | 24 |
| Sound | 15 |
| Data and text | 5 |
| Fonts | 2 |
| **Total: 30 + 56 + 21 + 15 + 14 + 24 + 15 + 5 + 2** | **about 182** |

The aim is under 200 MB, and the build stops at 250 MB. So the total is close to the limit. All content goes into the first install. Light moods are colour and light layers in the game, not 3 full pictures. If we pass 200 MB, 03 gives the order of cuts. Task K-56 measures the real size of chapter 1.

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
| 6 | Too much art for one weak PC | High | Measure in task F-36 and on the first 3 rooms. Then calculate again. |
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
4. **My recommendation:** accept the numbers in the first column as the goal. Build **one complete chapter first** (tutorial, story case 1, 20 house files, 2 odd files, 25 parcels, about 27 cabinet puzzles). Test it with real people. Build the other eleven only after that. This does not change the size of the release. It only protects it.

---

## 8. Effect on the other documents

### 8.1 `02_GAME_DESIGN.md`: every section that had to change

**All done** in 02, versions 2 to 2.3. The table stays as a record. Where a number here is different, 02 and 07 are right.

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
3. The rule "one case pays for 3 answers" is for story cases. A house file pays for about 1.5 (07, section 3.1).
4. **Forced ad.** Fixed rule: at most one between cases. With short files this would still be too many. So it comes only after story, cold, odd or house files, never after parcels, cabinet puzzles or letters, and at least **20 active minutes** after the last full-screen ad (SV). At 1 hour a day this is about 1.6 a day. **Done:** 02, 07 and 08 all use 20 minutes. 07, section 5 is the only list.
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

1. **The generator, solver, similarity gate and lazy robots are a separate studio tool.** They are plain Dart and run without Flutter (03, section 1), so they do not need a Flutter build. They are not in the app.
2. The tool must be repeatable: same seed, same settings, same case.
3. A case that has been released has a fixed id. A later fix must not break saved games.
4. The odd rules are switches in the data. No code for a single case.
5. App size and loading by chapter. Check Google's current size limits before the design is fixed. I did not check them.
6. **"No update needed" and offline play:** all content must be in the first installation, or be fetched once by itself. The player must not meet a missing chapter.
7. The save holds 900+ finished items, several open files, and opened hints. **Done:** 03, section 9.2 calculates about 91 KB normally and 370 KB at worst. Finished files are stored in a very small form.
8. Text: about 282,000 words. The language decision must come before the text system. Each further language multiplies the work and the checking.
9. The room picture system: base picture, swap patches, light layers, places for objects. Test it with one kit room before 24 are built.

### 8.5 Services and UI

- `08_SERVICES.md`: **done** in version 2 and 2.1. It has the 30 achievements of 02 with their points, the ad gap of 20 minutes, the save size and the cover text of the save.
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

1. **Time or date?** The full amount needs a long time before release. Our first estimate for art alone is about 1,230 hours (old guess, made for Blender; to be measured in task F-36). Is "large, but later" right for you? My advice: yes, but only after chapter 1 has been tested by real people.
2. **5½ months, not 6.** Is about 164 hours for an average player enough? My advice: yes. More files would make the game longer, not better.
3. **You will see the same houses again**, about 7–8 times each, always with another person, another light and other objects. Is this OK?
4. **Memory glass** as a fourth tool in chapter 4: yes or no? My advice: yes. Without it, the middle months are weaker.
5. **Languages:** English only for the first release, or also Hindi or others? My advice: English first.
6. Can you find **5 real people (13+)** for a paper test of about 3 hours each? This is the cheapest way to learn if the idea works.
7. **Forced ads:** at most one after a house file or a longer case, and never within 20 minutes of the last one. OK?

### 10.2 For the director

1. Can paper tests P1–P6 be done before the generator is built? P4 and P5 decide the whole plan.
2. May I plan a gate after chapter 1 is complete, before chapters 2–12?
3. After task F-36: what is the real time for one room? If a kit room takes more than about 20 hours (old guess, made for Blender; to be measured in task F-36), the plan must be cut or changed.
4. Who reads 300 seeds with fresh eyes? The writer must not check their own work.
5. **Done:** the loop's Player agent is now "Riya, 13". All playtest personas are 13 or older.
6. **Done:** `02_GAME_DESIGN.md` has the changes in 8.1.
7. Who checks the "unchecked" games in section 9, and Google's limits for app size and achievements?

---

## 11. Batches: what we build first, and what comes later

Added 2026-12-27. The owner's rule (`STUDIO_LOOP.md`, section 2): **systems first, then content batch by batch.** Batch 1 is about 50 hours. Later batches bring the total to about 100, 200, 300 and 500 hours. A new batch starts only when the one before is finished and tested.

**In short**
1. **Batch 1 is chapters 1 to 4: about 53 hours.** It ends with a real answer in the big mystery.
2. **Batch 2 is chapters 5 to 8.** The total is then about 108 hours.
3. **Today's plan stops at about 164 hours**, in the middle of batch 3. Everything after chapter 12 is not designed yet.
4. **500 hours needs about 36 chapters.** That is three times today's plan. It also needs new kinds of thinking, not only more files.
5. All hours are guesses from section 1.2. Batch 1 gives us the first real numbers.

### 11.1 The five batches

Each batch holds whole parts of 4 chapters, because each part of the big mystery ends with a real answer. So the totals are near the owner's numbers, but not exactly on them.

| | **Batch 1** | **Batch 2** | **Batch 3** | **Batch 4** | **Batch 5** |
|---|---|---|---|---|---|
| Owner's total | about 50 h | about 100 h | about 200 h | about 300 h | about 500 h |
| Chapters | **1–4** | 5–8 | 9–12, then 13–16 (new) | 17–24 (new) | 25–36 (new) |
| Story cases | Tutorial, 1–4 | 5–8 | 9–12, and 4 new | 8 new | 12 new |
| House files | 80 | 80 | 160 | 160 | 240 |
| Cold files | 8 | 14 | 26 | 24 | 36 |
| Odd files | 8 | 8 | 16 | 16 | 24 |
| Parcels | 100 | 100 | 200 | 200 | 300 |
| Cabinet puzzles | 108 | 108 | 212 | 216 | 324 |
| Second-hand objects | 4 | 4 | 8 | 8 | 12 |
| Board steps | 4 | 4 | 8 | 8 | 12 |
| Letters, one for each day of play | 52 | 56 | 112 | 112 | 168 |
| New addresses | 30: Kettle Lane, Saltmarket, Ferry Steps, Station Road | 18: Weavers' Rise, Orchard Bank, Playhouse Yard, Bell Hill | 12 old ones in another age, 16 new | 32 new | 48 new |
| New equipment | Memory glass | Light filters, second wand | Long aerial, and see 11.6 | See 11.6 | See 11.6 |
| **Hours in this batch** | **52.8** | **55.6** | **109.9** | **109.2** | **163.8** |
| **Total hours** | **52.8** | **108.4** | **218.4** | **327.6** | **491.4** |
| Is it designed? | Yes | Yes | Chapters 9–12 yes, 13–16 no | No | No |
| Where the big mystery stands | "What is it?" is answered | "Who is it?" is answered | The seven-beat story ends in chapter 12. A second mystery gets its first real answer. | The second mystery ends | A third mystery begins and ends |

**The sum, in minutes**

| Layer | Minutes each | Batch 1 | Batch 2 | Batch 3 | Batch 4 | Batch 5 |
|---|---|---|---|---|---|---|
| Tutorial | 18 | 18 | - | - | - | - |
| Story cases | 37 | 148 | 148 | 296 | 296 | 444 |
| House files | 18 | 1,440 | 1,440 | 2,880 | 2,880 | 4,320 |
| Cold files | 30 | 240 | 420 | 780 | 720 | 1,080 |
| Odd files | 25 | 200 | 200 | 400 | 400 | 600 |
| Parcels | 6 | 600 | 600 | 1,200 | 1,200 | 1,800 |
| Cabinet | 4 | 432 | 432 | 848 | 864 | 1,296 |
| Second-hand objects | 4 | 16 | 16 | 32 | 32 | 48 |
| Board steps | 6 | 24 | 24 | 48 | 48 | 72 |
| Letters | 1 | 52 | 56 | 112 | 112 | 168 |
| **Together** | | **3,170** | **3,336** | **6,596** | **6,552** | **9,828** |

- Chapters 1–12 together are 163.8 hours. Section 1.2 says 164.4, because it counts all 200 letters and not only one for each day.
- A new chapter (13 and later) is counted like an average chapter of today: 1 story case, 20 house files, 3 cold files, 2 odd files, 25 parcels, 27 cabinet puzzles, 1 object, 1 board step, 14 letters. That is 819 minutes, or 13.65 hours.
- Fast and slow players (section 1.3): batch 1 is about 34 hours for a fast player and about 71 hours for a slow one.

**A middle stop in batch 3.** Batch 3 is large, so it has two halves. **3a** is chapters 9–12 (total 163.8 hours). **3b** is chapters 13–16 (total 218.4 hours). 3a must be finished and tested before 3b starts. We can stop after 3a, and the game is still whole.

**The owner's six months.** 1 hour a day for 6 months is about 180 hours. Today's plan ends at 164. The total passes 180 in chapter 14, which is in batch 3b.

**Building is not publishing.** This section plans the order of building. It does not say when the game goes to Google Play. The fixed decision is still: the full release has about 6 months of play and needs no update. A release after batch 1 or 2 would change that decision. Only the owner can do this.

### 11.2 Batch 1 in detail

| Ch. | Story case | New skill | House files | Cold | Odd | Parcels | Cabinet | Hours | Total |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Tutorial, The Soup Prize | Counting beats, zero as proof | 20 | 0 | 2 | 25 | 27 | 12.4 | 12.4 |
| 2 | The Umbrella Shop | Guilt, rings on the plan | 20 | 0 | 2 | 25 | 27 | 12.1 | 24.5 |
| 3 | The Last Ferry | Mixed strips, paths | 20 | 4 | 2 | 25 | 27 | 14.2 | 38.7 |
| 4 | Room Nine | Memory glass | 20 | 4 | 2 | 25 | 27 | 14.2 | 52.8 |

(The chapter hours are rounded. 12.42 + 12.12 + 14.15 + 14.15 = 52.83.)

**Which houses get the 80 house files?** This is a proposal for the writer.

| Street | Ch. 1 | Ch. 2 | Ch. 3 | Ch. 4 | Together |
|---|---|---|---|---|---|
| Kettle Lane (8 houses) | 20 | 8 | 6 | 6 | **40: all 8 houses complete** |
| Saltmarket (8) | - | 12 | 2 | 1 | 15 |
| Ferry Steps (8) | - | - | 12 | 3 | 15 |
| Station Road (6) | - | - | - | 10 | 10 |
| **Together** | **20** | **20** | **20** | **20** | **80** |

- **Kettle Lane is finished in batch 1:** 8 houses × 5 files, and the 8 cold files. The story bible already has all 8 histories and all 8 cold-file ideas (05, section 8). So one whole street is bright at the end.
- The other 22 houses have 40 files: one or two each. Their other files come in later batches.
- **Two things to check.** First, 05 says that some file ideas need a skill from a later chapter. The writer must check all 40 Kettle Lane ideas against chapters 1–4. Second, this brings the player back to Kettle Lane more often than in the old plan: 6 visits for each house in 53 hours, and one or two more for story case 1. The rule "5 other house files in between" still holds.

**Work for batch 1** (guesses, on the same base as sections 1.4 and 4.6)

| What | Amount |
|---|---|
| Room pictures | about 73: 60 dressed rooms, 3 office rooms, 4 special rooms, up to 6 shared places |
| Kit rooms | about 12 |
| Art | about 600 hours. This is half of all art in today's plan, because the first batch pays for the office, the ghost kit and the shared places. |
| Words | about 97,000 |
| House histories still to write | 22 of 30 |
| Letters to make | 72. A normal player needs 52, one for each day. A slow player needs about 71 days, so we make 20 more. K-29 makes the first 14. The other 58 need a task (04, section 13). |
| Puzzle types | 9 of 16 |

The art hours were estimated for a human who works in Blender. We now draw by code. So the real number can be very different, in both directions.

### 11.3 Why batch 1 is a satisfying game alone

**Where the story stops.** After case 4, the player proves the first real answer of the big mystery (05, section 5.2): *Why is it in every house? It sits beside the one who waits, so that this ghost is not alone.* Nora writes on the board: "Not a danger. A visitor. A kind one."

**Why the player does not feel cut off**
1. The question of part one was "What is it?" It is asked in case 1 and answered in case 4. The proof uses the newest tool.
2. All 5 ghosts of the story cases have found peace. No case ends in the middle.
3. The first street is complete. All 8 houses are bright, and all 8 cold files are closed.
4. The answer is comforting, not frightening. It is a place to rest.
5. The player has learned all 3 main tools and one new one. The last file uses them together.

**What stays open, honestly.** The player does not know *who* the visitor is. A curious player will want to know. This is a wish for more, not a missing ending. We must say it openly and not pretend that the whole story is over.

**Rules for batch 1, so that nothing looks torn off**

| # | Rule |
|---|---|
| BR1 | **No hook after case 4** while case 5 is not built. No phone rings. The hook (02, section 9.6) is added with batch 2. |
| BR2 | **Never show a number that counts things that do not exist yet.** Not "4 of 12 cases", not "2 of 5 files in this house", not "30 of 48 houses". Show only what is there. |
| BR3 | Streets that are not built are quiet scenery on the town map. No lock, no "coming soon" sign on each one. |
| BR4 | A house with one or two files shows its pages, without empty places. It never says "complete" until all 5 files are done. |
| BR5 | Only achievements that can be earned are published. In batch 1 these are 24 of the 30 (02, section 11.7): numbers 1–19 and 21–25. |
| BR6 | The handbook shows only skills that exist. |
| BR7 | Nora's tapping, the red mitten and "I know this stove" stay. They are quiet. A player who does not notice them misses nothing. |

### 11.4 What the game shows at the end of the built content

There are two moments. They work the same after every batch.

**Moment 1: the last built story case is finished.** Files may still be open.
- The goodbye, the results, the thank-you letter and the board step play as always.
- Then a short evening scene in the office, without a hook. Nora pushes her chair in. The board shows one closed page: "Part one: What is it? Answered."
- On the case shelf, the next place holds a plain paper card: **"The next story is still being made."** No lock, no price, no date, no button.

**Moment 2: every built file is finished.**
- The town map opens once. The windows of all finished houses are warm.
- One page, in Nora's writing (a first text; the writer may change it):

> "You have helped everyone we have found so far. Thank you.
> More stories are being made. We do not know the day yet.
> When they are ready, your story goes on from this evening."

- One button: **Back to the office.**
- After this, the desk shows a small card instead of files: "No open files today."

**What the player can still do:** the letter of the day, decorations and new colours, the register, the house histories, replays, the other choice in a Farewell, missing seals, and practice at the workbench. We do not count these as hours, and we do not call them new.

| Never | |
|---|---|
| An ad wall | No ad button on these two screens. No forced ad after the last built file (the same idea as rule 3 for I1 in 07, section 5). |
| A timer | No countdown, no "come back tomorrow", no date that we may break |
| A price | Nothing here can be bought or opened with points |
| Pressure | No question for a rating on this screen, no notification request |
| A false promise | If we decide that no more content comes, the text must be changed before that version goes out |

**When the next batch is installed:** the save stays. The player has finished case 4, so **case 5 is open at once**. It opened by play, never by an ad. The hook plays at the next visit to the office.

After chapter 12, the real ending plays (05, section 5.3). Then section 6 is right: a last scene, a bright town and thanks.

### 11.5 When is a batch finished and tested?

All points must be true, with evidence in `docs/evidence/`. "Nearly" is not finished.

| # | What must be true | Evidence |
|---|---|---|
| BT1 | **Everything is there.** The counts of 11.1 are met. No placeholder picture, text or sound. | Count report of the studio tool |
| BT2 | **Fair.** Every file passes S1–S10. The similarity gate passes over all built files, old and new together. No lazy robot is right more than about 40% of the time. | Studio report |
| BT3 | **Read.** A second reader has read every story, cold and odd file. The AI reader has solved every file. | Reader lists |
| BT4 | **Played by people.** A person has played every story, cold and odd file, and at least 10% of the house files and parcels. For batch 1 this is about 13½ hours of play. If more than 1 of 10 is bad, the whole group goes back. | Play notes |
| BT5 | **Real hours are measured.** We know the real minutes for each layer. If batch 1 gives less than about 45 hours, we tell the owner. We do not make cases slower. | Time table |
| BT6 | **Not boring.** New players, who did not see earlier versions, still say "one more" near the end of the batch. Nobody, or almost nobody, names two files that were "the same case". | Tests P4 and P5 of section 7.2, on the real game |
| BT7 | **The economy holds** with only the built content (11.7). | Checks T1–T14 of 07, set to the last built chapter |
| BT8 | **The end screens of 11.4 work.** A save from this batch opens correctly in the next one. | Test with stored saves |
| BT9 | **The phone is happy.** Size, speed and memory are inside the budgets of 03. | Measured on a cheap phone |
| BT10 | **No serious bug is open.** Four Players and a UI reviewer have finished. | QA report |
| BT11 | **Documents are current.** The numbers of this section are replaced by measured ones. | Director's check |
| BT12 | **The owner has played it and says yes** to the next batch. | Owner inbox |

BT4, BT6 and BT12 need real people. AI players do not get bored, so they cannot answer BT6.

**Extra points for each batch**

| Batch | Also true |
|---|---|
| 1 | Gate 2 (chapter 1 alone) was passed first. The owner has said yes to the Memory glass, or chapter 4 uses the plan without it. |
| 2 | "Who is it?" has a full answer after case 8. The filters and the second wand feel new to players of batch 1. |
| 3a | The whole ending works. Nothing in the seven-beat mystery stays open (05, section 5.4). |
| 3b, 4, 5 | The design of the new chapters was written and approved **before** the building started. The new case shapes and tricks passed a paper test. |

### 11.6 The honest size of 200, 300 and 500 hours

**What today's plan gives: about 164 hours.** Not 200. Everything below is a first calculation. It multiplies the numbers of today's plan. **It is a guess, not a design.**

| Total amounts | Today's plan | Batch 3 (about 200 h) | Batch 4 (about 300 h) | Batch 5 (about 500 h) |
|---|---|---|---|---|
| Chapters | 12 | 16 | 24 | **36** |
| Hours | 163.8 | 218.4 | 327.6 | **491.4** |
| Story cases | 12 | 16 | 24 | **36** |
| House files | 240 | 320 | 480 | **720** |
| Cold files | 36 | 48 | 72 | **108** |
| Odd files | 24 | 32 | 48 | **72** |
| Parcels | 300 | 400 | 600 | **900** |
| Cabinet puzzles | 320 | 428 | 644 | **968** |
| Separate things to solve | 933 | 1,245 | 1,869 | **2,805** |
| Addresses (5 house files each) | 48 | 64 | 96 | **144** |
| Streets (about 6 houses each) | 8 | about 11 | about 16 | **about 24** |
| Kit rooms | 24 | 32 | 48 | **72** |
| Special and shared rooms | 18 | 24 | 36 | **54** |
| Different room pictures | 141 | about 187 | about 279 | **about 417** |
| Words | 282,000 | about 375,000 | about 561,000 | **about 840,000** |
| Art hours, human scale (**old guess, made for Blender; to be measured in task F-36**) | 1,230 | about 1,600 | about 2,400 | **about 3,600** |
| Hours to play everything once | 164 | 218 | 328 | **491** |
| Download, by the table in 03, section 8.3 | 182 MB | about 227 MB | about 317 MB | **about 452 MB** |

All art hours in this section are an old guess, made for Blender; to be measured in task F-36.

**What 500 hours means, compared with today's plan**
- **24 more** story cases, 480 more house files, 72 more cold files, 48 more odd files, 600 more parcels and 648 more cabinet puzzles.
- **96 more addresses**, about 16 more streets, and 96 more house histories.
- **About 276 more room pictures**: 240 dressed rooms from 48 new kit rooms, 24 special rooms and 12 shared places.
- **About 2,300 more hours of art** and about 560,000 more words. All words together are about as long as nine novels.
- At 25 hours a week, 3,600 hours of art are about 140 weeks, so **more than 2½ years** for one person. The AI team may be much faster. We have not measured it.
- **720 to 840 more tasks** for content and art, if a chapter needs 30–35 tasks (04, section 9). New tools and repairs come on top.
- A second and a third big mystery. The seven beats end in chapter 12, and nothing of them stays open. The new mysteries must be new ideas. The story bible has nothing for them yet.
- The download is too large for today's rule. 03 aims for less than 200 MB and stops the build at 250 MB. Batch 3b already passes the aim. From batch 4 on, the architect needs another way of packing, and offline play must still work.

**Repetition is the real limit, not the amount of work**

A player feels the *case shape together with the key trick* (section 3.8). Today we have 12 shapes × 33 tricks. If about 40% work, this is about 160 ideas.

| Total | Case files (house, cold, odd) | Each idea appears, with today's 160 ideas | Does the gate allow it? (at most 3 times) |
|---|---|---|---|
| Today, 12 chapters | 300 | about 2 times | Yes |
| Batch 3, 16 chapters | 400 | 2.5 times | Yes, but it is tighter |
| Batch 4, 24 chapters | 600 | 3.8 times | **No** |
| Batch 5, 36 chapters | 900 | 5.6 times | **No** |

**So today's kinds of thinking are enough for about 480 files.** That is about 19 chapters, or about 260 hours. After this, the gate stops us. This is good. It is the reason why we have it.

To keep each idea at about 2 times, we would need (guess):

| Total | Ideas needed | For example | New shapes / new tricks |
|---|---|---|---|
| Batch 3 | about 200 | 14 shapes × 36 tricks | 2 / 3 |
| Batch 4 | about 300 | 18 × 42 | 6 / 9 |
| Batch 5 | about 450 | 22 × 51 | **10 / 18** |

(New shapes and tricks are counted from today's plan, not from the batch before.) A new part for a tool gives about 3 tricks. So 500 hours needs about 6 new tool parts. **I do not know if 10 more really different case shapes exist.** This is the largest open question for 500 hours. More houses and more names do not solve it.

**The cabinet has the same limit.** Today 16 puzzle types have 20 boards each. With the same rule, 968 puzzles need about 48 types. I do not believe that we find 48 good ones. In later batches the cabinet should probably grow more slowly, and the total hours would then be a little lower.

**How the rules protect the player**

| Rule | What it stops |
|---|---|
| Similarity gate (3.8): a shape and trick pair at most 3 times and far apart, never the same shape + trick + gap | The same case with new wallpaper |
| Gate over **all** batches together | A new batch that repeats an old one |
| Lazy robots (S9) | One easy trick that solves everything |
| Case rules CR1–CR5 (02, section 7.8) | Cases that one paper or one tool can solve |
| CR13–CR15 | Double meanings, empty cards and refusals without a reason |
| One human detail in every seed (3.3) | Files that feel like forms |
| Tests P4 and P5, and point BT6 in 11.5 | Our own wrong belief that it is still fun |

**The gate cannot feel boredom.** It counts. A player can be tired of ghosts after 150 hours, even if every case is different. Only people can tell us.

**A tight place in batch 1.** The gate wants 60 house files between two uses of the same pair. So the first 60 house files (chapters 1–3) need 60 different pairs. But chapters 1–3 have only 4 shapes and about 19 tricks. If 40% work, this gives only about 30 pairs. Chapter 1 alone needs 20 pairs from 2 shapes and about 15 tricks, and 40% of those is only 12. So one of the two guesses must change. **My proposal:** before K-01, the designer writes a list of all pairs that really work in chapters 1–4. This costs only paper. If there are enough, the rule stays. If not, the distance in batch 1 becomes about 25 house files, and test P4 must show that players do not notice. If P4 fails, batch 1 gets fewer house files.

**My advice:** plan batches 1, 2 and 3a in full. Decide about 3b after the players of batch 2. Treat batches 4 and 5 as a direction, not as a promise. If players still want more at 160 hours, that is the best reason to build more.

### 11.7 Does the economy work with batch 1 alone?

**Yes.** I used the numbers of 07, sections 2 to 7. The player is the normal player of 07, section 6.4.

| Chapters 1–4 | Points |
|---|---|
| Income: 7,450 + 7,270 + 8,490 + 8,490 | 31,700 |
| Hints: 4 × 500 | −2,000 |
| All goods: 6,050 + 3 × 6,300 | −24,950 |
| **Left on day 52** | **4,750** |

- **Does the player run out of things to buy?** Only near the end. The last goods of batch 1 appear on day 39. The player owns everything on about **day 44 of 52**.
- Then "new colours" opens (07, section 7). Batch 1 has 20 decorations × 2 colour sets × 100 = **4,000 points**. The player can pay for all of them and has about **750** left. So the points have a use until the end.
- **Does the player drown in points?** The normal player does not. A player who watches every optional ad, or who bought "Remove ads", has at most about 9,990 points left before the new colours. That is too many. It is the same weak point as in 07, section 6.4. It starts on about day 39 here. The rule that hides A2 and A3 when everything is bought makes it smaller.
- **A player who never opens the cabinet** gets 4,320 points less. They can still buy everything, with about 430 left.
- **A struggling player who never pays for hints** can also buy everything.
- **When batch 2 arrives,** the normal player starts chapter 5 with up to 4,750 points. This is exactly the number in 07. So batch 1 does not break the later plan.
- After the end of the built content, only the letter pays: 10 points a day, and 20 more with its optional ad. This is no problem.

**What in 07 must scale with each batch**

| 07, section | What changes |
|---|---|
| 2.3 | The cabinet split 80 / 160 / 80. Batch 1: 27 / 54 / 27. |
| 2.5 | The table "everything in the game": one table for each batch total |
| 3.2 | The three price steps fit chapters 1–4, 5–8 and 9–12, so they already fit batches 1, 2 and 3a. **From chapter 13 on, prices must stop rising.** A new chapter pays about 8,190 points, and hints take about 1,000. So the goods of one new chapter may cost about 7,200, not more. |
| 3.2 | 5 decorations for each chapter give 80, 120 and 180 pieces in batches 3b, 4 and 5. **The office has 3 rooms. 180 pieces do not fit.** Later batches need new places, or fewer and different goods. |
| 5, rule 7 | "Owns everything" means everything that is **built**. When a new batch brings new goods, A2 and A3 come back. |
| 5, I1 rule 3 | "The end of the game" also means the end of the built content |
| 6.4 | The table goes to the last built chapter. Calculate it again with measured minutes after each batch. |
| 7 | New colours: 4,000 points in batch 1, 8,000 after batch 2, 12,000 after 3a. The text "You own everything here" must stay true: "everything that exists today". |
| 9, "After letter 200" | After the last **built** letter: number 72 in batch 1 |
| 11, T4 and T8 | "Chapter 12" becomes "the last built chapter". T8 for batch 1: the normal player owns all goods before the end of chapter 4 and has 0–10,000 points left. |

**What does not change:** 10 points for one minute, the total of each file, the hint prices, patience, the ad places and their limits.
