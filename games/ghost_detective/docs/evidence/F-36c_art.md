# F-36c: character art polish (Nora's face, ghost form, hiding, checks, sprite size, bake speed)

Date: 2026-12-27. Made by the Artist agent. All art is drawn by Python code as SVG and rendered with headless Chrome, one at a time. Nothing was installed, downloaded or copied. No git command that changes anything was run.

Commands (from the game folder):
- `python art/bake/bake.py office` → exit code **0**, **58 of 58** checks pass (47 before; 11 new).
- `python art/sheets/characters.py` → the owner's sheet `art/out/sheets/characters.png` (2400 x 4602).
- `python art/bake/sprite_size.py` → the sprite size trial (not part of the bake).

## What changed and where

| Path | Change |
|---|---|
| `art/kit/people.py` | Nora redrawn below the eyes: scarf low at neck and collar, chin, mouth, short neck, coat collar. Six expressions (`EXPRESSIONS`): neutral, kind, thinking, surprised, worried, pleased. Mouth shapes in `_mouth`, closed "happy" eyes, thicker brows. |
| `art/kit/ghosts.py` | 7 px outer line, one more line round the whole figure, light-to-dark fills, tapered sleeves with elbow folds, hands with a thumb, sleeve garters, ink cuffs, bigger pale day book, darker waistcoat. New "at peace" look. New pose `hide` for Ambrose. `glow()`, `peace_light()` (shared light, no longer inside the ghost picture), `parts()` (head and body boxes for the check). |
| `art/kit/objects.py` | `coat_stand(..., shadows=True)`: can be painted alone without its shadows. |
| `art/office/office.py` | Sprites: `front_coat_stand` (cut from the room), `ghost_shy` (doorway, kept), `ghost_hide` (behind the coat stand), shared `ghost_glow` and `ghost_peace_light`. `ghost_parts()`. |
| `art/bake/bake.py` | Chrome runner waits only for its own Chrome (job object). Front layer cut from the base picture. Ghost sprites stored at 2/3 size, quality 80, no glow. `app_look` draws a ghost with `behind` under its front layer. New previews. Manifest layers carry `behind`, `cutFrom`, `shared`, `who`, `pose`, `anchor`. |
| `art/bake/check.py` | New: `check_ghost` (contrast), `check_front_cut`, `check_ghost_sizes`. |
| `art/bake/sprite_size.py` | New. The size trial. |
| `art/sheets/characters.py` | Sheet for six expressions, the hide pose, the baked hiding picture, and the unlabelled expression test. |
| `art/out/office/`, `art/out/sheets/` | Baked and rendered again. |

Pictures to look at: `art/out/sheets/characters.png`, `expression_test.png` (+ `expression_test_key.txt`), `sprite_size.png`; `art/out/office/preview/app_look.png`, `app_look_ghost_hide.png`, `ghost_ghost_shy_close.png`, `ghost_ghost_hide_close.png` (each: full size colour, grey, phone size colour, grey).

## 1. Nora's face

- The scarf now lies on the collar. Chin, mouth and about 20 px of neck show. A plum coat collar stands behind the neck.
- The portrait is a little closer (bust scale 1.0 instead of .86), so the face is about 24 px wide at phone size instead of 20.
- Each expression has one big sign that survives at 86 px:

| Expression | Sign |
|---|---|
| neutral | level brows, level closed mouth, head straight |
| kind | head tilted to her right, closed smile from cheek to cheek, rosy cheeks |
| thinking | eyes far to the side and up, one brow high, mouth pushed to that side, head tilted the other way |
| surprised | brows high, round eyes, mouth a dark "o", glasses slipped |
| worried | brows like a roof, mouth a bow turned down, head a little down |
| pleased | eyes closed in two arcs, open smile with a white row of teeth, chin up |

- Kept: triangle hair cut at the chin, round glasses, mustard scarf, pencil, wooden case (its corners beside the hair), plum coat. No mint.
- Adult: small lidded eyes in the middle of the head, long face, nose line, lower lip, chin, neck. At 1.5x and real size she reads as a grown woman.

**The unlabelled test.** `characters.py` draws the six at phone size in a random order without labels (colour and grey) and writes the key to a separate file. I looked first and wrote my answers, then read the key:
guessed pleased, worried, surprised, kind, neutral, thinking; key: pleased, worried, surprised, kind, neutral, thinking. **6 of 6.**
Honest limits of this test: I drew them, so I know the signs (for example that "thinking" tilts the head). Pleased, surprised and worried are certain at a glance, also in grey. Kind is clear by tilt and smile. **Neutral and thinking are the closest pair**: at 86 px the difference is the head tilt and where the eyes sit in the glasses; the mouth pushed to one side is about 3 px. A person who has not seen the large pictures could mix these two. It needs a test with real people on a phone.

