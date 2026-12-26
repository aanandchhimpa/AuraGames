# UI style

Version 1, 2026-12-27. Written by the Game Designer and UI Art Director.

**How to read this document**
- "02" is `02_GAME_DESIGN.md`, "03" is `03_ARCHITECTURE.md`, "07" is `07_ECONOMY.md`, "R7" is `research/R7_art_direction.md`.
- **px** means a pixel on a screen that is 1080 px high. 03 calls it a "stage pixel". All sizes here use it.
- This document decides. Where it gives a number, build that number. Numbers marked (SV) are start values that the owner's phone may change.
- **Proof picture:** `assets/art_test/ui_kit.png`, made by `art/ui_kit_test.py`. What is still weak in it is in section 11.
- No real person has used this UI yet.

---

## 1. The idea: the House-Call Case

**Nora carries a square wooden tool case from house to house. The whole UI is made from that case and from the doors she knocks on.** Things that you *press* are enamel signs and enamel discs, like the house numbers and street signs of Wrenfold: thick, domed, with a cream line and small brass screws. Things that *hold* something are red-brown leather with stitches and felt pockets. Things that you *read* are paper: index cards, letters and labels. Brass holds it all together. The game is about 48 front doors, so the door sign is our own sign.

**Four materials, four jobs.** A player learns this without a word:

| Material | It means | Used for |
|---|---|---|
| **Enamel** (teal, red, mustard) | "Press me" or "this is a name" | Buttons, name tags, titles, pickup banner |
| **Leather and felt** | "This holds things" | Tool pockets, inventory tray, popup frames, points counter |
| **Paper** | "Read me" | Cards, dialogue, letters, lists, settings pages |
| **Brass** | "This is important, or it is on" | Primary button, rims, corners, points, active state |

Never mix the jobs. Paper is never a button. Leather never carries a long text.

**The button shape is ours.** The four corners are *scooped inwards*, like an old enamel sign. No button in the game is a plain rounded rectangle.

**The world of the UI is bright.** Dark plum is a line colour, not a background. No black bars and no dark glass panels.

---

## 2. Colours

### 2.1 Tokens

Each material has three tones: light (top left), base, and shade (the side that we see below the face).

| Token | Light | Base | Shade | Use |
|---|---|---|---|---|
| `ink` | - | `#2B2140` | - | All outlines and all dark text. Never black. |
| `inkSoft` | - | `#5A3148` | - | Second text, thin lines on paper and brass |
| `paper` | `#FFF3DC` | `#F6E7C8` | `#E4CFB2` | Cards, dialogue, pages |
| `cream` | - | `#FFF3DC` | - | Text and lines on enamel and leather |
| `brass` | `#FFDD8A` | `#E3A93B` | `#A8692F` | Primary button, rims, points |
| `teal` | `#4B8794` | `#2E6673` | `#1D4350` | Secondary button, icon discs, name tags |
| `red` | `#D9604A` | `#B23A2B` | `#7A2438` | Goal ribbon, hint disc, popup titles |
| `leather` | `#8A4C48` | `#6B3947` | `#46284A` | Tray, tool pockets, popup frame |
| `felt` | `#8F7BB5` | `#65528F` | `#4A3B74` | Inside of pockets |
| `glow` | `#FFE09A` | `#FFC76B` | - | Active, selected, new |
| `stampRed` | - | `#A63327` | - | MATCH, Case closed |
| `stampBlue` | - | `#24406E` | - | CONFLICT |
| `off` | - | `#CDB9A8` | - | Disabled face |
| `shadow` | - | `#3E2F78` | - | All shadows, "multiply", 50–60% |
| `uv` | `#D29BFF` | `#9A5BE0` | `#5B3592` | **Only** the UV torch, UV cards and UV view |
| `mint` | - | `#A8FFE6` | - | **Only** ghosts. Never in a button, a tick or a glow. |

`red` is a little darker than the brick red of R7 (`#C94A32`). Cream text on the R7 red has only 4.2:1.

### 2.2 Contrast (computed with the WCAG formula)

| Text on surface | Ratio | Result |
|---|---|---|
| `ink` on paper light / base / shade | 13.7 / 12.3 / 10.0 | Pass |
| `inkSoft` on paper base | 8.7 | Pass |
| `ink` on brass base | 7.2 | Pass |
| `ink` on glow | 9.8 | Pass |
| `cream` on teal base | 5.9 | Pass |
| `cream` on teal, highest place where a letter starts | 5.1 | Pass |
| `cream` on red base | 5.4 | Pass |
| `cream` on red, highest place where a letter starts | 4.7 | Pass, close |
| `cream` on leather base | 8.3 | Pass |
| `cream` on felt base | 6.1 | Pass |
| Brass light `#FFDD8A` on teal base | 4.9 | Pass |
| `stampRed` / `stampBlue` / teal base on paper base | 5.5 / 8.5 / 5.3 | Pass |
| `inkSoft` on `off` (disabled) | 5.6 | Pass |
| `cream` on teal light or red light | 3.7 / 3.3 | **Fail. Never put text there.** |

