# Game design

Version 1, 2026-12-26. Written by the Game Designer for Gate 1.

**How to read this document**
- The fixed decisions are in `STUDIO_LOOP.md` section 2. This document does not change them.
- Nothing here has been played. Numbers marked **(start value)** are guesses to test. Point amounts are set later in `07_ECONOMY.md`.
- Names of people, tools and objects are **working names**. No name has been checked for trademarks yet.
- Where I am not sure that something is fun, I say so. The tests are listed in section 12.4.

**The design in one minute**

Three tools answer three different questions:

| Tool | It answers | It never tells you |
|---|---|---|
| EMF meter | What is the ghost **tied to**, and with which feeling? | Who the ghost is |
| UV light | What did **hands** do here, and in which order? | Why they did it |
| Spirit radio | What does the ghost **remember**? | Whether the memory is true |

A ghost never lies, but it can be wrong. When the ghost's memory and the physical traces do not fit, the player has found the reason why the ghost stays. The player proves the truth, then gives that truth to the ghost. This is how the case ends.

So the tools make the deduction, and the deduction makes the ending.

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
| P7 | **A few deep systems, many cases** | Can a new case use this with new data and art only? |

---

## 2. The first 5 minutes, tap by tap

Assumption: the tutorial case happens in **the detective's own new office**. The detective has just rented it, and it is haunted. This saves art, because the office is used in every case. It also gives the office a memory. The writer decides the story details.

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
| 3:20 | The strip becomes a card. The game asks: "What shape is this?" Two pictures: Hum or Longing. | Longing | I interpret the reading, not the game |
| 3:35 | The strip is stamped. A soft mint light appears behind the coat stand, and fades. | - | Good work brings the ghost closer |
| 3:50 | Goal: "What does it want with this lamp?" A door to the back room is now open. The map button appears. | Door | Rooms, map |
| 4:10 | The back room. Eight things to tap. Free play begins. | Anything | I am free now |
| 5:00 | The player has probably found a paper with a wiped line. The next goal points to the box with the UV light. | - | There is a second tool |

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

### 3.2 One case: 30–40 minutes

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

### 3.3 Across cases

1. Return to the office. Put the ghost's keepsake on the shelf.
2. Read the thank-you letter. Look at the strange seven-beat strip on the big board (section 11.4).
3. Use points for a decoration or a second-hand object with its own small mystery.
4. Open the next case file. It is open as soon as the last case is finished.

### 3.4 How the player always knows the goal

- **Goal line:** one short sentence at the top. It shows for 4 seconds when it changes, then becomes a small paper tab. Tap the tab to see it again.
- **Journal, first page:** the main goal and up to 3 open questions, for example "Who used the lamp last?"
- **Open questions are not orders.** The goal says what we need to know. It does not say which object to tap.
- When the player returns after more than 6 hours, a short "Last time" card shows 3 lines and the current goal.

---

## 4. Rooms and exploration

### 4.1 Size of a case

| | Tutorial | Normal case |
|---|---|---|
| Rooms and places | 3 | 5–7 |
| Tappable things in a room | 5–8 | 6–8, never more |
| Close-up views | 4–5 | 8–12 |
| Items that go in the bag | 3–4 | 6–10 |
| Evidence cards (with readings) | 10–12 | 18–24 |
| Puzzles | 2–3 | 5–6 |
| Findings | 3 | 6–8 |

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

### 4.5 The map

The map is a folded paper plan with small house drawings. Each room shows one mark:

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

1. A case opens in steps: 3 rooms, then 2, then 1 or 2. The player never has all rooms open with nothing known.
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

1. Tap a tool on the left side. The room enters **tool view**. Tap the tool again to put it away.
2. The player can switch tools at any time. There is no battery and no limit on use.
3. From Case 2, the player can **hold two tools** at once.
4. Each reading is saved as a **raw card**: a strip, a photo or a radio line. The game never changes it.
5. The player adds the **interpretation** with stamps. Stamps can be changed at any time.
6. The handbook explains what each shape means. The player never has to remember it.
7. A result of **nothing** is also a card, if the object matters. Silence is evidence.
8. Every drag has a tap version. See section 15.

**The cover test (pillar P1).** For every reading in a case, the writer fills in this sentence: "This reading tells us ___. A careless player will think ___. To know the truth, they must compare it with ___." If the second or third part is empty, the reading is a beep. Change it or remove it.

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
| **Shape** | What the ghost feels about this thing | Tutorial: Longing. Case 1: Promise, Fear. Case 2: Guilt. |
| **Beats in one group** (2 to 6) | Which ghost. Each ghost keeps the same number everywhere. | Seen in the tutorial, needed from Case 1 |

| Feeling | Shape in the strip | Easy memory help |
|---|---|---|
| Longing | Slow, round hills | Breathing |
| Promise | Climbs like stairs, then stops at the top | A thing not finished |
| Fear | Thin, sharp needles close together | Shaking |
| Guilt | Starts high, then sinks to nothing | A head going down |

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
| **What happened?** | Case 1 | "...I waited... the door never opened..." |
| **When was it?** | Case 2 | "...the bells... seven..." |

3. A good question gives a radio card. A question about a thing the ghost does not know gives "...I never saw this..." This is also information.
4. The ghost answers **3 questions**, then it gets quiet. It listens again when the player finds a new card **or** walks to another room. There is no clock. This stops the player from asking everything about everything, and it can never block the case.

**The most important rule:** the ghost tells what it **believes**. It never lies on purpose, but it can be wrong. The handbook says this on its first radio page. The tutorial proves it.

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

### 6.5 How the tools work together

**The three kinds of answer:** EMF gives a **bond**, UV gives an **act**, the radio gives a **memory**. One tool alone can never prove an answer in the deduction (section 7.4).

| Combination | Example | What it gives |
|---|---|---|
| Radio + UV | The ghost says "Nobody came." UV shows a hand on the outside of the door. | **Conflict.** Someone came, and the door was stuck. |
| EMF + ordinary clue | The ring belongs to Ada. The ghost's tie to it is Guilt. | The ghost is probably not Ada |
| EMF + radio | Ask about "the key". Of three keys, only one gives a pulse. | Which object the ghost means |
| UV + ordinary clue | A diary says "I burned the letter." UV shows the ink on the blotter below. | The text can be read after all |
| EMF + UV together | The UV lamp makes its own hum in the EMF strip. | A fair trap. Put the lamp away before you measure. |
| All three | Bond: Guilt about the lamp. Memory: "It went out." Act: another hand filled it. | The full worked example is in 7.7 |