Corrected in 3 rounds: the wooden case showed as a box round the neck (coat collar added, case lowered); mouth and brow lines too thin for phone size (thicker, darker lip colour); pencil tip cut by the oval (steeper).

**Still weak:** the case reads as a plain wooden band behind her shoulders, not clearly as a case. The coat is mostly covered by the scarf, so plum shows little. "Pleased" is a broad laugh, more "delighted" than "quietly proud". "Worried" is a strong cartoon frown, and its inner brow ends go under the fringe. The head turns but the neck does not, which is slightly stiff at tilt 7. `art/ui_kit_test.py` still draws the old portrait (not touched).

## 2. Ghost line weight and form

- Outer shapes: 5 x 1.42 = 7 px sea-green line (furniture: 6 px at scale .8 to 1). Small lines inside: x 1.3. Plus one 3 px line round the outside of the whole figure (the figure is drawn once more behind itself as a flat grown shape; SVG filter `feMorphology`).
- Form: every shape is filled light-to-dark from top left, with a stronger shade edge, as the furniture is.
- Sleeves: wide at the shoulder, narrow at the wrist, round elbow, one to three cloth folds in the bend (more when the bend is sharper), no ring at the joint.
- Hands: palm, a thumb on the body side, three finger lines.
- "Clerk" at phone size: white shirt sleeves against a darker waistcoat; broad dark sleeve garters with the sleeve puffing above them; dark ink cuffs (over-sleeves) on the forearms; a day book 22 % larger with a pale cover, dark spine and corners; bigger buttons and watch chain. The ink cuffs are my addition (the task offered them); 05 names collar, sleeve bands, spectacles, waistcoat, day book.
- Face unchanged in kind: small, sad, looks down and away. Not frightening.

What I saw (full size, 870 px, grey): he now sits in the room with the same weight as the furniture. At phone size I read: old thin man, spectacles, waistcoat over shirt sleeves with bands, holds a book. That is "office man of an older time"; "clerk" exactly still depends on the book.

**Still weak:** the figure is darker and more saturated than before (less "made of pale light"); the app's see-through and glow must bring that back. In the hug pose the two dark forearms cross the book and hide most of it. In `upset` the book under the arm is a large dark slab. The two test ghosts got the new line and hands but no new telling details. The baker's apron still fades to plain white below.

## 3. "At peace"

The figure stays mint, the line stays sea-green. Warm: (a) an amber rim round the whole figure, wide and bright at head and shoulders, thin lower down; (b) the small lit edges inside the shapes turn warm; (c) a warm light from above lies on head and shoulders; (d) a soft warm cone behind him (`peace_light`, a shared sprite for the app); (e) warm specks. Face: a small real smile, corners up, cheek lines under the eyes, eyes open.

Seen: clearly the same mint ghost, clearly warm at the edges, and happy. One round of correction (a soft-light layer made the head olive; removed). Weak: the smile is on the edge of a grin at full size.

## 4. Hiding behind furniture

**How it works.**
- `front_coat_stand` is a sprite of kind `front` with `cutFrom: 'coat_stand'`. Its **shape** comes from the coat stand painted alone without shadows; its **colour** is taken from the base picture itself. So it carries the room's light, and laid over the base it changes nothing (check: average change 0.20 of 255; 0.046 % of pixels above 24, limit 0.05 %: WebP noise at the edge).
- A ghost sprite may say `behind: 'front_coat_stand'`. The app draws: base and patches → glow of this ghost → this ghost → that front layer. `app_look` in the bake does exactly this.
- Baked: `ghost_shy` in the doorway (kept) and `ghost_hide`: Ambrose in the new pose `hide`, 40 % of the figure behind the coat stand. He peeps out past the striped scarf with one eye. Only one placement is shown at a time.
- Limit: nothing else may stand in front of the cut thing in the base picture (true for the coat stand).

