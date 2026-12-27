# Economy: points, hints, decorations, ads

Version 1.1, 2026-12-27. Written by the Economy Designer.

**Change in version 1.1:** section 10 has the missing numbers for patience, hint groups, letters and I1. Second-hand objects and board steps have no skip price (3.1). No other number changed.

**How to read this document**
- **Every number here is a start value.** It is a careful guess. No real person has played yet. We test, then we change the numbers in the data files.
- "02", "08" and "10" are `02_GAME_DESIGN.md`, `08_SERVICES.md` and `10_CONTENT_SCALE.md`.
- "Active minute" means: the game is open and the player is doing things. The exact rule is in section 4.
- **L1, L2, L3** are hint levels 1, 2 and 3. A **full answer** is L2 and L3 together, because levels open in order.
- **Batches:** the content is built in batches. What must scale here for each batch is listed in `10_CONTENT_SCALE.md`, section 11.7.
- The only list of ads is in section 5. If another document says something different, section 5 is right.

**The economy in one minute**
1. One minute of play gives about **10 points**, in every kind of content. One hour gives about 600.
2. A full answer costs **110 points** in a file and **55** in a small puzzle. That is 11 or 5½ minutes of play.
3. Every hint and every skip also becomes free with patience. So nobody can get stuck without points.
4. The whole game gives about **98,000 points**. Everything in the catalogue costs **82,550**.
5. A normal player who never watches an optional ad owns everything in **week 22**, when the last chapter opens.
6. One hour of play gives about 600 points. All optional ads of a normal day give about 60.

---

## 1. Goals and rules

**Goals**
1. Pay for thinking and for finishing. Never for waiting or for tapping.
2. Let the player choose the content they like. No layer is the "best place to earn".
3. Make points useful from the first day to the last chapter.
4. Make ads a small help, never the main income.

**Rules that must never break**

| # | Rule |
|---|---|
| E1 | There is one currency. It is never sold for money. |
| E2 | No case, room, tool, puzzle or ending opens for points, money or an ad. |
| E3 | L1 is always free. L2, L3 and skips always become free with patience. |
| E4 | An opened hint is saved forever. Nobody pays twice. |
| E5 | Each thing pays its points once. A replay pays nothing. |
| E6 | Rewards are fixed and shown before. Nothing is random. |
| E7 | No energy, no waiting timer, no streak, no limited offer. |
| E8 | The balance can never go below 0. The game never takes points away as a punishment. |
| E9 | One ad gives one full reward. A buyer of "Remove ads" sees no ad of any kind. |
| E10 | Points are never shown as money, and no price is shown as "cheaper today". |

---

## 2. Income

### 2.1 The base: 10 points for one minute

Why 10? Prices stay below 4,000, so they are easy to read. The smallest reward (a letter) is still 10 and not 1. And the player can learn one simple rule: "10 points is about one minute."

### 2.2 Files with rooms

Each kind of file has **one fixed total**. The parts inside pay small amounts while the player works. The studio tool sets the closing bonus so that the total is always right. So a file with more cards does not pay more, and we never have a reason to add empty cards.

| Source | Tutorial | Story case | House file | Cold file | Odd file |
|---|---|---|---|---|---|
| Each evidence card | 2 | 2 | 2 | 2 | 2 |
| Each finding | 10 | 10 | 10 | 10 | 10 |
| Each lantern pane | 20 | 20 | 20 | 20 | 20 |
| Each puzzle solved without a skip | 10 | 10 | 10 | 10 | 10 |
| Closing bonus (average) | 43 | 113 | 38 | 72 | 107 |
| **Total without seals** | **180** | **340** | **170** | **270** | **240** |
| Seals, 20 points each | none | 3 = up to 60 | 1 = up to 20 | 3 = up to 60 | 1 = up to 20 |
| **Highest total** | **180** | **400** | **190** | **330** | **260** |

**Check of the closing bonus**, with the average numbers from 02 section 4.1:

| | Cards | Findings | Panes | Puzzles | Sum | Closing | Total |
|---|---|---|---|---|---|---|---|
| Tutorial | 11 × 2 = 22 | 3 × 10 = 30 | 3 × 20 = 60 | 2.5 × 10 = 25 | 137 | 43 | 180 |
| Story | 21 × 2 = 42 | 7 × 10 = 70 | 60 | 5.5 × 10 = 55 | 227 | 113 | 340 |
| House | 11 × 2 = 22 | 3.5 × 10 = 35 | 60 | 1.5 × 10 = 15 | 132 | 38 | 170 |
| Cold | 19 × 2 = 38 | 7 × 10 = 70 | 60 | 3 × 10 = 30 | 198 | 72 | 270 |
| Odd | 14 × 2 = 28 | 4.5 × 10 = 45 | 2 × 20 = 40 | 2 × 10 = 20 | 133 | 107 | 240 |

With the largest and smallest sizes allowed in 02, the closing bonus is always above 0: story 92–134, house 24–52, cold 56–88, odd 54–160, tutorial 36–50.

**Why these amounts**
- A pane (20) pays twice as much as a finding (10). It is the biggest thinking step.
- A card pays only 2. It rewards care, but tapping alone never makes a player rich.
- The closing bonus is large in long files, because finishing matters. It is paid after the goodbye.
- **A pane or puzzle that was solved with a hint still pays in full.** A player who needs help must not become poor. They only miss the Clear Mind seal.
- **A skipped puzzle pays 0.** If the player solves it later from the journal, it pays its 10 points then, once.
- Seals are small (20). They are pride first. A seal found later, for example the kind truth, pays when it is found.
- In the tutorial, all hints are free. The 180 points are the starting money. They are enough for one full answer (110) and one L2 (30).

### 2.3 Small content

These pay one single sum on the small paper note (02, section 9.5). No parts, no seals.

| Source | Points | Reason |
|---|---|---|
| Parcel | 60 | About 6 minutes |
| Cabinet puzzle, easy | 25 | About 2½ minutes for an average player |
| Cabinet puzzle, medium | 40 | About 4 minutes |
| Cabinet puzzle, hard | 55 | About 5½ minutes |
| Second-hand object, its mystery | 40 | About 4 minutes, once each |
| Big board step | 60 | About 6 minutes |
| Letter of the day | 10 | About 1 minute. The same for a right or a wrong answer. |
| Rewarded ads | see section 5 | |