### 6.6 How the tools stay fresh across cases

| Case | New in EMF | New in UV | New in radio | Main combination |
|---|---|---|---|---|
| Tutorial | Hum, Longing | Fresh and old, lost writing | One voice, "Whose is this?" | Memory against a trace |
| 1 | Promise, Fear, counting beats | Which hand was last, compare hands | "What happened?", joining pieces | Silence as proof (E3) |
| 2 | Guilt, rings on the plan | The missing object | "When was it?", bells | Two tools at once, ask then measure |
| 3 | Mixed strips you cannot switch off | The path | What the ghost does not know | Optional new tool (6.7) |
| 4 | Two ghosts | The cleaned place | Two voices | Sorting two lives |
| 5 | The seven beats (11.4) | Everything together | The question it avoids | Everything together |

This table is a proposal. The writer may change it. **Rule:** a normal case has at least 2 different uses of each tool, and at least one use that no earlier case had.

### 6.7 More tools later (optional, for the owner to decide)

| Idea | What it does | For | Against | My advice |
|---|---|---|---|---|
| **Memory glass** | A framed glass plate. The player drags it over the room and sees the same place at one past moment. What is different? | A new question: "What was here before?" Uses our picture-patch method (R7, 4.6), so the art cost is small. | "Look at the past" exists in other games in many forms. Our frame and rules must be our own. | **Yes, from Case 3** |
| **Draught candle** | A flame that leans when air moves | Finds hidden doors. Cozy look. | Overlaps with the EMF rings. Little deduction. | Later, maybe |
| Thermometer | Finds cold places | Well known | Only "walk until the number changes". A standard tool in ghost-hunting games. | **No** |

The game is complete without any of them.

---

## 7. Deduction

### 7.1 The evidence journal

An open book on a desk. Five bookmarks:

| Tab | Content |
|---|---|
| **Case** | Goal, open questions, short story so far (3–6 lines, written automatically) |
| **People** | 3–6 people. Photo or silhouette, name, and facts the player has found. The player can cross someone out in pencil, freely. |
| **Evidence** | All cards: objects, papers, strips, UV photos, radio lines. Filter by room or by kind. |
| **Findings** | What the player has concluded |
| **Handbook** | Strip shapes, UV signs, radio waves, and what each tool cannot tell |

- A card shows a large picture, a name, the room, and one or two facts. A tap opens it.
- A card that has no more use gets a small folded corner and moves to the end. So the table does not get crowded.
- Radio cards have the headline **"The ghost believes:"**. Papers have **"Written:"**. UV photos have **"Trace:"**. This keeps belief and fact apart.

### 7.2 Step 1: read the card

The player stamps a strip with a feeling and a number of beats. The game does not say at once if the stamp is right. If a wrong stamp matters later, the detective says: "Let me look at this strip again." The game points to the card, not to the mistake.

### 7.3 Step 2: the table (compare two cards)

1. The table has two places. The player puts one card on each.
2. The player chooses one of two brass stamps:
   - **MATCH:** the same person, the same time or the same thing.
   - **CONFLICT:** both cannot be true.
3. If it is right, a **finding** is written in one clear sentence. A finding is a new card. It can go on the table again.

| Result | What the game says |
|---|---|
| Right | The finding, a stamp sound, points |
| Right pair, wrong stamp | "These two belong on the same table. But do they agree?" |
| One card is good, the other not | "This one matters. It needs a different partner." Only for the first try with this card, so it cannot be used to search. |
| No link | "I see no link between these." Free. No penalty. |

- **CONFLICT is the most important moment in the game.** The table lamp flickers, and the ghost reacts in the room.
- Good player thinking that we did not plan: the writer lists every logical pair for a finding, not only one. Testers must report each "but this should also work".

### 7.4 Step 3: the case lantern (the three answers)

The case has a brass lantern with three glass panes. All three are dark at the start.

| Pane | Question | Opens when |
|---|---|---|
| 1 | **Who is the ghost?** | The evidence for it can be found in open rooms and the player has at least one valid proof |
| 2 | **What happened, and why does it stay?** | Pane 1 is lit |
| 3 | **What does it need?** | Pane 2 is lit |

To light a pane:
1. Choose an answer from 3–6 choices. The choices are people or short sentences.
2. Put **two proofs** under it. A proof is a card or a finding.
3. The two proofs together must cover **at least two different sources**: ordinary clue, EMF, UV or radio. A finding counts for every source it was made from.
4. Press **Light it**.

A small spark appears at the pane when the player has everything that is needed. So nobody tries to solve a pane too early without knowing it.

The lit lantern is then used in the ending. It is the light that leads the ghost (section 9).

### 7.5 Wrong answers

| What was wrong | What happens |
|---|---|
| Wrong answer | The pane stays dark. The detective names a fact **against this answer**: "If it was the captain, why is his own coat silent?" The card is shown. |
| Right answer, weak proof | "I think so too. But this card does not prove it." The good proof stays in place. |
| Both proofs from one source | "Both come from the ghost's own memory. I need something it could not get wrong." |
| The same try again | Not possible. The game remembers it. |

- There is no game over, no lost life, no waiting and no lost points.
- **But thinking matters.** A pane that is lit at the first try gives the **Clear Mind** mark. All three marks give a seal on the results screen and bonus points.
- After a wrong try, the detective always gives something to think about. A wrong try is a small lesson, not a wall.

### 7.6 Why it is fair, and why guessing does not work

1. Guessing is slow. With 20 cards there are 190 possible pairs of proof. The feedback makes this shorter, so a stubborn player can still get through by trying. That is acceptable: they lose the Clear Mind mark, not the story. After each wrong answer they must open the card that speaks against it before they can try again.
2. Every pane has at least **3 valid proof pairs**. If one card is in all of them, it must be on the main path, so nobody can miss it.
3. Every wrong answer has at least one card that clearly speaks against it.
4. No answer needs knowledge from outside the game.
5. No answer depends on a face, a colour alone or a sound alone.
6. A finding never says more than its two cards say. The last step belongs to the player.
7. **Reader test:** a tester gets only the card texts on paper. If they cannot find the answers, the case is not fair. This test costs nothing and comes before any art.

### 7.7 Worked example: "The Lamp at the Ferry House"

This mini-case is invented for this document. It has 2 rooms. It shows every step. It is not a planned case.

**The call.** A new tenant has bought an old ferry house. Every night the old oil lamp in the window burns, and nobody lights it.