**03_ARCHITECTURE.md, section 3.3, does not cover this.** Its order is: 5 light mood, 6 front object, 7 ghost "above the light mood, so it stays the brightest thing". A ghost behind a front object is not possible in that order. Two more gaps:
1. A front layer **cut from the base** must get the same light mood as the base, or it shows as a patch in "night" and "morning". In 3.3 the front object (6) is above the mood (5). So either the mood is applied to cut front layers as well, or the hiding ghost and its front layer are drawn below the mood (then the ghost is tinted too).
2. 3.3 says the ghost is "solid picture plus an edge mask". The bake still ships no edge mask.
Proposed text for 03 (not written, outside my limits): "A ghost placement may name a front layer in `behind`. It is then drawn directly under that layer. A front layer with `cutFrom` is a cut-out of the base picture and receives the light mood like the base."

## 5. Ghost contrast check

`check.py: check_ghost`. The room is compared as the app shows it **with** the ghost (90 % see-through, shared glow, lamp glow, vignette) and **without** it. All numbers are L*, which is the grey picture, so a pass is a pass without colour. For head and body (boxes from `ghosts.parts()`, only where the solid figure shows and is not behind a front layer):
- **mass** = | middle L* of the figure − middle L* of the room at the same pixels without the ghost |. **Rule: at least 12.**
- **edge** = | L* of the figure's outer 7 px (its line) − L* of the 12 px outside |. Printed for information.
- A part with less than 1500 px showing is listed, not tested; at least one part must be tested.

**Why 12 and why mass.** What I saw at full size, phone size and grey:

| Case | mass | edge | Seen |
|---|---|---|---|
| F-36b head, almost white face on the cream door glass | about 7 (estimated from its colours; that sprite is gone) | high | weak: an empty outline |
| New: hiding body in front of radio, sill and cabinet (first placement) | 9.8 | 7.5 | can be found, weak, lost in grey |
| New: doorway head on the door glass | 15.8 | 42.2 | clear |
| New: doorway body on the dark door | 16.2 | 18.1 | clear |

A strong line alone does not hold a figure at phone size (the line is 2.5 px there), and a figure with enough mass reads even where its line is near the ground. So the edge is not the rule. 12 lies between the weak cases (7, 10) and the clear ones (16). I first tried "mass ≥ 12 and edge ≥ 20"; it failed the clearly visible body on the dark door, so it was wrong, and I dropped the edge part.

**Where Ambrose failed and what was done.**
- F-36b: head in front of the bright door glass, about 7. Now 15.8: the face is a toned mint instead of near white and the head has a heavy line. Passes.
- Hiding, first placement (x 640, y 452): body 9.8, **fail**. Second (x 604, y 448): body 11.4, **fail**. Final (x 606, y 426): body **13.5**, head 38.4. I moved him so that the body stands in front of the curtain and less in front of the bright window sill. The art was not changed to pass.
- **Thin margin: hiding body 13.5.** Honestly, it is the weakest place: at phone size in grey the peeping head is what you find; the body is a pale shape beside the coat.

Final numbers: `ghost_shy` head 15.8, body 16.2. `ghost_hide` head 38.4, body 13.5.

## 6. Sprite size

`art/out/sheets/sprite_size.png`: Ambrose in the doorway, every trial laid on the baked office, full size above and phone size below. Looked at both.

| Trial | Stored px | KB | Seen |
|---|---|---|---|
| A glow baked in, full size, q88 (the F-36b way, new art) | 450 x 773 | 89.6 | reference |
| B no glow, full size, q88 | 265 x 530 | 26.2 | same as A |
| C no glow, full size, q80 | 265 x 530 | 22.3 | same |
| **D no glow, 2/3 size, q80 (chosen)** | 177 x 353 | **16.2** | same at full size; lines a hair softer when I look for it |
| E no glow, 1/2 size, q80 | 132 x 265 | 11.6 | a little soft at full size (eyes, buttons); same at phone size |
| F no glow, 2/3 size, q60 | 177 x 353 | 13.8 | same as D to my eye; saves little |
| G no glow, 1/3 size, q80 | 88 x 177 | 7.2 | clearly blurred at full size; still fine at phone size |

- The glow was the cost: 63 of 90 KB. It is now one shared sprite, `shared__ghost_glow.webp`, 5.7 KB, stored at 1/4 size; the app moves, scales and tints it. `shared__ghost_peace_light.webp` is 5.0 KB. Both once for the whole game.
- Cropping tight was already done; without the glow the crop is much smaller by itself.
- In the bake: ghost sprites are stored at 2/3 size, quality 80. `ghost_shy` 16.1 KB, `ghost_hide` 16.4 KB (was 89.0).