Cabinet puzzles: 80 easy, 160 medium, 80 hard. 80 × 25 + 160 × 40 + 80 × 55 = 2,000 + 6,400 + 4,400 = **12,800**. That is 40 on average. If every puzzle paid 40, players would only do the easy ones.

Achievements, handbook notes, house histories and keepsakes pay **no points**. They are their own reward, and nothing pushes the player to collect them.

### 2.4 Check: points for one minute

"Normal" means that the player earns half of the seals.

| Layer | Minutes | No seals | Normal | All seals | **Normal, per minute** | Lowest–highest per minute |
|---|---|---|---|---|---|---|
| Tutorial | 18 | 180 | 180 | 180 | **10.0** | 10.0 |
| Story case | 37 | 340 | 370 | 400 | **10.0** | 9.2–10.8 |
| House file | 18 | 170 | 180 | 190 | **10.0** | 9.4–10.6 |
| Cold file | 30 | 270 | 300 | 330 | **10.0** | 9.0–11.0 |
| Odd file | 25 | 240 | 250 | 260 | **10.0** | 9.6–10.4 |
| Parcel | 6 | 60 | 60 | 60 | **10.0** | 10.0 |
| Cabinet puzzle | 4 | 40 | 40 | 40 | **10.0** | 10.0 |
| Second-hand object | 4 | 40 | 40 | 40 | **10.0** | 10.0 |
| Board step | 6 | 60 | 60 | 60 | **10.0** | 10.0 |
| Letter | 1 | 10 | 10 | 10 | **10.0** | 10.0 |

**Limit of this check:** the minutes come from 10, section 1.2. They are guesses too. After the first real play test, we measure the time and set the totals again. The rule stays: points = minutes × 10.

### 2.5 Everything in the game

| Layer | Count × normal points | Points |
|---|---|---|
| Tutorial | 1 × 180 | 180 |
| Story cases | 12 × 370 | 4,440 |
| House files | 240 × 180 | 43,200 |
| Cold files | 36 × 300 | 10,800 |
| Odd files | 24 × 250 | 6,000 |
| Parcels | 300 × 60 | 18,000 |
| Cabinet | see 2.3 | 12,800 |
| Letters | 200 × 10 | 2,000 |
| Second-hand objects | 12 × 40 | 480 |
| Board steps | 12 × 60 | 720 |
| **Total** | 9,862 minutes, about 164 hours | **98,620** |

---

## 3. Prices

### 3.1 Hints and skips

| | Story, cold, odd and house files | Parcels, cabinet puzzles, second-hand objects, board steps |
|---|---|---|
| L1 | **Free** | **Free** |
| L2 | **30** | **15** |
| L3 | **80** | **40** |
| L2 + L3, a full answer | **110** | **55** |
| Skip a puzzle | **100** | **50**, only parcels and cabinet puzzles. Second-hand objects and board steps have no skip. |

**Why these prices**
- **A story case pays for 3 full answers:** 3 × 110 = 330. The case gives 340 without any seal.
- **A house file pays for about 1.5 full answers:** it gives 170 without the seal, and 170 ÷ 110 = 1.55. So it pays for one full answer, and 60 points are left.
- **A small thing pays for about 1:** a parcel gives 60, a full answer costs 55. A medium cabinet puzzle gives 40, so a full answer there costs a little more than it pays.
- L2 is cheap, because it teaches the rule. We want players to try it before L3.
- A skip costs more than L3 (02, section 10.4). It costs a little less than a full answer, but the player also loses the puzzle points. In a file: 100 + 10 = 110, the same as a full answer. So the skip is never the clever way to save points.
- **Hint prices never rise.** One minute gives 10 points in chapter 1 and in chapter 12. Later chapters are harder. A higher price there would punish the player twice.
- Letters have no hints and need none. The tutorial has all hints free.
- The hint window always shows the price, the balance, and the free way: "Free soon. Keep trying."

### 3.2 Decorations and second-hand objects

There are 60 decorations: 5 in each chapter. There is 1 second-hand object in each chapter.

| Class | Each chapter | Chapters 1–4 | Chapters 5–8 | Chapters 9–12 | Play time for one |
|---|---|---|---|---|---|
| Small thing (frame, cushion, plant) | 2 | 250 | 300 | 350 | 25–35 min |
| Lamp | 1 | 800 | 900 | 1,000 | 80–100 min |
| Rug or curtains | 1 | 1,400 | 1,600 | 1,800 | about 2½–3 h |
| Wallpaper and floor for one office room | 1 | 3,000 | 3,200 | 3,400 | about 5–5½ h |
| **Second-hand object** (with a mystery) | 1 | 600 | 600 | 600 | 1 h |
| **One chapter together** | 6 | **6,300** | **6,900** | **7,500** | |

**Total:** 4 × 6,300 + 4 × 6,900 + 4 × 7,500 = 25,200 + 27,600 + 30,000 = 82,800. The first small thing is a **gift** in the tutorial (250). So the player pays **82,550**.

**The logic of the steps**
1. **The three steps follow the three parts of the linking mystery** (chapters 1–4, 5–8, 9–12).
2. **The steps are small** (about 9% each). Income per minute does not rise, so big steps would feel unfair.
3. The first chapters are a little cheaper, because they have no cold files (chapters 1 and 2) and the player learns what points are for.
4. **Every chapter has goals of three sizes:** one for today (small thing), one for this week (lamp, rug), one for the chapter (wallpaper).
5. **Second-hand objects always cost 600.** They are content, not only looks. One hour of play buys one. Nobody should miss a small story because they like wallpaper.
6. New goods appear when their chapter opens. Old goods stay forever at the old price. There is no sale and no last chance.
7. A purchase can be put away and used again for free. It cannot be sold back. The game asks once: "Buy this for 800 points?"

---

## 4. Patience: when help becomes free