**Rules**
1. The gloss of an enamel button ends at 26% of its height (a little lower in the middle). The letters start at 33%. So text never lies on gloss. With gloss behind it, teal would fall to 3.3:1.
2. `ink` on teal, red or leather is forbidden (below 3.4:1).
3. Body text is only `ink` or `inkSoft` on paper, or `cream` on leather, felt or enamel. It never lies directly on a room picture.
4. A colour is never the only sign. Active also has a frame and a lifted picture. Disabled also has a lock or a flat face.

---

## 3. Letters

### 3.1 The two fonts

| Job | Family | Cut | Why |
|---|---|---|---|
| **Display** | **Laila** (Indian Type Foundry) | Bold (700) | Soft, slightly swelling strokes, like letters painted on a sign. Warm, but adult. |
| **Body** | **Mukta** (Ek Type) | Medium (500), Bold (700) for card names | Large, open letters. Very clear at small sizes. |

- Both have Latin **and Devanagari**, so a Hindi version needs no new fonts. I checked this in the official Google Fonts data on 2026-12-26, and I looked at both in English and Hindi.
- **Official download:** `https://fonts.google.com/specimen/Laila` and `https://fonts.google.com/specimen/Mukta`.
- **Licence:** Google Fonts lists both as SIL Open Font Licence. **To verify at download:** open the `OFL.txt` in each package, and write name, link, date and licence into `assets/README.md`. Put the licence text on the credits page.
- Only three font files are in the app. The fonts are bundled. The app never loads a font from the internet.
- The capital I and the small l look alike in Mukta. A code in a puzzle never uses I, l, 1, O and 0 together.
- The proof picture uses system fonts as stand-ins.

### 3.2 Sizes

| Style | Font | Small | Normal | Large | Use |
|---|---|---|---|---|---|
| `hero` | Laila | 96 | 108 | 120 | Game title words, "Case closed" |
| `title` | Laila | 56 | 64 | 72 | Popup and page titles |
| `button` | Laila | 56 | 64 | 72 | Primary. The secondary button is 8 smaller. |
| `number` | Laila | 54 | 58 | 64 | Points, prices |
| `body` | Mukta 500 | **40** | **48** | **58** | Dialogue, papers, explanations |
| `label` | Mukta 700 | 40 | 44 | 52 | Card names, tabs, tags |

- **Nothing is smaller than 40 px**, also in the small setting. 40 px is about 14.5 dp on a modern phone and 13.3 dp on a cheap one.
- Line height: body 1.35, display 1.1. Hindi: body 1.5, because the letters are higher.
- At most 46 letters in a body line. Text is left-aligned. Only titles, buttons and card names are centred.
- Numbers are lining numbers (all the same height).
- No capital-letter sentences. Only the stamps MATCH and CONFLICT are in capitals.
- Display text has one copy of itself 3 px lower, at 60%: light on brass, dark on enamel. So it looks pressed in. Body text never has an effect.

**When text gets large, the thing that carries it grows. Text never shrinks to fit.** A button becomes wider, then the label may use two lines and the button becomes 60 px higher. A card uses its large size (4.6). A panel scrolls.

---

## 4. The component kit

### 4.1 How every solid thing is built

Seven layers, from the bottom to the top. This is one shared painter.

| # | Layer | Value |
|---|---|---|
| 1 | Soft shadow | Token `shadow`, moved 6 right and 14 down, blur 10, 60% |
| 2 | Side (lip) | The same shape, moved down by the lip height, in the shade tone, with outline |
| 3 | Face | Gradient from light (top) to base (50% and below) |
| 4 | Material detail | Enamel: gloss. Leather: specks and stitches. Paper: short fibres and one warm stain. Brass: nothing. |
| 5 | Lower-right edge | `shadow` tone, 20 wide, 30%, inside the shape |
| 6 | Upper-left edge | `#FFF1D2`, 7 wide, 45%, inside the shape |
| 7 | Outline | `ink`, 6 outside, 4–5 for inner parts, 3 for small lines. Round joins. |

**Nothing is ruler-straight.** Corners move by up to 1.5 px, and long edges bow by up to 2 px. The seed is fixed for each component, so the same button always looks the same. Paper may move by 3 px. Enamel plates are straight, because a machine made them.

**The states, for every pressable thing**

| State | What changes |
|---|---|
| Normal | As above |
| **Pressed** | The face moves down 11 px. Only 3 px of the lip stay. The soft shadow gets half as large. The face is 6% darker. |
| **Active / selected** | Brass frame 8 px with `ink` on both sides, glow around it (blur 16), the picture inside is lifted 10 px and 10% larger |
| **Disabled** | Face `off`, no gloss, no lip, no shadow, outline `inkSoft` 5 px, text `inkSoft`, and a small lock or a reason in words |
| **Focus** (keyboard, switch access) | A dashed cream line 6 px on an `ink` line 12 px, 8 px outside the shape |

A disabled button still answers a tap: it shakes by 4 px and says why. ("Two proofs are needed.")

### 4.2 Primary button (brass enamel sign)

| | |
|---|---|
| Size | 150 high (136 face + 14 lip). Width: text + 200, at least 340. |
| Corners | Scooped inwards, 20 deep |
| Inner line | `inkSoft`, 4 wide, 15 from the edge |
| Screws | Two, 18 wide, 38 from each side, in the middle of the height |
| Text | `button` style, `ink` |
| Icon | Optional, 80 wide, left of the text |
| Limit | **One primary button on a screen.** |