**What really happened (the player does not know this).** Nell Marrow sold the tickets. On foggy nights she also kept the window lamp burning, so that the boat could find the landing. One foggy Thursday she had a high fever. She fell asleep and died before morning. In her last minutes she saw the lamp go dark. She believes that the boat was lost because of her. But Ivo, the young helper, had come in, filled the lamp and lit it again. The boat landed safely.

**People:** Nell Marrow (tickets), Tobin Ashe (ferryman), Ivo Penn (helper).

**Room 1, waiting room:** window lamp, wall light with switch, coat on a hook, notice board, tool shelf.
**Room 2, ticket office:** desk with a locked drawer, ticket punch, landing log.

**Ordinary clues**

| Card | Where | It says |
|---|---|---|
| C1 Duty sheet | Room 2, wall | Lamp, Monday to Saturday: N. Marrow. Lamp, Sunday: I. Penn. Boat: T. Ashe. |
| C2 Notice | Room 1, board | "Thursday. Thick fog. The last boat is late. Keep the lamp burning. The house is closed from Friday." |
| C3 Ticket punch | Room 2, desk | A worn brass punch with the letters N.M. |
| C4 Ferry coat | Room 1, hook | A heavy coat with the letters T.A. |
| C5 Work glove | Room 1, tool shelf | Large, with a patch on the thumb and the letters I.P. |
| C6 Landing log | Room 2 | Water has damaged the last page. The line for Thursday looks empty. |
| C7 Doctor's note | Room 2, locked drawer | "N. Marrow. High fever since noon. She died in her chair before morning, in her sleep." |

**Puzzle:** the drawer has a 3-number lock. The clue is on the wall: three ticket prices are circled on the old price list. The player reads them in the order of the three boat stops on the poster next to it.

**Readings**

| Card | What the player does | Result | A careless player thinks |
|---|---|---|---|
| M1 Lamp, first try | Holds the wand at the lamp | Height 5. Square teeth with something on top. | "Strong ghost here!" |
| M2 Lamp, second try | Switches off the wall light, measures again | Height 4. Shape **Guilt**, **3 beats**. | - |
| M3 Punch | Measures the punch | Height 2. Shape **Longing**, **3 beats**. | "Weak, so not important" |
| M4 Coat | Measures the coat | **0.** Silent. | "The meter does not work here" |
| M5 Glove | Measures the glove | **0.** Silent. | - |
| V1 Lamp handle | Light on the handle, holds still 2 seconds | Old, small, pale prints. **On top:** one large, brighter print with a patch on the thumb, in lamp oil. It also covers the filler cap. | Sees only the large print |
| V2 Landing log | Light on the Thursday line | Lost ink: "LANDED 11.40. ALL SAFE. T.A." | Does not check, because the line is "empty" |
| W1 Radio, Room 1 | Finds 3 pieces and joins them | "I fell asleep... the lamp went out... the boat never came." | Writes it down as a fact |

**Table**

| Finding | Cards | Stamp | Text |
|---|---|---|---|
| F1 | C1 + C2 | MATCH (same day) | On the foggy Thursday, the lamp was Nell's job. |
| F2 | M2 + M3 | MATCH (3 beats) | The ghost of the lamp also loved the ticket punch. |
| F3 | V1 + C5 | MATCH (same patch) | Ivo was the last person to fill and touch the lamp. |
| F4 | W1 + V2 | **CONFLICT** | The ghost believes the boat was lost. The boat landed safely. |
| F5 | W1 + F3 | **CONFLICT** | The lamp went out, but it did not stay out. Ivo lit it again. |

**Pane 1: Who is the ghost?** Nell / Tobin / Ivo
- Answer: **Nell.** Proof A: **F2** (EMF: the ghost is tied to the punch with the letters N.M.). Proof B: **F1** (papers: the lamp was her job that night). Different sources. The pane lights up.
- Also accepted: W1 with F1 ("I fell asleep" and whose job it was), and C7 with F2.
- If the player says Tobin: "If this is Tobin, why is his own coat silent?" (M4)
- If the player says Ivo: "His glove is silent too. And the hand under his is smaller." (M5, V1)

**Pane 2: What happened, and why does it stay?**
- a) She had a fever, fell asleep on duty and died. She blames herself.
- b) She drowned while looking for the boat.
- c) She was hurt when the lamp broke.
- Answer: **a.** Proofs: **C7** (paper) and **M2** (EMF: Guilt about the lamp). Also accepted: C7 with W1, C7 with F2. C7 is in all pairs, so its drawer is on the main path.
- If b: "The doctor found her in her chair." (C7)
- If c: "The lamp has no crack and no glue. I looked at it under the light." (V1)

**Pane 3: What does it need?**
- a) To know that the boat came home.
- b) To give the lamp job to someone else.
- c) To hear that Ivo is sorry.
- Answer: **a.** Proofs: **F4** (radio and UV) with **F1** (papers). Also accepted: F4 with F5, and V2 with F5.
- If b: "The lamp is not her wish. It is her guilt." (M2)
- If c: "What should Ivo be sorry for? His was the last hand on the lamp." (F3)

**The Farewell** (steps are explained in section 9.3)
1. **Call:** the player sets the scene. Wall light off, punch on the counter, log open. Nell appears at the window in the pose "lost".
2. **Listen and answer:**
   - Nell: "The lamp went out." The player gives **F3**: the patched hand that lit it again.
   - Nell: "The boat never came." The player gives **V2** and moves the UV light over the empty line. The words appear, and she reads them herself.
   - Nell: "Why did nobody tell me?" The player gives **C7**. She was already gone. Nobody could.
3. **Let go:** the player puts a finger on the wick key and turns it down slowly, together with her. The lamp goes dark. The window stays bright, because it is morning.

**Why this shows the idea works.** The needle alone says "lamp". UV alone says "Ivo". The radio alone says "the boat was lost". Each tool alone leads to a wrong story. Only together do they tell the true one.

---

## 8. Puzzles

### 8.1 Families

All are made from data: a layout, a solution, a clue place and a difficulty. No sliding-tile puzzles and no tilting of the phone, because players hate them.