| Content | Length | L2 is free after | L3 is free after | Skip is free after |
|---|---|---|---|---|
| Tutorial | 18 min | at once | at once | at once |
| Story case | 37 min | 4 active minutes **or** 3 honest tries | 10 active minutes **or** 6 honest tries | the same as L3 |
| Cold file | 30 min | 4 **or** 3 tries | 10 **or** 6 tries | the same as L3 |
| Odd file | 25 min | 2 **or** 3 tries | 5 **or** 6 tries | the same as L3 |
| House file | 18 min | 2 **or** 3 tries | 5 **or** 6 tries | the same as L3 |
| Parcel | 6 min | 2 **or** 3 tries | 5 **or** 6 tries | the same as L3 |
| Cabinet puzzle | 4 min | 2 **or** 3 tries | 5 **or** 6 tries | the same as L3 |
| Second-hand object | 4 min | 2 **or** 3 tries | 5 **or** 6 tries | no skip needed |
| Board step | 6 min | 2 **or** 3 tries | 5 **or** 6 tries | no skip needed |

These are the numbers of 02, section 10.3. Board steps are in the short group in both documents.

**Exact rules**
1. **One clock for each goal.** It starts when the goal becomes open. L2 and L3 use the same clock. If the player buys L2 in minute 1, L3 is still free in minute 5 (or 10).
2. **What counts as active:** the game is in front, and the player touched the screen in the last 60 seconds. Ads, the pause menu and the catalogue do not count.
3. **Which goal gets the time?** In a puzzle or at a lantern pane: this goal. In a room or in the journal: all open goals of this file. So walking around and thinking also counts.
4. **An honest try** is a complete answer that is different from all earlier ones: a new number in a lock, a new pair on the table, a new pair of proofs in the lantern. For puzzles without a check button (circuits, levers), one try is at least 10 moves and then Reset.
5. The first refusal in a pane does not hurt the Clear Mind seal (02, section 7.5). **It still counts as a try for patience.** Patience should always be kind.
6. The clock and the tries are saved. They continue after the game was closed.
7. The button changes to **"Open for free"**. The free way is always shown first when it is ready. The game must never take points when the hint is already free.

---

## 5. Ads and the purchase: the final list

**This is the only list of ad placements in the project.**

| # | Place | Kind | Reward | Limit | With "Remove ads" |
|---|---|---|---|---|---|
| **A1** | Hint window, L2 or L3. All files, parcels, cabinet puzzles, second-hand objects and board steps. | Optional | Exactly this one hint level, saved forever | One ad per level. No daily limit. | The hint opens at once. No ad. Same limit. |
| **A2** | Results screen of a story, cold, odd or house file | Optional | **Story 40, cold 30, odd 25, house 20 points** | Once per file, not on replays, and **5 a day** | The points at once. No ad. Same limits. |
| **A3** | Letter box | Optional | **20 points** | **1 a day** | The points at once. No ad. Same limit. |
| **I1** | After the results screen of a story, cold, odd or house file, when the player taps "Back to the office" | Forced | none | At most 1 per finished file, and never within **20 active minutes** of the last full-screen ad | **Never shown** |

**Nothing else exists.** No banner. No ad for a skip. No "free points" button in the office. No ad in a room, puzzle, journal, lantern or goodbye. No daily double. No ad in the tutorial.

**Rules for A1, A2, A3**
1. The button shows the exact reward first: "Watch 1 ad: +20 points", "Watch 1 ad: open this hint".
2. One ad, one full reward. "No" is one tap. The game does not ask again.
3. If no ad is ready, the button is hidden. The reward does not become free, and the limit is not used. **There is no "free backup hint".** Patience already does this job.
4. If an ad breaks after the tap, the player gets the reward.
5. If the player closes the ad early, there is no reward and no bad message. They can try again.
6. If the hint is already free with patience, the A1 button is hidden. Nobody should watch an ad for a free thing.
7. When the player owns everything in the catalogue and has 1,000 points or more, A2 and A3 are hidden. We do not ask for an ad when the reward has little use.

**Rules for I1**
1. Never after a parcel, a cabinet puzzle, a letter, a second-hand object or a board step.
2. Never in or after the tutorial. The first count of 20 minutes starts at the end of the tutorial.
3. Never on a replay, at the start of the game, at the end of the game, or when the player leaves a file early.
4. A watched A1, A2 or A3 also starts the 20 minutes again. So nobody sees two ads one after the other.
5. If the ad is not already loaded, there is no ad and no waiting.

**Why these sizes**
- A2 is about 10% of the file. It feels like a small tip.
- A3 is 20 and not 10. An ad for 10 points would be a bad deal for the player's time.
- The 5 a day for A2 is **new**. A normal player finishes 1–3 files a day and never meets the limit. It gives us a hard upper limit for ad points.

**What a "Remove ads" buyer gets**
1. No forced ad, ever. The game does not even load ads.
2. A1, A2 and A3 give the same reward at once, with the same limits.
3. So L2 and L3 are free for buyers. Skips still cost points or patience, because there was never an ad for a skip.
4. No extra points, no extra decoration, no extra story. The shop page says this in simple words.

### 5.1 Proof of the balance rule

| | Points | Calculation |
|---|---|---|
| One hour of play, normal | **600** | 60 × 10 |
| One hour of play, worst case: only cold files, no seals | **540** | 60 × 9.0 |
| Point ads on a normal 1-hour day (see 6b) | **about 64** | 445 in a week ÷ 7 |
| Point ads, highest possible on one day | **220** | 5 story cases × 40 + 20 |
| Point ads, realistic highest day: 5 house files | **120** | 5 × 20 + 20 |

- A normal day of ads gives about 11% of one hour of play (64 ÷ 600).
- Even the impossible day gives 220 ÷ 540 = 41% of the worst hour. And 5 story cases are more than 3 hours of play.
- **What about hint ads (A1)?** They give no points. They can only open a hint that the player needs now. A player cannot save them or turn them into decorations directly. But they do save points: up to 110 for a full answer. This helps a player who is stuck, and it is what the owner wants. The same help is free with patience.

---

## 6. Worked examples

All tables were calculated with a small script and checked again by adding the columns. Section 6.5 lists the checks.