### 4.3 Secondary button (teal enamel sign)

The same shape, 130 high (116 face + 14 lip), at least 300 wide. Inner line and text in `cream`. The touch area is 150 high. Use it for "Not yet", "Back", "Restart". For a permanent action (Restart), the face is `red`.

A third kind does not exist. There are no text links. The privacy policy and credits are secondary buttons too.

### 4.4 Round icon button (enamel disc)

| | |
|---|---|
| Size | 144 wide, lip 12. Touch area 150 × 150. |
| Parts | Brass rim 14 wide with a light line, then a teal disc, then the icon at about 105 px |
| Colours | Teal for all. **Only the hint disc is red.** The dialogue "next" disc is brass and has no rim. |
| Close (X) | 100 wide with a **150 × 150 touch area**. It sits on the top right corner of a popup. |

### 4.5 Tool pocket (EMF, UV, radio, Memory glass)

| | |
|---|---|
| Size | 150 × 150, corner radius 24, lip 9 |
| Normal | Leather frame 17 wide, felt inside, the tool lies in it at about 105 px with a soft shadow |
| Active | Brass frame, bright cream-yellow inside, glow outside, tool lifted |
| Two tools in the hands | The pocket is cut in two halves by a brass line from top right to bottom left. Each half shows one tool. |
| New tool | A small brass star at the corner until the first tap |

- **Tool bag:** a disc with the wooden case. A tap opens a leather strip beside the column (186 wide, 530 high for 3 tools, 692 for 4). It has a small tongue that points to the disc.
- The strip opens at the height of the disc. A second tap, a chosen tool or a tap on the room closes it.
- The last used tool has its own pocket below the bag, as 02 section 13.2 says.

### 4.6 Clue card

An index card from a card box.

| | Table size | Large text | Journal, small | Opened |
|---|---|---|---|---|
| Size | 300 × 430 | 360 × 516 | 220 × 316 | 900 × 640, picture left, text right |
| Text | Name, 2 lines | Name, 2 lines | Name, 1–2 lines, `label` 40 | All facts, `body` |

**Front**
1. Paper with radius 14, and a second sheet 9 px below it, so the card looks thick.
2. One punched hole, 24 wide, at the top left.
3. A **coloured tab** (108 × 80) that stands out 32 px at the top right, with the round proof icon (54 wide) on it.
4. The picture: 252 × 208, with a 5 px line and a shadow inside, like a window cut into the card.
5. The name in `label`, centred, on two pale blue lines.

**Kinds.** Tab colour, icon **and** picture style are all different:

| Kind | Tab | Icon (02, 6.8) | Picture | Headline when opened |
|---|---|---|---|---|
| Thing or paper | Teal | Sheet | The object on teal | "Written:" for papers |
| Meter strip | Brass | Needle | Paper strip on plum | The feeling and its plain words |
| Light | UV violet | Ring with rays | Violet trace on deep violet | "Trace:" |
| Radio | Red | Wave with gaps | Wave on dark red | "The ghost believes:" |
| Memory glass | Cream | Empty frame | A pale past picture in a brass frame | "It was so:" |
| **Finding** | Two tabs, one for each source | Both icons | Two small pictures joined by a brass clip | The sentence |

**Back:** plum paper with a pattern of small lit windows, and a cream label: "Older view". It shows the old view of the card (02, 7.1).

**Marks:** pinned = a brass pin at the top middle. No more use = a folded corner at the bottom right. New = a glow line for the first view.

**Stamps** are ink pressed on paper, not stickers. Each is turned by 6–14°, has uneven ink, and lies on a thin cream patch so that it is readable on a picture.

| Stamp | Shape | Colour | Line of words below |
|---|---|---|---|
| **MATCH** | Rectangle, two closed rings | `stampRed` | "these fit together" |
| **CONFLICT** | **Rectangle that is broken in the middle, with a broken ring** | `stampBlue` | "these cannot both be true" |
| **Case closed** | Large circle with a small house | `stampRed` | The date |
| **Open** (hint) | Small rectangle | Teal | - |

### 4.7 Inventory tray

- A leather roll at the side: 182 wide, 684 high, with 4 brass corners.
- Each pocket has a 150 × 150 touch area and is 134 wide. **Four pockets are complete. 56 px of the fifth one show below**, with a small brass arrow. So everybody sees that the tray scrolls. If there are 4 items or fewer, the fifth pocket is closed by a leather flap.
- An item is about 110 px. It lies on felt with a soft shadow.
- Selected: brass frame, glow, item 10% larger and 12 px higher. The name shows on a small enamel plate beside the tray for 2 seconds.
- The tray scrolls by whole pockets. The brass arrow is also a button for one-tap players (touch area 150 × 72, the only exception to 5.3. The tray itself can be dragged anywhere.)

### 4.8 Dialogue box and name tag

