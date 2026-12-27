# F-36: art bake, proven on the office room

Date: 2026-12-27. Made by the Artist agent. Command: `python art/bake/bake.py office` (run from the game folder).

## What exists

| Path | What it is |
|---|---|
| `art/kit/` | Shared library, standard library only: `palette.py`, `draw.py` (writer, gradients, outline, grain, shadows, `reseed`/`part`), `shell.py` (wall, floor, rug), `objects.py` (furniture and things, with states), `light.py` |
| `art/office/office.py` | The office as data (`ROOM`, `PATCHES`, `TAPS`, `SPRITES`, `MOODS`) and `paint(layer, on)` |
| `art/bake/bake.py` | One command: SVG, Chrome, cut patches, masks, WebP, `manifest.json`, proof pictures, checks |
| `art/bake/check.py` | The checks. The bake ends with exit code 1 if one fails |
| `art/out/office/` | Result: 19 WebP files + `manifest.json`; `work/` (every SVG and PNG, `check_report.txt`, `bake_report.json`); `preview/` (pictures for people) |

All 5 patches, the 8 tappable things and the mood numbers are **invented for this test**. The real office is task V-08.

## Measured numbers

| What | Value |
|---|---|
| Bake time for the room (12 Chrome renders, cut, WebP, manifest) | **23.4 / 26.4 / 38.7 s** in three runs. Chrome is 20-34 s of it (0.9-4.5 s for each render). The proof pictures and checks add 12-18 s. |
| First runs, before a fix | 62 s and 56 s: WebP "method 6" with a see-through channel needed 14 s for two sprites. Now method 4 for those. |
| Base picture | **256.9 KB** at quality 88 (budget 400 KB). At quality 80: 184.1 KB. At 94: 367.0 KB. |
| 5 state patches | 6.7 / 6.4 / 3.9 / 3.0 / 1.4 KB = **21.3 KB together** (budget 6 x 25 = 150 KB for a room) |
| Other layers | chair in front 19.6 KB, ghost 46.5 KB, lamp glow 2.5 KB, 10 masks 2.1 KB together |
| Everything of this room | 348.9 KB |
| Chrome programs at one time | **1** (12 runs, one after the other). One headless Chrome is **8 processes** (1 main, 1 crash handler, 2 helpers, 4 renderers), about 340 MB; measured once by its own profile folder. The bake itself counts all `chrome.exe` on the PC: 11 more than before the bake at the highest moment (the owner's own Chrome was open with 8 processes, so this number is not exact). After every bake: 0 left. |
| Same result every time | Yes. Two bakes gave a byte-identical `manifest.json` (all hashes equal). Three renders of `base.svg` gave the same PNG hash. |
| Time to write the room | **A guess, not measured:** about 1 hour of agent work for this room, because all objects came from the art test: layout as data, 4 objects got a second state, one ghost. A new room that needs 5-8 new objects: my guess is 3-5 hours. The kit and the bake (one-time work) were the larger part of this task. |

## Check output of the last bake

```
ROOM r_office_a  (WebP quality 88)

CHECKS
PASS  patches do not overlap: 10 pairs tested, overlapping: none
PASS  patches inside the room: outside: none. drawer_open 1392,673 251x204; lamp_off 1051,397 198x132; key_taken 1488,184 96x195; letter_taken 1778,929 215x115; box_open 1273,437 244x221
PASS  patches line up to the pixel: 0 pixels differ from the full painting (largest difference 0 of 255)
PASS  no visible patch edge after WebP: average error at the patch edges 1.91, elsewhere 2.12 (of 255); whole picture: average 2.11, largest 87
PASS  brightness of the base picture: average L* 60.0 (allowed 50-70; normal rooms 55-70, evening at least 50)
PASS  dark share of the base picture: 0.00% of pixels below L* 15 without outline-coloured pixels (limit 5%); with outlines 0.16%
PASS  brightness of the room with glow, ghost and vignette (as the app shows it): average L* 60.4 (allowed 50-70; normal rooms 55-70, evening at least 50)
PASS  dark share of the room with glow, ghost and vignette (as the app shows it): 0.00% of pixels below L* 15 without outline-coloured pixels (limit 5%); with outlines 0.14%
PASS  hotspot count: 8 (limit 8)
PASS  size of painting: visible 288x203 (long side at least 100), tap area 288x203 (at least 150), easy 288x203
PASS  contrast of painting: at its edge: thing L* 43.0, behind it L* 63.5, difference 20.5 (at least 20). Plain averages: 55.2 and 58.6
PASS  painting in the middle 1600: tap area x 1056..1344 (allowed 400..2000)
PASS  size of key: visible 71x152 (long side at least 100), tap area 150x152 (at least 150), easy 190x190
PASS  contrast of key: at its edge: thing L* 70.9, behind it L* 37.6, difference 33.4 (at least 20). Plain averages: 51.3 and 40.1
PASS  key in the middle 1600: tap area x 1456..1606 (allowed 400..2000)
PASS  size of lamp: visible 186x246 (long side at least 100), tap area 186x246 (at least 150), easy 190x246
FAIL  contrast of lamp: at its edge: thing L* 76.3, behind it L* 72.6, difference 3.7 (at least 20). Plain averages: 69.4 and 65.3
PASS  lamp in the middle 1600: tap area x 1057..1243 (allowed 400..2000)
PASS  size of red_box: visible 194x156 (long side at least 100), tap area 194x156 (at least 150), easy 194x190
PASS  contrast of red_box: at its edge: thing L* 50.0, behind it L* 74.3, difference 24.3 (at least 20). Plain averages: 48.7 and 63.3
PASS  red_box in the middle 1600: tap area x 1281..1475 (allowed 400..2000)
PASS  size of red_box__box_open: visible 185x204 (long side at least 100), tap area 185x204 (at least 150), easy 190x204
PASS  contrast of red_box__box_open: at its edge: thing L* 45.7, behind it L* 73.6, difference 27.9 (at least 20). Plain averages: 46.4 and 64.1
PASS  red_box__box_open in the middle 1600: tap area x 1285..1470 (allowed 400..2000)
PASS  size of framed_photo: visible 132x162 (long side at least 100), tap area 150x162 (at least 150), easy 190x190
PASS  contrast of framed_photo: at its edge: thing L* 41.2, behind it L* 75.7, difference 34.5 (at least 20). Plain averages: 53.5 and 60.7
PASS  framed_photo in the middle 1600: tap area x 1515..1665 (allowed 400..2000)
PASS  size of desk_drawer: visible 214x154 (long side at least 100), tap area 214x154 (at least 150), easy 214x190
PASS  contrast of desk_drawer: at its edge: thing L* 64.9, behind it L* 43.6, difference 21.3 (at least 20). Plain averages: 54.8 and 40.0
PASS  desk_drawer in the middle 1600: tap area x 1411..1625 (allowed 400..2000)
PASS  size of desk_drawer__drawer_open: visible 235x165 (long side at least 100), tap area 235x165 (at least 150), easy 235x190
FAIL  contrast of desk_drawer__drawer_open: at its edge: thing L* 57.5, behind it L* 43.3, difference 14.2 (at least 20). Plain averages: 53.9 and 38.7
PASS  desk_drawer__drawer_open in the middle 1600: tap area x 1400..1635 (allowed 400..2000)
PASS  size of radio: visible 204x158 (long side at least 100), tap area 204x158 (at least 150), easy 204x190
PASS  contrast of radio: at its edge: thing L* 36.3, behind it L* 56.6, difference 20.2 (at least 20). Plain averages: 45.6 and 56.6
PASS  radio in the middle 1600: tap area x 698..902 (allowed 400..2000)
PASS  size of letter: visible 186x82 (long side at least 100), tap area 186x150 (at least 150), easy 190x190
PASS  contrast of letter: at its edge: thing L* 94.0, behind it L* 66.7, difference 27.4 (at least 20). Plain averages: 72.7 and 63.8
PASS  letter in the middle 1600: tap area x 1786..1972 (allowed 400..2000)
PASS  important things free of UI on 20:9: columns x 48..288 and 2158..2340; hits: none
PASS  important things free of UI on 18:9: columns x 168..318 and 2050..2232; hits: none
PASS  important things free of UI on 16:9: columns x 260..410 and 1984..2146; hits: none
PASS  size of the base picture: 257 KB (budget 400 KB)
PASS  size of all patches of the room: 5 patches, 21.3 KB together (budget 6 x 25 = 150 KB); largest 6.7 KB; above 25 KB each: none
42 of 44 checks passed, 2 FAILED

FILES
  r_office_a.webp                                256.9 KB
  r_office_a__box_open.webp                        6.4 KB
  r_office_a__drawer_open.webp                     6.7 KB
  r_office_a__front_chair.webp                    19.6 KB
  r_office_a__ghost_shy.webp                      46.5 KB
  r_office_a__glow_lamp.webp                       2.5 KB
  r_office_a__key_taken.webp                       1.4 KB
  r_office_a__lamp_off.webp                        3.9 KB
  r_office_a__letter_taken.webp                    3.0 KB
  r_office_a__mask_desk_drawer.webp                0.1 KB
  r_office_a__mask_desk_drawer__drawer_open.webp     0.2 KB
  r_office_a__mask_framed_photo.webp               0.1 KB
  r_office_a__mask_key.webp                        0.3 KB
  r_office_a__mask_lamp.webp                       0.4 KB
  r_office_a__mask_letter.webp                     0.2 KB
  r_office_a__mask_painting.webp                   0.2 KB
  r_office_a__mask_radio.webp                      0.2 KB
  r_office_a__mask_red_box.webp                    0.2 KB
  r_office_a__mask_red_box__box_open.webp          0.2 KB
  all shipped files                              348.9 KB

TIME
  bake (SVG + Chrome + cut + WebP + manifest): 38.7 s
    write 12 SVGs 0.4 s, Chrome 33.5 s for 12 renders (each 1.1-4.5 s), cut and save 4.7 s (patches 2.4, masks 1.0, sprites 0.6, proof 0.6, manifest 0.1)
  previews 8.5 s, checks 6.0 s (not part of the bake time)

CHROME
  one Chrome program at a time (12 runs, one after the other)
  chrome.exe processes before the bake: 8 (not ours)
  most chrome.exe processes of ours at one moment: 11 (one headless Chrome = main process + its helpers)
  processes of ours left after the bake: 0
```

**2 checks fail (reported as failures):**
1. `contrast of lamp`: 3.7 L* (needs 20). A lit cream shade in front of a light teal wall. It is separated by colour and by the plum line, not by brightness. In the grey picture it is still easy to see. Not solved.
2. `contrast of desk_drawer__drawer_open`: 14.2 L* (needs 20). The closed drawer passes (21.3) since its front is honey wood. The open one is measured against its own white papers and dark hole.

How contrast is measured (my choice; R7 only says "differs by at least 20 L*"): middle L* of the outer 20 px of the thing against the middle L* of the 20 px outside it, outline pixels left out. The plain averages are printed too. With plain averages almost every thing fails, because one average mixes frame, picture and outline.

## Pictures (all under `art/out/office/`)

- Base, full size: `preview/base.png`. Phone width: `preview/base_870.png`. Grey: `preview/base_grey_870.png`
- As the app would show it (chair in front, ghost, lamp glow, soft corner shade): `preview/app_look.png`, `preview/app_look_870.png`, `preview/app_look_grey_870.png`
- Each state: `preview/state_<patch>.png`, `preview/state_<patch>_870.png`, `preview/patch_<patch>_before_after.png`
- All patches applied: `preview/all_patches_on.png`, `preview/all_patches_on_870.png`, `preview/app_look_all_patches_on_870.png`. Difference to a full painting of the same state: `preview/all_patches_on_difference.png` (black = 0 pixels differ)
- 16:9 phone with UI columns, tap areas (yellow) and patch rectangles (red): `preview/zones_16x9.png`
- Raw renders: `work/*.png`, `work/*.svg`

## What I saw

Looked at full size and at 870 px. It reads as a finished game room, not as a diagram: the same place as the test room, calmer.
Changed against the test room: clock, EMF meter, UV torch, mug, cat, file stack, hat box, jar and mouse hole are gone; the red box is smaller, darker and stands beside the lamp as one focus; cabinet top (y 686) and desk top (y 644) no longer make one band; the door moved from x 2070 to 1834 (inside the middle 1600); no baked glow or vignette; the ghost is a solid sprite and is clear at phone size.

Still weak:
- Without the app's glow layer the base alone is a little flat round the lamp.
- The ghost looks friendly but close to a toy (round body, bow-like collar). It needs a real design with a shape idea (R7 section 5). Its three poses and edge mask are not made.
- The chair in front covers the middle drawer and its top touches the line of the desk top.
- On 16:9 the plant and most of the bookshelf are under the left column (decoration only).
- The two failed contrast checks above.

## Departures from 03 and open questions

1. **Manifest form.** 03 names `manifest.json` with hashes (2.1) and the `RoomPicture` class (5.5), but gives no JSON form for the art folder. I wrote one file with `roomPicture` (fields of 5.5), `layers`, `hotspotShapes`, `files` (bytes + sha256). `Patch` has `w` and `h` in addition to `x`, `y`.
2. **Folders and names.** 03 8.1 has `rooms/`, `patches/`, `ghosts/` under `app/assets/art/`. The task said `art/out/office/`, so all files are flat there: `r_office_a.webp`, `r_office_a__<patch>.webp`, `r_office_a__mask_<thing>.webp`. Sorting into the 03 folders is open.
3. **Is `art/out/` committed?** 03 does not say (04 only says "writes to `art/out/` until F-24"). Not decided. Today `.gitignore` ignores neither `art/out/` nor `__pycache__/` (the bake writes no bytecode, so no `__pycache__` appears). `work/` has 20 MB of PNG.
4. **Masks.** 03 says "hint outline from the object picture or a patch mask" and tap areas are rectangles. I export a lossless mask for each tappable thing (two when its shape changes) plus `tapArea` (at least 150) and `tapAreaEasy` (at least 190).
5. **Glow.** 03 3.3 gives light moods as numbers; R7 4.6 wants a glow sprite. I ship the half-size glow sprite and also invented mood numbers.
6. **Ghost and front object** are not part of F-36's text; made as sprites because 03 puts them on their own layers (6 and 7).
7. **"3 states"** in F-36: read as base plus state patches; there are 5.
8. **Column places** in `check.py` are my reading of 09 5.1; the 16:9 tray (162 wide) is taken as x 1984..2146.
9. **numpy** is used by the bake (it is installed; nothing was installed). The SVG part is standard library only.
10. Patch `group`: patches of one group may overlap (they replace each other). 03 only says "two patches that can be on together".