### 6.1 (a) Normal player, first week, 1 hour a day, no optional ads

Assumptions: normal speed, a few hints, some seals. The "minutes" follow 10, section 1.2.

| Day | What is played | Minutes | Base points | Seals | **Income** |
|---|---|---|---|---|---|
| 1 | Tutorial, story case 1, board step, letter | 18 + 37 + 6 + 1 = 62 | 180 + 340 + 60 + 10 = 590 | 2 = 40 | **630** |
| 2 | Letter, 2 house files, 2 parcels, 2 cabinet | 1 + 36 + 12 + 8 = 57 | 10 + 340 + 120 + 80 = 550 | 1 = 20 | **570** |
| 3 | Letter, 3 house files, 1 parcel | 1 + 54 + 6 = 61 | 10 + 510 + 60 = 580 | 1 = 20 | **600** |
| 4 | Letter, 1 house file, 4 parcels, 4 cabinet | 1 + 18 + 24 + 16 = 59 | 10 + 170 + 240 + 160 = 580 | 1 = 20 | **600** |
| 5 | Letter, 2 house files, 2 parcels, 1 second-hand object, 2 cabinet | 1 + 36 + 12 + 4 + 8 = 61 | 10 + 340 + 120 + 40 + 80 = 590 | 1 = 20 | **610** |
| 6 | Letter, 2 house files, 1 odd file | 1 + 36 + 25 = 62 | 10 + 340 + 240 = 590 | 2 = 40 | **630** |
| 7 | Letter, 2 house files, 3 parcels, 1 cabinet | 1 + 36 + 18 + 4 = 59 | 10 + 340 + 180 + 40 = 570 | 1 = 20 | **590** |
| **Week** | 12 house files, 12 parcels, 9 cabinet, 1 story, 1 odd | **421** | **4,050** | **180** | **4,230** |

(The odd file comes after 10 finished house files. On day 6 the player has finished 2 + 3 + 1 + 2 + 2 = 10.)

| Day | Start | Income | Hints | Bought | **End** | Forced ads |
|---|---|---|---|---|---|---|
| 1 | 0 | +630 | −30 (one L2) | first small thing is a gift | **600** | 1 |
| 2 | 600 | +570 | 0 | −250 small thing | **920** | 2 |
| 3 | 920 | +600 | −110 (one full answer) | −600 second-hand object | **810** | 2 |
| 4 | 810 | +600 | −15 (L2, cabinet) | −800 lamp | **595** | 1 |
| 5 | 595 | +610 | 0 | saves | **1,205** | 2 |
| 6 | 1,205 | +630 | −60 (two L2) | saves | **1,775** | 2 |
| 7 | 1,775 | +590 | −30 (one L2) | −1,400 rug | **935** | 1 |
| **Week** | | **+4,230** | **−245** | **−3,050** | **935** | **11** |

**Result:** the player buys something on 4 of 7 days. Hints cost only 6% of the income. The wallpaper (3,000) is the goal for the next week. There are 11 forced ads in 7 days, about 1.6 a day. The number depends on the order of play.

### 6.2 (b) The same player watches every optional ad

The same play, the same hints. Every hint level is opened with an ad (A1), so hints cost no points.

| Day | Income from play | A2 (results) | A3 (letter) | **Points today** | Hint ads (A1) | All ads today | Balance if nothing is bought |
|---|---|---|---|---|---|---|---|
| 1 | 630 | 40 | 20 | **690** | 1 | 1 + 1 + 1 = 3 | 690 |
| 2 | 570 | 2 × 20 = 40 | 20 | **630** | 0 | 2 + 1 = 3 | 1,320 |
| 3 | 600 | 3 × 20 = 60 | 20 | **680** | 2 | 3 + 1 + 2 = 6 | 2,000 |
| 4 | 600 | 20 | 20 | **640** | 1 | 1 + 1 + 1 = 3 | 2,640 |
| 5 | 610 | 2 × 20 = 40 | 20 | **670** | 0 | 2 + 1 = 3 | 3,310 |
| 6 | 630 | 2 × 20 + 25 = 65 | 20 | **715** | 2 | 3 + 1 + 2 = 6 | 4,025 |
| 7 | 590 | 2 × 20 = 40 | 20 | **650** | 1 | 2 + 1 + 1 = 4 | 4,675 |
| **Week** | **4,230** | **305** | **140** | **4,675** | **7** | **28** | |

- With the same purchases (3,050) this player ends the week with 4,675 − 3,050 = **1,625**. The player in (a) has 935. The difference is **690** = 445 ad points + 245 points for hints.
- So 28 ads give about as much as **69 minutes of play**. Help, but not the main income.
- Forced ads this week: **0**. The player watched A2 after every file, so the 20 minutes always started again.
- A buyer of "Remove ads" gets exactly the same points as this player, with no ads.

### 6.3 (c) A struggling player

**Who:** needs 35% more time (10, section 1.3). Gets no seals. Watches no ads and buys nothing. Needs a full answer (L2 + L3) for **2 of 3 panes in every house file**, for 3 goals in the story case, for every parcel, and for every second cabinet puzzle.

**Way 1: pays first.** The player pays whenever there are enough points. If not, they wait for patience. The calculation is strict: the points of a file are counted only after the file.

| Day | Played (about 57 min) | Start | Income | Full answers needed | Paid | L3 opened by patience | **End** |
|---|---|---|---|---|---|---|---|
| 1 | Tutorial (+180), letter, first half of story case 1 | 180 | +160 | 1 | −110 | 0 | **230** |
| 2 | Letter, second half of the story, board step, 1 house file, 1 parcel | 230 | +490 | 5 | −495 | 0 | **225** |
| 3 | Letter, 2 house files, 1 parcel | 225 | +410 | 5 | −415 | 1 | **220** |
| 4 | Letter, 1 house file, 2 parcels, 3 cabinet | 220 | +420 | 5 | −385 | 0 | **255** |
| 5 | Letter, 2 house files, 1 parcel | 255 | +410 | 5 | −415 | 1 | **250** |
| 6 | Letter, 2 house files, 1 parcel | 250 | +410 | 5 | −415 | 1 | **245** |
| 7 | Letter, 1 house file, 2 parcels, 3 cabinet | 245 | +420 | 6 | −440 | 0 | **225** |
| **Week** | | | **+2,720** | **32** | **−2,675** | **3** | |