- A paper sheet with a second sheet below: 1146 × 240, radius 18. With large text it is 300 high.
- It stands 34 px above the lower edge, between the columns. It covers the floor, never the middle of the room.
- **Portrait:** a brass oval, 236 × 256. It overlaps the left end of the paper. For letters and calls, it shows the object (a phone, an envelope).
- **Name tag:** a teal enamel door plate, 82 high, with two screws. It overlaps the top edge by 44.
- Text: `body`, at most 2 lines. Pale blue writing lines behind it.
- **Next:** brass disc, 136 wide, at the right end. A tap anywhere on the paper does the same.
- **Skip** and **History** are two small discs (100 wide, touch area 150) above the right end of the paper.
- **A ghost speaks in another way:** the paper has a torn lower edge, the name tag is felt instead of enamel, and the text begins with three dots. The mint light stays on the ghost itself.

### 4.9 Goal ribbon

- A red cloth ribbon with two folded ends, 860 wide and 100 high, 34 from the top, with a stitched line at the top and the bottom.
- Text: `body` bold in `cream`, one line, at most 38 letters. A longer goal uses a second line, and the ribbon is 150 high.
- It stays for 4 seconds. Then it rolls up into a small ribbon tab, 200 × 70 with a flag icon (touch area 200 × 150). A tap opens it again.

### 4.10 Hint: the bell

**The hint is a brass counter bell on a red disc.** You ring for help. It is the only red disc, so a stuck player finds it at once.

**A small paper label at its lower corner shows the price of the next level:** "Free", or the token with "30", or a clock face when free help is near.

**The hint window "Ring for help"** is a leather frame with a paper page (568 × 528) and a red title plate.

| Level | Marks | What the right side shows |
|---|---|---|
| Look | Eye | "Show what I can tap", teal button, always free |
| 1 Nudge | 1 bell | Teal stamp "Open", or a brass button "Free" |
| 2 Rule | 2 bells | Brass button with token and price |
| 3 Answer | 3 bells | The same. Before level 2 is open: disabled, lock and price |

- An opened level shows its text under the name. It stays open forever.
- Below the page: the balance, and the patience line. "Free soon. Keep trying." with a small bell that fills up.
- The prices come from 07 (30 and 80 in files, 15 and 40 in small content). In the tutorial, all three say "Free".
- The ad button (4.16) is below the price of the open level, never above it.
- With all four rows and the ad button, the page scrolls on small phones. The next useful row is always in view when it opens.

### 4.11 Points counter

- A leather label with scooped corners, 300 × 96, with a stitched line.
- **The token:** an eight-sided brass cloakroom token with one lit window. It is 76 wide in the counter and 60 in a button. It is a sign for "a window becomes warm", and it is not a coin, star or gem.
- It is always there in the office, catalogue, hint window and results. **In a room it only appears for 3 seconds when points change.** It then slides away.

### 4.12 Panels and popups

| | Popup | Full page (journal, settings, shop) |
|---|---|---|
| Outside | Leather frame 30 wide, stitched, radius 34 | Open book, folder or box on a wooden desk |
| Inside | One paper page, radius 14 | Paper pages with tabs |
| Title | Enamel plate, 96 high, across the top edge | The same |
| Behind it | The room gets 35% violet and a small blur. Never black. | The desk |
| Close | Disc on the top right corner. Tap outside. Android Back. | Back disc in the column |

At most one popup is open. A popup never opens another popup. It has at most 2 large buttons.

### 4.13 Tabs

- Tabs are **bookmarks made of cloth** that hang out of the book at the right side of the page: 210 × 110, with 40 px gaps between them.
- Each has an icon (70) and a word (`label`).
- The chosen tab is 40 px longer, has the paper colour and no line between tab and page. The others are teal, red, brass, leather and felt.
- The touch area is 210 × 150. Five tabs need 5 × 150 = 750 px.

### 4.14 Settings: switch and slider

- **Switch:** an old brass light switch. A plate, 190 × 110, with a lever that points **up for on** and down for off. The words "On" and "Off" stand on the plate. On: a small warm lamp beside it is lit.
- **Slider:** a brass ruler, 560 long and 30 high, with marks. The handle is a brass knob, 90 wide, touch area 150. A small bell or note shows the volume. The minus and plus discs at the ends do the same with taps.
- **Text size** is not a slider. It is three paper cards that show the same sentence in the three sizes. The player chooses the card.
- One setting has one row, 170 high: icon, words, switch. At most 4 rows show at once. No thin lines between the rows. Every second row is a pale paper strip.

### 4.15 Progress marks

| Mark | Form | States |
|---|---|---|
| **Lantern panes** | The brass case lantern with 1–3 glass windows. Small form: 90 × 120. | Closed: dark glass with a brass shutter. Open: clear glass with a question mark. Ready: a spark at the frame. Lit: warm light with the picture of the answer. |
| **Seals** | Wax seals, 150 wide, on a short ribbon | Earned: coloured wax with a deep picture. Not earned: only the round pressed mark in the paper, and how to earn it. Sharp Eye = eye, red. Clear Mind = flame, brass. Kind Heart = open hand, plum. |
| **Case progress** | House windows in a row | Dark or warm |
| **Beats** | Round holes punched in the strip | Filled or empty |

No percent bars and no round loading rings. A bar with a number is app language.

### 4.16 Ad button and "Remove ads" card