| # | Family | What the finger does | Example (ours) | Easy → hard |
|---|---|---|---|---|
| 1 | **Number and letter locks** | Turn wheels | Ticket prices in the order of the boat stops (7.7) | 3 wheels, one clue → 4 wheels, two clues must be combined |
| 2 | **Symbol locks** | Turn rings with pictures | Four flowers in the order in which they bloom in a garden diary | Order is shown → order must be worked out |
| 3 | **Put in order** | Drag cards onto a line | Five photos of one tree in different years | 4 cards → 6 cards with one trap |
| 4 | **Torn and broken things** | Drag and turn pieces | A torn letter. The back holds a drawing that helps. | 6 pieces → 12 pieces from two letters |
| 5 | **Circuits** | Tap switches and turn joints | Switch off only the cellar circuit, but keep the cellar light on | 1 circuit → 3 circuits that share parts |
| 6 | **Scales** | Put weights on two sides | Which of 5 tea tins is heavier, because something is hidden inside? | 3 tins → 5 tins and only 3 weighings |
| 7 | **Overlay** | Lay a clear sheet on a picture, turn and move it | An embroidery pattern laid on the garden plan marks one window | Move only → move, turn and flip |
| 8 | **Codes** | Turn a letter wheel, type letters | A baker's price code: each letter of a word stands for a number | Key is given → key must be found |
| 9 | **Compare** | Slide one picture over another | Which of 4 keys made this mark in the wax? | 4 clear shapes → 6 close shapes |
| 10 | **Who was where** | Put small tokens in places | Five guests, five rooms, four true statements | 3 tokens → 5 tokens and one false statement |
| 11 | **Linked levers** | Pull levers, watch parts | A stage curtain: each rope also moves its neighbour | 3 levers → 5 levers |
| 12 | **Rings on the plan** | Measure in rooms, read the plan | Find the closed-up room (use E5) | One clear signal → a hum in one room must be removed first |

First release: build families 1, 3, 4, 5, 7, 9, 10 and 12. Add the others with later cases. A normal case uses 5–6 puzzles from at least 4 families.

### 8.2 Difficulty

| Level | Good player needs | Where |
|---|---|---|
| Easy | about 1 minute | Tutorial, first part of a case |
| Medium | 2–3 minutes | Middle of a case |
| Hard | 4–5 minutes | At most one per case |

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

### 9.2 Five reasons to stay

These are the "knots". They keep the cases different. Each case uses a different one first.

| Knot | The ghost... | The Farewell is about |
|---|---|---|
| Wrong belief | thinks something that is not true | Showing the truth |
| Unfinished work | had a task | Finishing it together |
| Hidden secret | is afraid it will be found, or never found | Bringing it to light, or keeping it safe |
| Missed goodbye | waited for a person | Bringing the last words |
| Guarding | protects a thing or a person | Proving that they are safe now |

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

### 9.4 Outcomes

Every ghost finds peace. We do not punish the player with a sad ending. But the endings differ:

| Outcome | How to get it | What is different |
|---|---|---|
| **Peace** | Finish the Farewell | The full ending: farewell, results, letter from the client |
| **Deep peace** | Also find the **kind truth** of the case | One more picture and a second letter. The keepsake is complete. |

- **The kind truth** is one hidden fact that nobody asks for. It is not needed to solve the case. It explains something lovely or sad. It needs 2 optional cards and one optional finding. In the example it would be Ivo's own reason to come that night.
- **The choice about kindness.** Example: "Tell her everything" or "Tell her only that the boat came home." Both are right. The choice changes the ghost's last words, one line in the client's letter and one note in the detective's diary. No choice gives more points.
- The player can replay only the Farewell from the case file, to see the other choice. The kind truth can also be found later. The case file keeps all progress.

### 9.5 Results screen

- The case file closes with a stamp. A large **Case closed**.
- Three seals. Each one shows how it was earned:

| Seal | For |
|---|---|
| **Sharp Eye** | All evidence found |
| **Clear Mind** | All three panes lit at the first try, without a Level 3 hint on a pane |
| **Kind Heart** | The kind truth found |

- Points, listed one by one, so the player sees why.
- The keepsake with one sentence.
- No time, no ranking and no "you are slower than others".
- One optional rewarded ad (section 14).
- One button: **Back to the office**. There is **no "Next case" button here**. This keeps the ad away from the start of a case.

### 9.6 Hook to the next case

In the office, after the letter, one small thing happens: the phone rings, a new file slides under the door, or the big board gets a new strip. It takes less than 15 seconds. The current case is always fully finished. The hook is about the next story, never a missing end.

---

## 10. Hints

### 10.1 What hints are for

A hint exists for every goal, puzzle, finding, pane and Farewell belief. The hint button always knows the current goal. If there are several, it asks: "What are you thinking about?" and shows up to 3 open questions.

### 10.2 The three levels

| Level | What it does | Example: the lock in 7.7 | Example: pane 1 in 7.7 | Cost |
|---|---|---|---|---|
| 0 Look | "Show what I can tap" | Outlines for 2 seconds | - | Always free |
| **1 Nudge** | Where to look, or which tool | "The price list on the wall has marks." | "Which object belonged to a person, and answered the meter?" | **Always free** |
| **2 Rule** | How the thing works | "Three prices are circled. The poster shows the order of the stops." | "Compare the beats of the lamp and the punch. Then ask whose punch it is." | Points, or one rewarded ad, or patience |
| **3 Answer** | The full answer with the reason | "4, 7, 2: landing, island, mill." | "It is Nell. F2 and F1 prove it." | More points, or one rewarded ad, or patience |

- Levels open in order.
- An opened hint is **saved forever**. It never costs again, also after a new phone with cloud save.
- A hint about a random or changing code reads the real code of this player. It is never fixed text.
- Level 3 also explains **why**. The player should learn for the next time.

### 10.3 Patience is free

Nobody ever has to pay or watch an ad. Two ways are always open:

| Hint | Becomes free after (start values) |
|---|---|
| Level 2 | 4 active minutes on this goal, **or** 3 different honest tries |
| Level 3 | 10 active minutes on this goal, **or** 6 different honest tries |

- "Active" means that the game is open and the player does things. It is not a waiting timer. The player keeps playing.
- The button shows it honestly: "Free soon. Keep trying."
- A player who finishes one case also earns enough points for at least 3 Level 3 hints (rule for `07_ECONOMY.md`).

### 10.4 Skip

- Only puzzles can be skipped, not panes. A Level 3 hint already gives the answer to a pane.
- Costs more than a Level 3 hint. Free under the same rule as Level 3.
- No ad for a skip. This keeps the number of ad buttons low.

### 10.5 The rewarded ad

- Button text: **"Watch 1 ad: open this hint"**. One ad, one level, always.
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
| Reading of the day (11.6) | Small | A reason to return |
| Second-hand mysteries (11.3) | Medium, once each | |
| Optional ad on the results screen | Small, fixed | |