**Proposed budget: 25 KB for one ghost pose** (16 measured for thin Ambrose; a broad ghost with a long coat will be larger), **8 KB for each shared light sprite.** 13 ghosts x 4 pictures x 25 KB = 1.3 MB at most; about 0.85 MB at Ambrose's size. Both are checks in the bake now. If more is needed later: half size (E) costs little on a phone.
Not tested on a phone: how the app's scaling filter looks, and tablets, where full size matters more.

## 7. Bake speed

The runner counted every `chrome.exe` on the PC. Now each headless Chrome is started asleep, put into its own Windows **job object**, then woken; every helper it starts belongs to that job. The bake asks the job how many processes are alive and waits only for those. On a timeout it ends only that job. The owner's browser is never counted, waited for or stopped. Standard library only (`ctypes`).

Measured: 16 renders, waiting for helpers 0.8 s in all (longest 0.05 s). Bake 49.7 s for 16 renders (F-36b: 42.4 s for 13; one run took 172 s when the owner's Chrome was busy). Not tested: a run while the owner's Chrome opens tabs at that moment; by construction it cannot matter now. After the last run no headless Chrome and no `ghost_bake_chrome_` profile process was left (checked by command line).

## Check output of the last bake (new lines in full, old lines unchanged from F-36b)

```
PASS  front layer front_coat_stand lies exactly on the room: laid over the base: average change 0.20 of 255, largest 76, 0.046% of pixels change by more than 24 (limit 0.05%; the rest is WebP noise at the edges)
PASS  ghost ghost_shy: head can be seen: figure L* 73.7, room behind it L* 89.6, mass 15.8 (at least 12); its line L* 50.1, just outside L* 92.4, edge 42.2 (for information); 6156 px show; hidden: nothing
PASS  ghost ghost_shy: body can be seen: figure L* 64.9, room behind it L* 48.7, mass 16.2 (at least 12); its line L* 47.4, just outside L* 65.5, edge 18.1 (for information); 27929 px show; hidden: nothing
PASS  ghost ghost_shy: something of it shows: 2 of 2 parts large enough to test
PASS  ghost ghost_hide: head can be seen: figure L* 84.9, room behind it L* 46.6, mass 38.4 (at least 12); its line L* 53.7, just outside L* 56.6, edge 2.9 (for information); 3670 px show; hidden: 40% of the figure is behind front_coat_stand
PASS  ghost ghost_hide: body can be seen: figure L* 65.8, room behind it L* 52.3, mass 13.5 (at least 12); its line L* 66.4, just outside L* 50.7, edge 15.7 (for information); 14780 px show; hidden: 40% of the figure is behind front_coat_stand
PASS  ghost ghost_hide: something of it shows: 2 of 2 parts large enough to test
PASS  size of ghost sprite ghost_shy: 16.1 KB (proposed budget 25 KB for one pose)
PASS  size of ghost sprite ghost_hide: 16.4 KB (proposed budget 25 KB for one pose)
PASS  size of shared sprite ghost_glow: 5.7 KB (proposed budget 8 KB, once for the whole game)
PASS  size of shared sprite ghost_peace_light: 5.0 KB (proposed budget 8 KB, once for the whole game)
58 of 58 checks passed
```
Full text: `art/out/office/work/check_report.txt`. All shipped files 375.3 KB (was 389.7), with two more sprites than before. Base 257 KB, patches 21.3 KB. The thin margins of F-36b are unchanged (radio 20.2, painting 20.5, closed drawer 21.3, lamp off 21.8). The front coat stand is 31.4 KB.

## Open questions

1. Layer order for a hiding ghost and light mood on cut front layers (section 4): needs a decision and text in 03 section 3.3.
2. Is the ghost rule "mass at least 12 L*" accepted? It is my choice from four looked-at cases in one room.
3. Is 25 KB for a ghost pose and 8 KB for a shared light accepted as the budget (03 section 8.3 names none)?
4. Ink cuffs on Ambrose are an addition to 05. Keep them?
5. "Pleased" is a laugh. Does the dialogue want a quieter "proud" as well?
6. Sprite ids: `ghost_shy` and `ghost_hide` now; `upset` and `peace` are drawn on the sheet but not baked into the office.
7. Manifest: layers have new keys (`behind`, `cutFrom`, `shared`, `who`, `pose`, `anchor`) and two files named `shared__*.webp`. 03 section 5.5 does not know them.
8. Everything was judged on a PC screen by the one who drew it. The expression test and the ghost contrast need real people and a real phone.