**Ad button (A1, A2, A3 in 07, section 5)**
- It must look like an **offer**, not like the way forward. So it is a **paper ticket** with a perforated left end: 620 × 130, lip 8. It is never brass, and it never glows, moves or counts down.
- Left end: a small film icon and the word "Ad". Middle: the exact text of 07, for example "Watch 1 ad: +20 points". Right end: the token with "+20".
- It stands **below** the normal button, with 40 px between them. The normal button is larger.
- No ad ready: the ticket is not there at all.
- After "Remove ads": the same place shows a teal button "Take 20 points".

**Remove-ads card (shop page)**
- A large cream enamel door sign, 1100 × 620, that says **"No ads, please"**, with a letter box below it.
- Three short lines with drawn ticks: no more ads between cases, hints and bonus points without ads, one payment forever.
- One line says what it does **not** do: "It adds no story and no extra points. The game is complete without it."
- One primary button with the price from the store. One secondary button "Restore".
- No old price, no percent sign, no timer, no "best value".

### 4.17 Toast and pickup banner

- **Toast** (small news: "Your progress was restored."): a paper strip with one torn end, 90 high, `body`, at the top under the goal ribbon. It stays 3 seconds, or 5 with large text. At most one is on the screen. It never covers a button, and it is never needed to go on.
- **New item banner:** a teal enamel plate, 880 × 104, in the lower middle. A round warm window (124) at the left end shows the item. Text: "New item:" in brass light, then the name in `title` 50. 2 seconds. Then the item flies from the window into the tray.
- **New card banner:** the same form, but the window shows the small card, the text is "New card:", and the card flies to the journal disc.

---

## 5. Layout

### 5.1 The room screen in numbers

| | 20:9 (2400) | 18:9 (2160) | 16:9 (1920) |
|---|---|---|---|
| Left column: from the screen edge | 48, plus the camera hole (90) | 48 | 20 |
| Right column: from the screen edge | 60 | 48 | 20 |
| Covers the free middle 1600 px | 0 | 0 | **10 px on each side** |

- On 16:9 the columns cover 10 px of the free middle on each side. This is allowed: the smallest hotspot is 150 px wide, so 140 px stay. **The column always wins the tap.**
- On 16:9, the tray uses its narrow form: no brass corners, 162 wide instead of 182. It then covers 16 px.
- A camera hole can be at the left or the right. Only the column on that side moves.
- 02, section 13.2 asked if the columns fit. **They fit:**

| Column | Sum | Used | Free |
|---|---|---|---|
| Left | 5 × 150 + 4 × 20 | 830 | 250 |
| Right | Settings 150 + 16 + tray 684 + 16 + hint 150 | 1016 | 64 |

- The left column begins at 60 and ends at 890. The lower 190 px stay empty, because the left palm rests there.
- The right column begins at 32 and ends at 1048. This is the tightest place in the game. It must be tested on a real phone.

### 5.2 Thumbs and palms

- In landscape, the thumbs reach the outer 500 px on each side, best between 350 and 950 px from the top. All main buttons are there.
- **The primary button is at the lower right**, never in the middle.
- The upper middle is only for reading.
- **No touch area is closer than 20 px to a side edge, and none is closer than 32 px to the top or bottom edge.** This protects against the palm and against the back gesture of Android. On phones with more space, use 48.
- Android's back gesture also starts at the side edges. The column buttons react to a tap only, never to a swipe. The tray scrolls only up and down.

### 5.3 Touch areas

- **Every touch area is at least 150 × 150 px.** On our cheap test phone 48 dp is 144 px. On the modern one it is 132 px. So 150 passes on both.
- At least 20 px lie between two buttons. The pockets of the tray may touch each other, but their visible parts have a gap of 16 px.
- Hotspots in rooms: at least 150 × 150 px, and in "Easy hands" 190 × 190.
- Something may look smaller than its touch area. It may never be the other way round.

### 5.4 Left-handed

- The setting swaps the two columns, the tool strip, the primary button (to the lower left) and the order of the two buttons in a popup.
- The room, the text, the icons and the direction of "next" are **not** mirrored.
- The close disc of a popup goes to the top left.

### 5.5 Tablets

On 4:3, the room lies in a paper frame. The columns stay at the edge of the picture. The free space above and below shows the leather of the case, not a black bar.

---

## 6. Motion, feedback and haptics

### 6.1 Times

| What | Time | Curve | How |
|---|---|---|---|
| Press down | 60 ms | easeOut | The face goes down 11 px |
| Release | 140 ms | easeOutBack | It comes back and goes 2 px too high |
| Popup opens | 240 ms | easeOutBack (small) | From 92% to 100%. The title plate drops in 60 ms later. |
| Popup closes | 140 ms | easeIn | To 96% and gone |
| Tool strip | 200 ms | easeOutCubic | Slides out of the tool bag |
| Page and tab change | 260 ms | easeInOut | The page turns |
| Card flip | 320 ms | easeInOut | It gets narrow, changes, gets wide. The shadow grows in the middle. |
| Card to the table | 220 ms | easeOutCubic | It lands with a small turn of 1–2° |
| Pickup | 180 + 2000 + 420 ms | easeOutBack, wait, easeInOut | Lift, banner, flight in a curve into the pocket. The pocket jumps once. |
| Finding stamp | 120 ms wait, 90 ms down, 200 ms rest | easeIn | The stamp falls from 160% to 100%. The card moves 6 px. Ink dots appear. |
| CONFLICT | the same, then 500 ms | | The table lamp flickers twice. Then the ghost reacts. |
| Pane lights | 900 ms | easeOut | Spark, small flame, then the light fills the glass. The room gets warmer. |
| Points count up | 600 ms at most | easeOut | Tokens drop into the counter |
| Goal ribbon | 350 ms | easeOutCubic | It unrolls from the middle |
| "No" (disabled, wrong use) | 200 ms | | Two small moves of 4 px to the sides |