| Sinks | Size |
|---|---|
| Hint Level 2, Level 3, skip | Small, medium, medium+ |
| Second-hand objects for the office | Medium |
| Decorations: lamps, wallpaper, rugs, frames | Small to large |

**Balance rule:** playing one case gives much more than one day of ads. Ads are help, never the main income.

### 11.2 The office

The office is the home screen. It is a room, not a menu. The player taps real things:

| Thing in the room | Opens |
|---|---|
| Desk with the open file, large **Continue** button | Current case |
| Case shelf | Case select. Finished files show their stamps and seals. |
| Keepsake shelf | One keepsake for each ghost, with a short memory |
| Big board | The linking mystery |
| Letter box | Reading of the day, letters |
| Workbench | Practise with the tools, handbook |
| Catalogue | Second-hand objects and decorations |

### 11.3 Decorations that mean something

- **Keepsakes** are earned, never bought. They show whom you helped.
- **Second-hand objects** are bought with points: an old clock, a doll's house, a sewing box. Each one has a **tiny mystery**: 1 strip, 1 UV photo or 1 radio line, and one question with two proofs. It takes 3–4 minutes. The reward is a one-page story, and the object then changes a little, for example the clock starts to tick.
- This makes a sink that is also **content**. It uses the same systems, and needs one object, one close-up and about 200 words.
- First release: 4 of them. If this is too much work, cut to 2, not to zero.
- **Simple decorations** change the look only: wallpaper, lamp, rug. They never give power.
- The office remembers. A solved case changes a small detail, for example a new photo or a flower.

### 11.4 The linking mystery

- In every case, there is **one thing that gives a strip with seven beats.** Ghosts in our cases have 2 to 6 beats. Nobody has seven.
- The seven-beat strip has nothing to do with the case. The detective notes it, and it goes to the big board.
- The player can find the tools' origin, the last tenant and the seven beats on this board. It uses the same table: MATCH and CONFLICT between cards **from different cases**.
- The board grows slowly: 1 strip and 1 question per case. In Case 5 it becomes the main case.
- The writer decides who or what it is. Design needs: (a) it is discovered **with a tool skill**, not told in a film, (b) each case gives one real answer, not only new questions, (c) version 1.0 finishes it.
- If only the tutorial and 1–2 cases are released first, the board must still give one satisfying answer at the end of the last released case.

### 11.5 Collectibles

- **Kind truths:** one per case (9.4).
- **Handbook notes:** when a player reads a strip shape correctly 5 times without help, the handbook page gets a note by the detective, with a drawing. It is a mastery reward. It costs no art except the drawing.
- We do not hide small random objects in rooms. That would be pixel hunting. (Ghost Case has hidden owls. We do something else.)

### 11.6 Daily reward: the reading of the day

- One letter in the letter box each day. It has one strip, trace or wave, and one question: "What is this?" It takes 20–40 seconds.
- Right or wrong, the player gets the same fixed small reward. A right answer also adds progress to the handbook notes. It shows the explanation.
- **Missed days are kept:** up to 3 letters wait. There is no streak, no calendar and no "you will lose".
- The questions are made from data by a generator, so they are nearly free to produce.

### 11.7 Achievements

Rules from Google: at least 10, at least 4 that every player can reach in the first hour, each with its own icon. We plan 20.

| # | Working title | Earned by | First hour? |
|---|---|---|---|
| 1 | Moving In | Finish the tutorial case | **Yes** |
| 2 | Not the Wiring | Remove a hum and find the pulse under it | **Yes** |
| 3 | That Cannot Both Be True | Make the first CONFLICT finding | **Yes** |
| 4 | First Light | Light the first lantern pane | **Yes** |
| 5 | Second Layer | Find an old UV trace by holding still | **Yes** |
| 6 | Good Listener | Join 5 radio messages | |
| 7 | Case Closed | Finish Case 1 | |
| 8 | Silence Speaks | Use a zero reading as proof | |
| 9 | Clear Mind | Earn the Clear Mind seal | |
| 10 | Sharp Eye | Earn the Sharp Eye seal | |
| 11 | Kind Heart | Find a kind truth | |
| 12 | Three Seals | Earn all three seals in one case | |
| 13 | Steady Hand | Print 25 clean strips | |
| 14 | By the Book | Earn all handbook notes for one tool | |
| 15 | Crossing Rings | Find a hidden place with rings on the plan | |
| 16 | Own Two Feet | Finish a case without a Level 2 or 3 hint | |
| 17 | Second-Hand Stories | Solve 2 second-hand mysteries | |
| 18 | Another Way to Say It | See both choices of one Farewell | |
| 19 | Seven Beats | Put the first two seven-beat strips together on the big board | |
| 20 | The Whole Street | Finish all cases | |

- No achievement for watching ads, for spending or for coming back many days in a row.
- The last one is hidden until all cases exist, or is written for the number of released cases. Every achievement must be possible in the released version.
- Check: tutorial plus the start of Case 1 is under one hour, so numbers 1–5 fit. Number 5 must be **required** in the tutorial.

---

## 12. The tutorial case

### 12.1 Frame

- Place: the detective's new office, the back room and the stairs. 3 rooms.
- Length: 15–20 minutes. It is a real, complete small story with a real ending.
- No ads at all: no interstitial and no rewarded buttons. Hints are all free here.
- The ghost is friendly. It becomes the first keepsake.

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
| 9 | Table: MATCH | The strip of the lamp and the strip of a second object. Same beats. | The first card is already on the table |
| 10 | Pane 1 with two proofs | Who is it? 3 choices | The first proof is already in place |
| 11 | Radio: find the voice, ask "Whose is this?" | One voice with 2 pieces, then one question | Arrows at the dial |
| 12 | **Table: CONFLICT** | The ghost's belief against the lost line | **No help.** This is the big moment. |
| 13 | Panes 2 and 3 | Alone | Hint button glows once |
| 14 | The Farewell | 2 beliefs, not 3 | The ghost's words are very clear |
| 15 | Results, office, keepsake, first purchase | The first simple decoration is a gift | - |

### 12.3 What the player knows at the end

1. A high needle is not always a ghost.
2. The UV light needs patience.
3. The ghost can be wrong.
4. An answer needs two proofs from different sources.
5. Hints are safe and start free.
6. I helped someone, and I want to open the next file.

### 12.4 What I am not sure about, and the cheapest test

All tests can be done before final art, with paper, simple pictures or the grey version of the tutorial.