(180 + 2,720 − 2,675 = 225.) On day 1, the first half of the story gives 150 and the letter 10. The second half gives 190.

**How often do they wait?** 3 times in 32 answers, about once every two days. Each time, the L3 is free at the latest after 5 active minutes in a house file. These are minutes of play, not a closed door.

**The other ways to play the same week**

| Way | Points spent in the week | L3 by patience | Points at the end |
|---|---|---|---|
| 1. Pays first | 2,675 | 3 of 32 | 225 |
| 2. Lets L2 become free (2–4 min), pays only for L3 | 2,120 | **0 of 32** | 780 |
| 3. Never pays, always uses patience | 0 | 32 of 32 | 2,900 |

**An even harder case: "stuck everywhere".** This player needs a full answer for every pane, every puzzle, every parcel and the board. That is 63 answers in the week.

| Way | L3 by patience | Points at the end |
|---|---|---|
| 1. Pays first | 37 of 63 | 145 |
| 2. L2 free, pays for L3 | 22 of 63 | 220 |
| 3. Never pays | 63 of 63 | 2,900 |

**Answer to the question.** Yes, they can always continue without paying money and without an ad. The reason is not the points. The reason is rule E3: every goal has a clock that ends. In the worst case, an L3 is free after 5 active minutes (10 in story and cold files), or after 6 honest tries.

**Honest limits**
- "Stuck everywhere" uses patience for more than half of the answers in way 1. This will feel slow. The help for this player is a better L1 and easier files, not more points.
- A struggling player who also buys decorations will use patience more often. The catalogue should say: "After this you have 40 points left."

### 6.4 (d) The whole six months

Normal player, 1 hour a day, no optional ads, half of the seals. The contents of a chapter come from 10, section 2.3. The player pays 500 points for hints in each of the chapters 1–4, 750 in chapters 5–8, and 1,000 in chapters 9–12. One letter a day.

| Chapter | Ends on day | Income | Hints | New goods | **Points left if everything is bought** |
|---|---|---|---|---|---|
| 1 | 12 | 7,450 | 500 | 6,050 | 900 |
| 2 | 24 | 7,270 | 500 | 6,300 | 1,370 |
| 3 | 38 | 8,490 | 500 | 6,300 | 3,060 |
| 4 | 52 | 8,490 | 500 | 6,300 | 4,750 |
| 5 | 66 | 8,190 | 750 | 6,900 | 5,290 |
| 6 | 80 | 8,490 | 750 | 6,900 | 6,130 |
| 7 | 94 | 8,190 | 750 | 6,900 | 6,670 |
| 8 | 108 | 8,490 | 750 | 6,900 | 7,510 |
| 9 | 122 | 8,150 | 1,000 | 7,500 | 7,160 |
| 10 | 136 | 8,450 | 1,000 | 7,500 | 7,110 |
| 11 | 150 | 8,150 | 1,000 | 7,500 | 6,760 |
| 12 | 164 | 8,450 | 1,000 | 7,500 | 6,710 |
| **Total** | **164 days** | **98,260** | **9,000** | **82,550** | **6,710** |

98,260 − 9,000 − 82,550 = **6,710**. The total is 360 lower than in 2.5, because only 164 of the 200 letters have arrived.

*Example, chapter 1:* tutorial 180 + story 370 + 20 house files 3,600 + 2 odd files 500 + 25 parcels 1,500 + 27 cabinet puzzles 1,080 + second-hand object 40 + board 60 + 12 letters 120 = 7,450. Cold files per chapter: 0, 0, 4, 4, 3, 4, 3, 4, 3, 4, 3, 4 = 36. Cabinet puzzles: 27 in chapters 1–8 and 26 in chapters 9–12 = 320.

**When does a player own everything?**

| Player | Total income | Owns everything? |
|---|---|---|
| Normal, no optional ads | 98,260 | **Yes, about day 152 (week 22).** Chapter 12 opens on day 151. The player has 6,760 points and needs 7,500. The missing 740 are a bit more than one day. |
| Normal, watches every optional ad, or bought "Remove ads" | 98,260 + 10,240 | Yes, on day 151, when the last goods appear. At the end 25,950 points are left. |
| Never plays the cabinet | about 85,200 | 92% of it. The cabinet stays open, so the rest is possible later. |
| Struggling, way 3 (never pays) | 92,540 | Yes, near the end |
| Struggling, way 2 (L2 free, pays for L3) | 92,540 | About 29%. The rest went into hints. |
| Struggling, way 1 (pays first) | 92,540 | Almost nothing. All points become hints. |
| Only the 12 story cases | about 5,340 | No. Enough for several small things and second-hand objects, or one wallpaper. |

(Ads in six months: A2 = 240 × 20 + 36 × 30 + 24 × 25 + 12 × 40 = 6,960. A3 = 164 × 20 = 3,280. Together 10,240. And 6,710 + 9,000 + 10,240 = 25,950.)

**What this tells us**
1. **Points are never impossible.** Playing is enough. Ads are not needed.
2. **Points are rarely useless.** A normal player can buy each chapter's goods only near the end of that chapter in chapters 1–3. From chapter 4 there is a reserve of about 5,000–7,500, less than one chapter of income. It is a safety cushion for players who need more hints.
3. **The weak point:** a player who watches every ad, or a buyer, has too many points from about chapter 5. We accept this. The fix would be higher prices, and that would hurt everybody else.
4. The struggling player in way 1 gets almost no decorations. The hint window should show "Free soon" clearly, so that this player learns to use way 2.

### 6.5 Recheck