- **The player never waits for an animation.** A tap during any motion ends it at once. Input is open again after 100 ms at the latest.
- At rest, only one thing on the screen may move by itself.
- The hint bell may glow once (02, 10.6). It never bounces, and it never shows a red number.

### 6.2 Calm mode

It removes: flicker, shaking, the overshoot of all curves, the lamp flicker at CONFLICT (the light gets slowly cooler and comes back instead), ink dots and flying tokens. Fades take twice as long. Cards change with a fade, not with a turn. If the phone itself has "remove animations" on, calm mode is on at the first start.

### 6.3 Haptics (can be turned off)

| Moment | Feeling |
|---|---|
| Button | Light tick |
| Item or card taken | Light tick |
| Lock wheel, dial, slider step | Selection tick |
| Stamp MATCH | Medium hit |
| Stamp CONFLICT | Two medium hits |
| Pane lights | Light, then medium |
| "No" | Nothing. We do not punish with a buzz. |

Haptics never carry a clue. Every press also has a short sound: enamel "tock", leather "thud", paper "swish".

---

## 7. Icons

**Rules**
1. Grid 128 × 128. The drawing fills 100–110. All are drawn by code, one function for each.
2. **They are small objects, not signs.** Two or three tones, light from the top left, and the same edge layers as in 4.1.
3. Outline `ink`, 6 px outside, 4–5 px inside. Round ends and joins. Corners 4–16.
4. One object for each icon. No letters inside, because of other languages.
5. Test: the icon is clear in one second at 64 px, in grey, by its outline alone.
6. No icon from a system set (Material, Cupertino). No thin-line icons.

| # | Icon | Drawn as |
|---|---|---|
| 1 | Journal | Red book with brass clasp and bookmark |
| 2 | Map | Folded paper plan with a dotted path |
| 3 | Tool bag | Square wooden case, two straps |
| 4 | EMF meter | Plum box, needle, two brass loops |
| 5 | UV torch | Violet torch |
| 6 | Spirit radio | Wooden radio with dial |
| 7 | Memory glass | Glass plate in a brass frame |
| 8 | Back | Thick bent arrow, cream |
| 9 | Next | Thick triangle, cream |
| 10 | Room arrow | Pointing brass hand plate, like an old way sign |
| 11 | Close | Thick cross, cream |
| 12 | Settings | Brass gear wheel |
| 13 | Hint | Counter bell |
| 14 | Look | Open eye |
| 15 | Points token | Eight-sided brass, lit window |
| 16 | Lantern | Brass case lantern |
| 17 | Light it | Flame |
| 18 | Table | Two cards under a lamp |
| 19 | Reset | Winding key with a turn arrow |
| 20 | How it works | Open handbook with a question mark shape |
| 21 | Skip | Two thick triangles through an open door |
| 22 | Lock | Padlock |
| 23 | Tick | Chalk tick on a wax stamp |
| 24 | Pin | Brass pin |
| 25 | People | Two silhouettes in a frame |
| 26 | Finding | Two cards with a clip |
| 27 | Handbook | Small green book |
| 28 | Kind: paper | Sheet |
| 29 | Kind: meter | Needle |
| 30 | Kind: light | Ring with rays |
| 31 | Kind: radio | Wave with gaps |
| 32 | Kind: Memory glass | Empty frame |
| 33 | Sound, music | Gramophone horn |
| 34 | Ad | Film strip |
| 35 | Letter | Envelope with seal |
| 36 | Goal | Small red flag |

---

## 8. Screen by screen

`[[ ]]` is the primary button. `[ ]` is a secondary button. `( )` is a disc. `{ }` is a pocket.

### 8.1 Title

```
+--------------------------------------------------------------------------+
|   night street, one warm window                                    (gear)|
|                                                                          |
|        GAME TITLE  (hero, enamel street sign on a bracket)               |
|        "small line below, on a paper label"                              |
|                                                                          |
|   Nora from behind, wooden case                 [[   Open the door   ]]  |
|   on her back                                                            |
+--------------------------------------------------------------------------+
```
One button. The first tap goes straight to the tutorial. Later it goes to the office. The text of the button is a start value, "Play" is the safe choice for the first test.

### 8.2 Office

```
+--------------------------------------------------------------------------+
|(gear)                                                      <token 1,240> |
|   town map    big board     window      case shelf      keepsakes        |
|                                                                          |
|   letter box        DESK: file  file  file            parcel table       |
|                                                                          |
|                                      paper label: "The Soup Prize, 12 min"|
|                                               [[     Continue        ]]  |
+--------------------------------------------------------------------------+
```
The room is the menu. No icon bar. Each thing has a small enamel sign with its name during the first visits. New things have a glow at the edge, never a red number.