| # | Doubt | Cheapest test | If it fails |
|---|---|---|---|
| T1 | Can people tell the strip shapes apart on a small phone? | Show 8 strips at phone size to 5 people. Goal: 7 of 8 right with the handbook. | Fewer shapes (3), larger strips |
| T2 | Is "two proofs from different sources" clear, or annoying? | Paper cards of the example in 7.7. Watch 5 people. | One proof in the tutorial and Case 1, two later |
| T3 | Is MATCH / CONFLICT real thinking, or trying all pairs? | Count wrong pairs in the paper test. More than 5 per finding means guessing. | Show only the cards of one open question |
| T4 | Do players find the old UV layer without anger? | Grey room, measure the time until they hold still | Shorter time, stronger shimmer |
| T5 | Is joining radio pieces fun or a chore? | Tutorial has 2 pieces only. Ask "again?" afterwards. | Pieces join by themselves. Keep only tuning and asking. |
| T6 | Is holding the wand still nice on a cheap phone? | Owner's phone, 10 strips | Tap to place the wand. No holding. |
| T7 | Is the limit of 3 questions felt as unfair? | Ask after the tutorial | Remove the limit. Count unneeded questions for no reward or loss. |
| T8 | Is a case really 30–40 minutes? | Time the grey version with 3 new players | Add or remove one room |

T2 and T3 are the most important. They test the heart of the game and need only paper. **I advise doing them before any code.**

---

## 13. Screens

### 13.1 List

| # | Screen | Purpose | Main elements |
|---|---|---|---|
| 1 | Privacy message | Consent where the law needs it | Google's own form |
| 2 | Title | Start | Logo, large Play, Settings |
| 3 | Story picture | Tell the story | Picture, 1–2 lines, Next, Skip |
| 4 | Office (home) | Base | Section 11.2, Continue, points |
| 5 | Case shelf (case select) | Choose or replay | Files with name, stamp, seals. The next file is open. "New case is being written" for later ones. |
| 6 | Case file | Start or continue one case | Client letter, Start / Continue, Replay Farewell, Restart (asks twice) |
| 7 | Room | Explore | Picture, side columns, goal tab (13.2) |
| 8 | Close-up | Detail | Picture, Back |
| 9 | Item view | Examine and combine | Large item, turn, Back |
| 10 | Tool view: EMF | Measure | Wand, needle, strip |
| 11 | Tool view: UV | Find traces | Light circle, shutter, frame |
| 12 | Tool view: radio | Listen and ask | Dial, wave window, card slot, 3 questions, pieces |
| 13 | Compare view | Two traces | Two photos, turn ring, "Same" / "Not the same" |
| 14 | Journal | Know what I know | 5 tabs (7.1), button to the table and the lantern |
| 15 | Table | Compare cards | Two places, cards, MATCH, CONFLICT |
| 16 | Case lantern | The three answers | Three panes, choices, two proof places, Light it |
| 17 | Map | Move, see marks | Paper plan, rooms, marks, ring view for E5 |
| 18 | Dialogue | Calls, letters, thoughts | Small portrait or object, name, max. 2 lines, Next, Skip, text history |
| 19 | Puzzle | Solve | Puzzle, buttons from 8.4 |
| 20 | Hint | Help | Question, levels 0–3, price, ad button, "Free soon" |
| 21 | Farewell | The ending | Ghost, belief, cards, lantern, gesture |
| 22 | Results | Reward | Section 9.5 |
| 23 | Big board | Linking mystery | Strips, photos, table for these cards |
| 24 | Letter box | Reading of the day | Up to 3 letters |
| 25 | Catalogue | Spend points | Objects, prices in points |
| 26 | Workbench | Practise | 3 tools, handbook, 5 practice objects |
| 27 | Shop page | One purchase | "Remove ads", exactly what it does, price, Restore |
| 28 | Settings | Comfort | Sound, music, text size, comfort options, left-handed, language, Play Games, cloud save, privacy options, privacy policy, credits |
| 29 | Save conflict | Phone and cloud differ | Two cards with case, play time and date. The player chooses. |
| 30 | Achievements | Google's own screen | Opened from Settings and the office |

### 13.2 The room screen

Landscape. The middle of the picture stays free (R7: middle 1600 px). Large buttons sit in the side columns.

| Place | Elements |
|---|---|
| Left column, top to bottom | Journal, Map, EMF, UV, Radio, Back (only when needed) |
| Right column, top to bottom | Settings, 4 bag slots, Hint |
| Top middle | Goal tab. It opens for 4 seconds when the goal changes. |
| At the side of the picture | Room arrows, inside the edge |

Six elements of 150 px with gaps of 20 px need 1000 px of 1080. It fits, but it is tight. `09_UI_STYLE.md` must check this with a real picture. If a fourth tool is added, the tools go into one bag button that opens.

### 13.3 Flow

```
Privacy (if needed) -> Title -> [first time: story -> tutorial case] -> Office
Office -> Case shelf -> Case file -> Room
Room <-> Close-up / Item / Tool / Map / Puzzle / Hint / Dialogue
Room <-> Journal <-> Table <-> Case lantern
Case lantern (3 panes lit) -> Farewell -> Results -> [one ad, if allowed] -> Office
Office <-> Big board / Letter box / Workbench / Catalogue / Settings / Shop page
```

The Android Back button closes the top screen. In a room it goes to the pause menu. It never quits without asking, and it never shows an ad.

---

## 14. Ads and purchase

### 14.1 The one forced ad

- It can appear at **one place only:** after the results screen, when the player leaves it with **Back to the office**, and before the office opens.
- Never after the tutorial case. Never when a case is replayed. Never two ads in a row: if the player watched the rewarded ad on the results screen, the forced ad is skipped.
- If the ad is not already loaded, there is no ad. The player never waits for one.
- Leaving a case early, for example with the Back button, never shows an ad.

### 14.2 Rewarded ads (all optional)

| # | Place | Button text | Fixed reward | Limit |
|---|---|---|---|---|
| A1 | Hint screen, Level 2 or 3 | "Watch 1 ad: open this hint" | Exactly this hint level | One ad per level |
| A2 | Results screen | "Watch 1 ad: +N points" | Fixed N, shown on the button | Once per case |
| A3 | Letter box | "Watch 1 ad: +N points" | Fixed N | Once per day |

- No other places. No ad button in a room, in the journal, at the lantern or in the Farewell.
- Saying no is one tap. There is no second question.
- No random rewards.

### 14.3 The purchase

One product: **Remove ads**. One time, forever, restored on a new phone.

| | Before | After purchase |
|---|---|---|
| Forced ad after results | Yes | **Gone** |
| A1, A2, A3 | Watch an ad, get the reward | **My proposal:** the same button gives the same reward **without an ad**, with the same limits |
| Cases, story, tools, endings | All | All. Nothing is sold separately. |