I did these checks for this version:
- Every row and every total in 6.1–6.4 was added again by script. The end balances fit: 4,230 − 245 − 3,050 = 935; 4,230 + 305 + 140 = 4,675; 180 + 2,720 − 2,675 = 225; 98,260 − 9,000 − 82,550 = 6,710.
- Section 2.5 gives 98,620 points in 9,862 minutes = 10.0 for one minute.
- The catalogue sum was counted by class: small 24 × 300 on average = 7,200; lamps 12 × 900 = 10,800; rugs 12 × 1,600 = 19,200; wallpapers 12 × 3,200 = 38,400; objects 12 × 600 = 7,200. Together 82,800. Minus the gift of 250 = 82,550.
- A six-month run with 1,036 needed answers (struggling) and 2,138 (stuck everywhere) never went below 0. When points were missing, the answer always came by patience. That part is true because of rule E3. The script did not measure how long it feels.

**Not checked:** the real play times, the real number of hints, and if people like the prices. Only play tests can tell.

---

## 7. When everything is bought

**The game says it honestly.** The catalogue shows: "You own everything here. Thank you for making this office a home. Points still open hints and new colours."

Two uses are left:
1. **Hints and skips**, as always.
2. **New colours: 100 points.** The player gives one owned decoration another colour set. Each decoration has 3 fixed colour sets (start value). The player sees the colour before paying. A colour that was bought stays owned. This opens when the catalogue is empty.

60 decorations × 2 extra colour sets × 100 = **12,000 points**, about 20 hours of play. The colours are made by code, so they need little new art. A normal player has 6,710 points left, enough for 67 colours.

After that, points have no new use except help. The game does not pretend anything else. We do not invent an endless shop, a rank or a "donation" that does nothing. A2 and A3 are then hidden (section 5).

---

## 8. Ad income: a rough calculation

**Warning. No real rate was verified. Every input below is a guess by the designer, without a source.** The table only shows how the calculation works. Do not use it to plan money. Real numbers can only come from our own AdMob account after release.

**For 1,000 people who play on one day**

| Input | Low (guess) | Middle (guess) | High (guess) |
|---|---|---|---|
| Forced ads for one player, one day | 0.5 | 1.0 | 1.5 |
| Optional ads for one player, one day | 0.5 | 1.5 | 3.0 |
| An ad is really available | 70% | 85% | 95% |
| Income for 1,000 forced ads | $1 | $3 | $6 |
| Income for 1,000 optional ads | $2 | $6 | $12 |

| Calculation | Low | Middle | High |
|---|---|---|---|
| Forced ads shown | 1,000 × 0.5 × 0.70 = 350 | 1,000 × 1.0 × 0.85 = 850 | 1,000 × 1.5 × 0.95 = 1,425 |
| Income from them | $0.35 | $2.55 | $8.55 |
| Optional ads shown | 1,000 × 0.5 × 0.70 = 350 | 1,000 × 1.5 × 0.85 = 1,275 | 1,000 × 3.0 × 0.95 = 2,850 |
| Income from them | $0.70 | $7.65 | $34.20 |
| **One day** | **$1.05** | **$10.20** | **$42.75** |
| **30 days** | **$31.50** | **$306** | **$1,282.50** |

**Why the forced ads are below the 1.6 of example (a):** many players play less than one hour a day (guess).

**"Remove ads".** Price $2.99 (08, section 5.1). Our part is about 85% before tax = about $2.54. If 0.5%, 1% or 2% of new players buy it (guess), 1,000 new players give about $13, $25 or $51, once. Buyers then see no ads, so the ad income becomes a little smaller.

**The honest view**
- The income depends mostly on **how many people play**, not on the number of ads.
- Our researcher estimated 1,000–10,000 installs in the first year for a new solo developer (`01_RESEARCH.md` B1, an estimate too). So 1,000 people **every day** is a high goal. With 50 people a day, the middle case is 10.20 ÷ 20 = about **$0.51 a day**.
- More ads would not change this much, and they would drive players away. Good reviews are worth more.

---

## 9. Fairness and cheating

The game has no server and no ranking. A cheater hurts nobody. So **we never punish an honest player to stop a cheater.** We only close the easy holes.

| Situation | Rule |
|---|---|
| **Letter: a normal new day** | A new letter comes when the phone's date is later than the last saved date. After several missed days, up to 3 letters wait. |
| **Clock moved forward** | The letters come early. We accept it. A letter pays 10 points for 1 minute, the same as any play. |
| **Clock moved back**, or a long flight | If the date is earlier than the saved date, the saved date becomes today. No letter comes now. The next one comes tomorrow. No message, no punishment. |
| **A2 and A3 limits** | They use the same date rule. An earlier date does not reset the count. |
| **After letter 200** | Old letters come back, marked as old, and pay the same 10 points. |
| **Offline** | Everything works: points, hints, patience, purchases with points. No ads appear, and their buttons are hidden. |
| **Airplane mode to avoid ads** | Possible. We accept it. The player then also has no ad rewards. |
| **Reinstall with cloud save** | Points, hints, goods and patience clocks come back. |
| **Reinstall without cloud save** | Progress is lost, because it was only on the phone. The game must say this in Settings (08, section 2.3). "Remove ads" comes back from Google Play. |
| **Replay of a finished file** | Pays nothing. Only a seal or a puzzle that was never earned before can still pay, once. |
| **Restart of an open file** | Cards, findings and panes that already paid do not pay again. Opened hints stay open. |
| **Two phones, both offline, both spend points** | The merge keeps everything that was bought and earned. If the sum is below 0, the balance becomes 0 and the debt is forgiven. |
| **Changed save file** | We do not fight this in 1.0. |
| **Refund of "Remove ads"** | Ads come back. Points, hints and goods that were already given stay. |
| **We change a price later** | The save keeps the price that was paid. Nobody pays more or gets a bill. |

**Why farming is impossible**
- Each source has a fixed id and pays once. All content together has a fixed end.
- Buying an answer never makes profit worth playing for: a parcel pays 60 and its full answer costs 55. A medium cabinet puzzle pays 40 and its answer costs 55.
- The only endless sources are the letter (10 a day) and the ads A3 (20 a day). Together 30 points a day.

---

## 10. Data for the engineer

All numbers are in JSON files that ship with the app. No number is written in Dart code. All amounts are whole numbers. This is a sketch, not final code.