### 8.3 Room with tools

```
+--------------------------------------------------------------------------+
|(journal)          ~~~ Find out who worked here ~~~               (gear)  |
|(map)                                                             +-----+ |
|(bag)<{EMF*}                                                      |{key}| |
|{last} {UV}  <-            THE ROOM                           ->  |{nte}| |
|(back) {radio}             free middle                            |{oil}| |
|                                                                  |{cup}| |
|                                                                  |  v  | |
|                                                                  +-----+ |
|  palm                                                            (bell)  |
+--------------------------------------------------------------------------+
```
In tool view the strip closes. The meter needle or the radio dial takes the lower middle, as a large leather and brass panel, 900 × 260.

### 8.4 Table

```
+--------------------------------------------------------------------------+
|(back)           lamp light on a wooden table                     (bell)  |
|            +--------+                  +--------+                        |
|  filters   | card 1 |                  | card 2 |      pinned cards      |
|  {paper}   |        |                  |        |      (up to 4)         |
|  {meter}   +--------+                  +--------+                        |
|  {light}        ( MATCH )        ( CONFLICT )                            |
|  {radio}   two brass hand stamps, 190 wide, different handles            |
|  card row: [card][card][card][card][card] ->                  (lantern)  |
+--------------------------------------------------------------------------+
```
The stamps are **things that stand on the table**, not flat buttons. MATCH has a round handle, CONFLICT has a split handle. They are grey-brown until two cards lie there. The card row shows small cards (220). It scrolls.

### 8.5 Lantern

```
+--------------------------------------------------------------------------+
|(back)  Who is the ghost?  (title plate)                          (bell)  |
|  +---------+    glass plates:                                            |
|  | LANTERN |    [ Alma ----chalk---- ]  [ Ambrose ]  [ Jory ]            |
|  | pane 1* |    "Your proofs leave open: Ambrose, Jory."                 |
|  | pane 2  |                                                             |
|  | pane 3  |      +--------+     +--------+     (needle)(sheet)          |
|  +---------+      | proof 1|     | proof 2|     two kinds needed         |
|                   +--------+     +--------+                              |
|                "crosses out: Alma"  "nobody yet"      [[  Light it  ]]   |
|  card row, small ->                                                      |
+--------------------------------------------------------------------------+
```
The answers are glass plates with a brass edge. The chalk line is white with a plum edge. The chosen plate has a brass frame. If the page is too full on 16:9 with large text, the card row becomes a drawer that opens with one tap.

### 8.6 Farewell

```
+--------------------------------------------------------------------------+
|                                                                          |
|                         ghost in the room                                |
|                      (no columns, no counter)                            |
|                                                                          |
|   +-- torn paper ------------------------------------------------+       |
|   | "...They all left at five. Nobody said goodbye..."           |       |
|   +--------------------------------------------------------------+       |
|      [card]    [card]    [card]    [card]                        (bell)  |
+--------------------------------------------------------------------------+
```
The quietest screen. Only the cards, the words and the bell. At the last gesture, everything except the room fades away.

### 8.7 Results

```
+--------------------------------------------------------------------------+
|  closed case file on the desk            findings ........ +60           |
|  +-----------------------+               panes ........... +90           |
|  |  THE QUIET CLERK      |               case ............ +100          |
|  |     (Case closed)     |               ---------------------           |
|  |  stamp, large         |               <token  +250>                   |
|  +-----------------------+                                               |
|  (Sharp Eye) (Clear Mind) (Kind Heart)   [[  Back to the office  ]]      |
|  keepsake: "Back in 5 minutes"           | Ad | Watch 1 ad: +40 points | |
+--------------------------------------------------------------------------+
```
The amounts are examples. The real ones come from 07. In the tutorial there is no ad ticket.

### 8.8 Catalogue and decorations

```
+--------------------------------------------------------------------------+
|(back)   open mail-order catalogue on the desk              <token 1,240> |
|  +-------------------------+-------------------------+  | Lamps    |     |
|  |  drawing   Green lamp   |  drawing   Old clock    |  | Rugs     |     |
|  |            [token 800]  |  "has a small mystery"  |  | Walls    |     |
|  |                         |            [token 600]  |  | Small    |     |
|  |  drawing   ...          |  drawing   ...          |  | Old things|    |
|  +-------------------------+-------------------------+                   |
|        ( < )     page 2     ( > )               [ See it in the room ]   |
+--------------------------------------------------------------------------+
```
Four things on two pages. No endless list. Pages turn. "Remove ads" has its own page (4.16). It is reached from Settings and from the last page of the catalogue.

### 8.9 Settings

```
+--------------------------------------------------------------------------+
|(back)     inside of the wooden case            | Sound    |              |
|   +-----------------------------------------+  | Text     |              |
|   |  Music        ----O--------             |  | Comfort  |              |
|   |  Sounds       --------O----             |  | Account  |              |
|   |  Vibration              |ON | lamp      |  | About    |              |
|   |  Calm mode              |OFF|           |                            |
|   +-----------------------------------------+                            |
+--------------------------------------------------------------------------+
```
At most 4 rows for each tab. A change shows its effect at once.