Why: a known complaint is "I paid and I still see ads for hints". With this proposal, a buyer never sees an ad again. The simpler choice is that only the forced ad goes away and the optional ads stay. The owner decides (section 17.2). The shop page must say clearly which one it is.

### 14.4 An honest note about income

With the tutorial and 1–2 cases, a player sees **at most 1 or 2 forced ads in total**. The early release will earn very little. Its job is to learn whether players finish and like the game. I do not advise more ads to fix this.

---

## 15. Accessibility and comfort

| Need | What we do |
|---|---|
| Weak eyesight | 3 text sizes. The smallest is 40 px of 1080. All papers have a "plain text" button. |
| Colour blindness | Nothing depends on colour alone. UV traces have a hatched pattern and a bright edge. Ghost traces have a moving, wavy edge. EMF uses shapes. MATCH and CONFLICT have different stamp shapes. Map marks have different shapes. |
| No hearing, or phone on silent | All radio words and background sounds are shown as text and small pictures. No clue is sound only. |
| Shaky hands | "Easy hands": tap to place the wand, the light or the dial. No holding. Wider tuning. Larger touch areas. |
| Left-handed | Swaps the two side columns, and the wand and the light point to the other side of the finger. |
| One hand | Everything works with taps only. Landscape with one hand is still not easy. We say this honestly. |
| Sensitive to light or fear | "Calm mode": no flicker, no shaking, softer ghost sounds, slower fades |
| Slow readers | Text never moves on by itself. Text history in every dialogue. |
| Skippers | Skip on all story text. The goal and the cards still hold every fact that is needed. |
| Time pressure | **There is none in the game.** |
| Short sessions | The game saves after **every** action. The player returns to the exact room, tool and puzzle state. "Last time" card after a long break. |
| Phone call or low battery | Saved already. Nothing to do. |

The UV view and night rooms are never dark. The rule from R7 is an average brightness of at least 40.

---

## 16. Data model sketch

This is for the writer and for the architect. It is not code. One case is one file, plus pictures and text tables.

### 16.1 What a case file contains

| Part | Fields the writer fills in |
|---|---|
| **Case** | id, title, client letter, palette, knot (9.2), number of ghosts, beats of each ghost, keepsake, hook text |
| **Truth** | The true story in 10 lines. What the ghost believes. The difference. Not shown to players. |
| **People** | id, name, role, picture type (photo, silhouette, painting), facts with the card that reveals each one |
| **Rooms** | id, name, base picture, place on the map, neighbours, opens when, circuits |
| **Hotspots** | id, room or close-up, area, kind (4.3), text, needs, gives, picture change, active when |
| **Items** | id, name, picture, examine text, combines with, used at, leaves the bag when |
| **Cards** | id, name, picture, kind (object, paper, strip, UV photo, radio line), source, text, room, optional yes/no |
| **EMF sources** | position, height, feeling, ghost (gives the beats), hum circuit, changes when |
| **UV traces** | close-up or room, layer (fresh, old), form, who, picture, frame area, active when |
| **Radio messages** | rooms, dial position, pieces with wave ends, right order, background sounds |
| **Radio answers** | card + question → text and radio card. Standard texts for all other cards. |
| **Puzzles** | family, layout, solution, clue cards, difficulty, gives, "how it works" text |
| **Findings** | id, all valid card pairs, MATCH or CONFLICT, text, what it changes |
| **Panes** | question, answers, right answer, valid proof pairs, one line and one card **against** each wrong answer |
| **Goals** | id, text, active when, done when, three hint texts, stage of the ghost |
| **Farewell** | scene setup, beliefs, right cards, texts for wrong cards, choice, gesture, last words |
| **Endings** | results text, letter for each choice, extra letter for the kind truth |
| **Seven beats** | which object, which strip, big board question |

### 16.2 Conditions

"Active when", "needs" and "opens when" use one simple list of facts: has item, has card, has finding, pane lit, puzzle solved, switch is on, room visited. They can be combined with AND and OR. No scripts.

### 16.3 One example entry

```
trace  V1
  place:    closeup_lamp_handle
  layers:   old   = small_prints (person: nell)
            fresh = large_print_patch (person: ivo), covers: small_prints, filler_cap
  gives:    card V1  "Trace: two hands on the lamp"
  says:     Ivo's hand was the last one
  careless: only one person used this lamp
  compare:  C5 (glove)
```

The fields `says`, `careless` and `compare` are the cover test from 6.1. They are required for every reading.

### 16.4 Automatic checks for each case

The build must stop with a clear message if one of these fails:
1. A simulated player can finish the case from start to end.
2. A simulated player who does things in random order never gets stuck.
3. Every pane has at least 3 valid proof pairs, and all of them can be reached before the pane. A card that is in all pairs cannot be missed.
4. Every proof pair covers at least two sources.
5. Every wrong answer has a line and a card against it.
6. Every goal, puzzle, finding, pane and belief has three hint texts.
7. No room has more than 8 tappable things. No area is smaller than 150×150 px.
8. Every item has a use or is a card.
9. Every reading has its cover test filled in.
10. No missing text and no missing picture.

---

## 17. Risks, questions, later

### 17.1 Risks

| # | Risk | How bad | What we do |
|---|---|---|---|
| 1 | The deduction is too hard for casual players | High | Paper tests T2 and T3 before code. Strong tutorial. Free Level 1 hints. |
| 2 | The deduction is too easy, and feels like a form to fill in | High | Same tests. Good players should make at least one wrong assumption per case. |
| 3 | Writing quality. Every reading needs a double meaning. | High | Truth sheet and cover test for each case. Reader test on paper. |
| 4 | Too many systems for a small team | High | Build order: rooms, EMF, UV, table, lantern, radio, Farewell. Families in 8.1 step by step. First things to cut: second-hand objects to 2, joining radio pieces, compare view as a free tool. |
| 5 | Three tools on every object becomes a routine | Medium | One sweep covers a whole room. Radio has 3 questions. Different uses per case (6.6). |
| 6 | A logical answer is not accepted | Medium | All valid pairs are listed. Testers report "this should work too". |
| 7 | It looks too close to Ghost Case | Medium | Section 17.3, and the picture comparison in the art test |
| 8 | UV needs extra pictures (old and fresh layer) | Medium | At most 5 UV places per case, mostly in close-ups |
| 9 | The first release is short | Medium | Say it honestly in the store. A full ending in every case. |