| Table | Fields |
|---|---|
| `earn_file` | kind, total without seals, points for a card, finding, pane, puzzle, seal |
| `earn_small` | kind, difficulty (cabinet only), points |
| `hint_price` | price group (`file`, `small`), L2, L3, skip, kinds in each group |
| `patience` | time group (`long`, `short`), minutes L2, tries L2, minutes L3, tries L3, seconds until "not active", moves for one try, kinds in each group |
| `catalogue` | id, class, chapter, price, office place, colour sets, is a gift |
| `ads` | id, places, reward, limit per item, limit per day, hide rule |
| `forced_ad` (in the JSON: `ads`, `I1`) | allowed kinds, limit per file, minutes between ads |
| `letters` | points, number that can wait |
| `after_all` | price of a colour set, points above which A2 and A3 are hidden |

```json
{
  "economy_version": 1,
  "earn_file": {
    "tutorial": {"total": 180, "seals": []},
    "story": {"total": 340, "seals": ["sharp_eye", "clear_mind", "kind_heart"]},
    "house": {"total": 170, "seals": ["clear_mind"]},
    "cold":  {"total": 270, "seals": ["sharp_eye", "clear_mind", "kind_heart"]},
    "odd":   {"total": 240, "seals": ["clear_mind"]}
  },
  "earn_part": {"card": 2, "finding": 10, "pane": 20, "puzzle": 10, "seal": 20},
  "earn_small": {
    "parcel": 60, "cabinet_easy": 25, "cabinet_medium": 40, "cabinet_hard": 55,
    "second_hand": 40, "board_step": 60, "letter": 10
  },
  "hint_price": {
    "file":  {"l2": 30, "l3": 80, "skip": 100},
    "small": {"l2": 15, "l3": 40, "skip": 50},
    "kinds": {
      "file":  ["story", "cold", "odd", "house"],
      "small": ["parcel", "cabinet", "second_hand", "board_step"],
      "free":  ["tutorial"]
    }
  },
  "patience": {
    "long":  {"l2_min": 4, "l2_tries": 3, "l3_min": 10, "l3_tries": 6},
    "short": {"l2_min": 2, "l2_tries": 3, "l3_min": 5,  "l3_tries": 6},
    "active_timeout_s": 60,
    "moves_per_try": 10,
    "kinds": {
      "long":  ["story", "cold"],
      "short": ["house", "odd", "parcel", "cabinet", "second_hand", "board_step"],
      "free":  ["tutorial"]
    }
  },
  "letters": {"max_waiting": 3},
  "ads": {
    "A1": {"reward": "hint_level", "per_level": 1},
    "A2": {"story": 40, "cold": 30, "odd": 25, "house": 20, "per_file": 1, "per_day": 5},
    "A3": {"points": 20, "per_day": 1},
    "I1": {"kinds": ["story", "cold", "odd", "house"], "per_file": 1, "gap_active_min": 20}
  },
  "after_all": {"colour_set": 100, "hide_point_ads_above": 1000}
}
```

**No skip for two kinds.** The skip price of `small` is used only for `parcel` and `cabinet`. `second_hand` and `board_step` have no skip (section 4).

**Catalogue prices** are not in this file. They are in `catalogue.json`, one price for each thing. They follow section 3.2:

| Class | Chapters 1–4 | Chapters 5–8 | Chapters 9–12 |
|---|---|---|---|
| Small thing | 250 | 300 | 350 |
| Lamp | 800 | 900 | 1,000 |
| Rug or curtains | 1,400 | 1,600 | 1,800 |
| Wallpaper and floor | 3,000 | 3,200 | 3,400 |
| Second-hand object | 600 | 600 | 600 |

**The closing bonus** is not in this file. The studio tool calculates it for each case and writes it into the case file: total − 2 × cards − 10 × findings − 20 × panes − 10 × puzzles.

**What the save holds**

| Data | Form |
|---|---|
| Earned | For each finished file: its id and which parts, seals and puzzles have paid. For an open file: the list of paid parts. |
| Spent | A list of ids with the price paid: hint, skip, goods, colour set |
| Ad rewards | A2: one mark per file. A3: the date. Counters of today. |
| Patience | For each open goal: active seconds and different tries |
| Forced ad | Active seconds since the last full-screen ad |
| Letters | Last date, waiting letters, number of the next letter |

The balance is **calculated**: earned − spent + forgiven debt. It is not a single number that can break. Finished files are stored in a short form. This also solves the problem in 08 that the list of point records grows with 900 items.

---

## 11. Tests

### 11.1 Automatic checks (the build stops if one fails)

| # | Check |
|---|---|
| T1 | For every kind of content: normal points ÷ planned minutes is between 9.5 and 10.5. Without seals it is at least 9.0. |
| T2 | Every case file: the parts and the closing bonus add up exactly to the total of its kind. The closing bonus is above 0. |
| T3 | Story total without seals ≥ 3 full answers. House total ≥ 1 full answer. |
| T4 | **Nobody is locked out.** Simulated players at three levels (strong: no hints; normal; struggling: an L3 on most panes) and a fourth, "stuck everywhere", play all 12 chapters. **For every goal, L2, L3 and skip (where there is one) become free after a known, limited number of active minutes.** There is never a goal where a needed hint costs too much **and** has no patience clock that is running. |
| T5 | The test T4 also passes with 0 points from start to end, offline, and with random purchases. |
| T6 | The balance is never below 0 in 10,000 random orders of play, buying, restart and merge. |
| T7 | Highest point-ad day (220) ≤ half of the lowest hour of play (540). |
| T8 | A normal player without ads can buy the whole catalogue before the end of chapter 12, and at the end has between 0 and 10,000 points. |
| T9 | Playing a finished file again gives 0 points. The same id never pays twice, also after a merge of two saves. |
| T10 | Forced ad: never after a parcel, cabinet puzzle, letter, second-hand object, board step, tutorial or replay. Never before 20 active minutes. |
| T11 | "Remove ads": no ad is loaded or shown. A1, A2 and A3 give the reward at once, with the same limits. |
| T12 | A hint that is free is never charged. An opened hint is never charged again. |
| T13 | Clock tests: one day forward, one year forward, one day back, time zone change, 29 February. No crash, never more than 3 waiting letters, no lost points. |
| T14 | The list of ad places in the app is exactly A1, A2, A3, I1. |