### 8.10 Hint window

```
              +=====[ Ring for help ]=====(X)
              |  eye    Look        [ Show ]  |
              |  bell   Nudge        (Open)   |
              |     "Something here is silent"|
              |  2 bells Rule     [[tok 30]]  |
              |     | Ad | Watch 1 ad: open.. |
              |  3 bells Answer    lock 80    |
              |  "Free soon. Keep trying."    |
              +===============================+
```
The window stands beside the bell and leaves the left half of the room free, so the player can still look at the problem.

---

## 9. "It looks like an app": 12 things that fail a review

A screen with **one** of these goes back.

1. A flat rectangle without a side, a shadow or a material.
2. A normal rounded rectangle as a button. Ours have scooped corners.
3. A system font, or text below 40 px.
4. A thin grey line, or a line that is not plum.
5. Pure white, pure black or neutral grey anywhere.
6. A list with equal rows, dividers and small arrows at the right end.
7. A bar with icons and words along the bottom, or a title bar along the top.
8. An icon from a system set, or a one-colour line icon.
9. A system switch, slider, spinner, dialog or snack bar.
10. A press without movement and without sound.
11. A big empty area with one centred text, or a grid with perfectly equal, perfectly straight cards.
12. A red number, a percent bar, a countdown, or a "NEW!" label.

**The test:** make the screen grey and 14 cm wide. Look for one second. Is it clear what is pressed, what is read and what holds things? Then cover the room picture. **Does the UI alone still say which game this is?**

---

## 10. Originality

**The closest rival is Ghost Case** (R3 and R7. We saw only store pictures and video frames, and we did not play it).

| | Ghost Case | Ours, on purpose |
|---|---|---|
| Inventory | A bottom row of about 15 small cream squares on a black frame | A leather roll at the side, 4 large felt pockets |
| Buttons | Small flat black circles with white icons | Thick teal enamel discs with a brass rim and small painted objects |
| Menu buttons | Thin cream rectangles | Enamel signs with scooped corners |
| Dialogue | Black boxes, white text | Paper with a portrait and a door plate |
| Hint | "?" under the gear at the top right | A counter bell on a red disc at the lower right, with its price |
| Goal | None seen | Cloth ribbon |
| Colours | Cream, brick red, dusty blue, black lines | Teal, brass, leather and plum lines |
| Detective | Brown hat, long coat | Nora: hair like a triangle, round glasses, scarf, wooden case |

**Risks that are left**
- Brass, leather and paper are common in mystery games. The enamel door sign, the bell and the lit-window token must carry our identity. If a screen has none of them, add one.
- Ghost Case also has cream paper and round buttons. A quick look could still connect them.
- The two linked rings of MATCH are a very general sign. They must not look like the logo of a payment card. Keep them thin, in one colour, and inside the stamp.
- A bell for hints may exist in other games. I did not search for this.

**To compare side by side before Gate 2** (a reviewer who did not draw the UI):
1. Our room screen next to three Ghost Case store pictures, at phone size.
2. Our dialogue next to Duck Detective and Adventure Escape Mysteries.
3. Our hint window and points token next to June's Journey and Adventure Escape Mysteries.
4. Our cards and stamps next to other deduction games with cards, after a search.
5. Question for each: "Could a player think that both are from the same studio?" The answer must be no.

---

## 11. The proof picture: what I saw

I looked at `ui_kit.png` in full size, at phone size (873 px wide) and in grey. I corrected it three times: portrait, pocket colours, bells, stamp, ribbon folds, overlaps, and the gloss behind the button text.

**It works:** it reads as game UI at once, and it belongs to the office picture. Buttons, pockets and papers are clearly different, also in grey. All words are readable at phone size.

**Still weak**
1. **Nora's portrait** looks younger than the adult of the story bible, and her eyes are too large. This matters because of the 13+ rule. It needs its own drawing task.
2. **The active tool** is clear in colour, but weak in grey. Lift the tool more and make the frame wider.
3. **The EMF meter is plum on violet felt.** It is the darkest pocket.
4. **The UV hand** looks like a glove. The real UV cards need better prints.
5. **The dialogue paper is plain** on the right side. A corner fold or a faint letter head would help.
6. **The fifth pocket** shows almost only the arrow. The item in it cannot be recognised.
7. The fonts are stand-ins. Laila and Mukta will change the widths.
8. The sheet shows many parts at once. No real screen is this full.
9. It was seen only on a PC. Size and feeling in the hand are not proven.

---

## 12. For the engineers

- One painter for each material: `EnamelPlate`, `EnamelDisc`, `LeatherPanel`, `PaperSheet`, `BrassPart`. All take a size, a colour set and a state.
- Each uses only paths, gradients, clips, blur and "multiply". All of this exists in Flutter's canvas.
- **Blur is slow.** Draw each part once into a picture (`ui.Picture` to image) for each size and state, and keep it. During a press only the position of the face changes.
- Icons are functions that draw into a 128 × 128 space.
- All colours, sizes and times are in one file, `ui/tokens.dart`. A test fails if `screens/` contains a colour code.
- Golden scenes: every component in every state, in three text sizes, plus a grey copy.
- A test computes the contrast of each text and surface pair in 2.2.