### 17.2 Open questions

**For the owner**
1. "Remove ads": should buyers also get the optional rewards **without** ads (my advice: yes), or does only the forced ad go away?
2. Is it right that hints become free after patient play, even if this means fewer ad views? My advice: yes. It protects the rating.
3. Is the haunted office as tutorial case OK? It saves art and starts fast.
4. The "Memory glass" as a fourth tool from Case 3: yes, no, or decide after the first release?
5. Every ghost finds peace. There is no sad or failed ending. Is that OK?

**For the director**
1. Can the paper test (T2, T3) be done before Phase 2? It is cheap and tests the heart of the game.
2. Who can be real testers? AI players can check logic, but not whether a finger movement feels good.
3. Codes that change in each new game: Ghost Case does this. I propose fixed codes in the first release, because a changing clue needs text drawn on top of pictures. Is this OK?
4. The forced ad starts after the tap on "Back to the office". R2 allows the order results, ad, menu. Please read the Google page again before release, to be sure that this moment is safe.
5. The side columns are tight (13.2). The UI document must test them on a 16:9 phone.

### 17.3 Where we are close to another game, and how we differ

The parts about Ghost Case, Elmwood, Echoes and Adventure Escape come from our research files. The parts marked * come from my general knowledge and were not checked.

| Our idea | Similar to | How ours is different |
|---|---|---|
| Detective helps restless ghosts, map, office | Ghost Case | Our tools make the evidence. The ghost is a witness who can be wrong. The office is a haunted home, not a police station. The map shows clue marks. |
| Comparing two cards on a table | Elmwood ("connect the clues"), Echoes (case board) | Ours needs a decision: MATCH or CONFLICT. Most pairs are tool readings. No photo wall with red string on this screen. |
| Three answers for a case | Duck Detective* and other deduction games* where you fill words into a sentence | We have no sentences with gaps. The player chooses an answer and must support it with two proofs from different sources. |
| Giving a card to a character | Courtroom games* where you show proof against a lie | Our ghost does not lie, and we do not attack it. The proof comforts. |
| EMF, UV, radio | Ghost-hunting games* where tools name a ghost type from a list | We have no ghost types and no list to tick. The tools are about one person's life. |
| Final scene with the ghost | Ghost Case (ritual with good and bad ending) | No ritual, no wrong move that ruins the end. Three beliefs, three answers, one gesture. |
| Hint levels and paid skip | Elmwood, Adventure Escape | Level 1 always free, all levels free with patience, hints saved forever |
| Hidden extras | Ghost Case (owls) | A hidden **truth**, found by thinking, not a hidden object |
| Looking into the past (Memory glass, optional) | Several games* | Must be checked for closeness before we build it |

**Visual warning:** red string on a cork board is a cliché. R7 suggests red string on the map. I advise no red string on the table or the big board. Use brass stamps and glass panes. They are our own signs.

### 17.4 Later (out of scope now)

- Memory glass and draught candle
- More second-hand mysteries, seasonal letters
- A hard mode: no "clues left" marks, no spark at the lantern
- A case with a false client
- A case where the ghost does not know that it is dead (needs careful writing for our audience)
- Player's own notes with free text
- Photo mode for the office
- Voice acting
- A tool to make cases for players
- Tablet layout with journal and room side by side
- Changing codes in a new game

---

## 18. Self-check

### 18.1 Complaints from the owner's research (Part A)

| # | Complaint | How this design avoids it |
|---|---|---|
| 1 | Energy timers | None. The radio's 3 questions reset by moving or finding, not by a clock. |
| 2 | Forced Match-3 | None. All puzzles belong to the place and the case. |
| 3 | Home screen full of events | The office has 7 quiet things. No events, no timers, no red dots except a letter flag. |
| 4 | Visible AI art | Art is R6 and R7's job. The design avoids what looks cheap: large faces, walking people, groups. **Not solved by design alone.** |
| 5 | Rigged drops, useless hints | No random rewards. Hints have three clear levels, and Level 3 gives the full answer and the reason. |
| 6 | Bad ads | One place for a forced ad. One ad per reward. "No" is one tap. Ads in play: never. |
| 7 | Dark scenes, tiny objects | Brightness rule also for UV. 150 px areas. Close-ups for small clues. "Show what I can tap". |
| 8 | Accidental taps | Buttons in side columns, gaps, arrows inside the edge. No ad or shop button in rooms. |
| 9 | No sign of finished rooms | Four map marks (4.5) |
| 10 | Lost items, dead ends, no Play button | Items cannot be lost. Automatic case checks (16.4). Large Play button. Save after each action. |
| 11 | Mini-games without skip | Every puzzle has Skip. No sliding tiles, no tilt. |

### 18.2 Mistakes from the verified research (Part B)

| Mistake | How this design avoids it |
|---|---|
| Waiting keys for chapters | The next case opens when the last one is finished. Always. |
| Several long ads for one hint, ads after paying | One ad, one level. Proposal: buyers never see an ad. |
| Tiny objects, random tapping | See 7 and 9 above |
| Dialogue too long or too often | At most 2 lines at once. Skip. History. The ghost speaks in short pieces. |
| A story that never finishes | Every case has a full ending. The linking mystery ends in version 1.0. |
| Short or sudden ending | The Farewell, results, letter, keepsake and a changed office |
| Unclear clues | Card texts, handbook, fairness rules, reader test |
| Tools are a gimmick | Cover test, two sources, conflict between memory and trace |

### 18.3 The owner's earlier complaint: "too shallow"

| Problem in earlier games | Answer here |
|---|---|
| Rewards without effort | Most points come from findings, panes and puzzles. Nothing is collected by only tapping, except small points for cards. |
| No variety | 21 tool uses, 12 puzzle families, 5 knots. Each case must bring something new. |
| Weak endings | The player plays the ending with their own proofs |
| No skill to learn | Each tool has four skill steps. The handbook notes show the progress. |
| No choices that matter | Which question to ask, which proof to use, what to tell the ghost |

### 18.4 Fixed decisions

| Decision | Kept? |
|---|---|
| No energy, no Match-3, no ad in play, no ad in the tutorial | Yes |
| Next case opens by finishing the story | Yes |
| 3 hint levels, first free, saved | Yes. Levels 2 and 3 also become free with patience (question 2 for the owner). |
| One purchase: remove ads | Yes |
| Tutorial + 5 cases for 1.0 | Yes. All systems also work with the tutorial and 1 case. |
| Works without sign-in | Yes |
| Zero budget, original | Yes. Names must still be checked. |