*About T4:* before the clock ends, a player with 0 points must play on for some minutes. This is planned. The test proves that the time always ends.

### 11.2 Questions for real players

1. "What are points for?" (after the first day; they should name hints and the office)
2. "Did you ever feel that you had to watch an ad?" (goal: no)
3. "You had no points for a hint. What did you do?" (Do they see "Free soon"?)
4. "Was the time until the free hint too long, too short, or fine?" Ask separately for a parcel and a story case.
5. "Did you save a hint too long because you wanted a decoration?" If many say yes, hints are too expensive.
6. "Which content gives the most points?" (goal: they do not know)
7. "Is there something in the catalogue that you want now?" (after days 1, 7 and 14)
8. "How did the ad after the file feel?"

**What we measure in a test:** minutes for each kind of content, hints for each file, how each hint was opened (points, ad, patience), and the balance at the end of each day. In a paper or small test, we write this by hand. The game has no tracking server.

---

## 12. Changes and questions

### 12.1 `08_SERVICES.md`: exact changes

**All done** in 08, version 2. The table stays as a record. "Now" means version 1 of 08.

| # | Place | Now | Change to |
|---|---|---|---|
| 1 | 3.1 table | Placements A, B, C, D | Remove the table. Write: "The only list is in `07_ECONOMY.md` section 5: A1, A2, A3, I1." |
| 2 | 3.1, B "Doubles today's reward" | Daily double | **Removed.** Replaced by A3: fixed +20 points in the letter box, 1 a day. |
| 3 | 3.1, C "Office, Free points, 5 per day" | Free points button | **Removed.** Replaced by A2: results screen, 40 / 30 / 25 / 20 points, once per file, 5 a day. |
| 4 | 3.1, D | After each case's results | I1: only after story, cold, odd and house files. |
| 5 | 3.1 "last 10 minutes" | 10 minutes | **20 active minutes** since any full-screen ad, also a rewarded one |
| 6 | 3.1 order of the interstitial | "Continue" → ad → case menu | "Back to the office" → ad → office |
| 7 | 3.1 honest note | "6 cases, about 5 interstitials" | About 1.6 a day for a player with 1 hour a day (07, section 6.1) |
| 8 | 3.2 | "A, B and C ... A is unlimited" | A1, A2, A3 at once, same limits. Skips still cost points or patience. |
| 9 | 3.3 table | "Free backup hint (2 left today)", "No video right now" | No ad ready: the button is hidden. **No backup hint.** Remove "Airplane mode can give 2 free hints a day". |
| 10 | 3.3 table | Columns "Daily double" and "Free points" | Columns A1 and A2 / A3 |
| 11 | 2.3 save table | Point records with one id for each gain | The form in 07, section 10. Add: patience clocks, forced-ad minutes, letter date. Size must be calculated for 900+ items. |
| 12 | 2.3 "Daily reward date and count: the later date and higher count" | | Keep it, and add the rule for a clock that was moved back (07, section 9) |
| 13 | 5.3 shop text | "Reward buttons give your reward at once... Daily limits stay." | Keep. Add one line: "Puzzle skips still cost points, or are free after some tries." |
| 14 | 9 open questions | "points price of hints and skips, daily limits" | Answered here. Remove. |

### 12.2 `02_GAME_DESIGN.md`: exact changes

**All done** in 02, version 2.3. The table stays as a record.

| # | Place | Change |
|---|---|---|
| 1 | 9.5 and 11.1 | Point to 07 for the amounts. Say that achievements and handbook notes pay no points. |
| 2 | 10.2 | Add the prices: L2 30, L3 80 in files; 15 and 40 in small content |
| 3 | 10.3 table | Add **board steps** to the short group. Say that the first refusal in a pane counts as a try for patience. |
| 4 | 10.3 last point | "At least 3 Level 3 hints" → "at least 3 full answers (Level 2 and 3)". A house file: about 1.5. |
| 5 | 10.4 | Skip: 100 in files, 50 in parcels and cabinet puzzles |
| 6 | 10.5 | Add: the A1 button is hidden when the hint is already free |
| 7 | 11.3 | Add the classes and prices from 07, section 3.2. Add "new colours" after everything is bought. |
| 8 | 11.6 | The letter pays 10 points. Old letters pay the same. |
| 9 | 14.1 | Add: the first 20 minutes start at the end of the tutorial. Name second-hand objects and board steps in "Never". |
| 10 | 14.2 | A2: 40 / 30 / 25 / 20 points and **5 a day**. A3: 20 points. A2 and A3 are hidden when everything is bought and the balance is 1,000 or more. |
| 11 | 14.4 | "About 2 forced ads a day" → "about 1.6 in our example week". Remove the line about 10 minutes in `08` after `08` is changed. |

### 12.3 Questions for the owner

1. **20 minutes between full-screen ads.** This document uses it. It is still open in the inbox (question 12). My advice: yes.
2. **At most 5 point ads a day on the results screen.** This is new. My advice: yes. Almost nobody will reach it, and it keeps play more valuable than ads.
3. **When everything is bought, we stop offering point ads.** We lose a little income, but we are honest. My advice: yes.
4. **Income.** The calculation in section 8 is only guesses. With few players, ads earn very little. Is this clear and OK for you?

### 12.4 Questions for the director

1. A full answer with ads needs **two** ads: one for L2 and one for L3 (02, section 10.5). Players of other games complain about several ads for one hint. L2 is free after 2–4 minutes, so I kept the rule. Should we test one ad for both levels?
2. In a parcel (6 minutes) or a cabinet puzzle (4 minutes), 5 minutes until L3 is long. I kept the approved numbers. I propose to test 1½ and 3 minutes with real players.
3. Cabinet puzzles need an easy, medium or hard mark: 80 / 160 / 80. Can the puzzle generator deliver this split?
4. "New colours" needs 3 colour sets for each decoration. Is this possible in the art plan?
5. If the measured times are different from 10, section 1.2, who sets the totals again? I propose: the economy designer, after chapter 1 is tested.
