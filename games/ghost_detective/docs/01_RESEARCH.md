# Research

## Part A: Owner's research (Gemini, Dec 2026) — NOT YET VERIFIED
Source: an audit of 18 Google Play listings (hidden-object, casual mystery, escape, ghost-hunting).
Ratings and review claims below must be re-checked on Google Play before they are relied on.
It has no install numbers.

### Market picture
- Big live-ops hidden-object games (June's Journey, Seekers Notes, Criminal Case, Sherlock, Hidden City,
  Manor Matters) rate 4.3–4.7 but long-time players are leaving.
- Small studios with no energy timers and no forced ads rate highest
  (Dark Dome "Ghost Case" 4.6, Techyonic "An Elmwood Trail" 4.8, Haiku "Adventure Escape Mysteries" 4.5+).
- Mobile ghost-hunting games are weak: "Ghost Hunters" 3.9, "Ghost Hunter: Exorcist Horror" 3.2,
  "Hidden Objects: Ghost Park" 4.2.

### What players complain about
1. Energy timers: long waits for seconds of play, and costs that rise as you progress.
2. Bait-and-switch: forced Match-3 levels inside a hidden-object or mystery game.
3. Home screens full of side events and limited-time pressure.
4. Visible AI-generated art and cutscenes.
5. Rigged drop rates, and paid hints that say nothing useful.
6. Ads: timed forced ads in the middle of play, chains of ads, an ad playing after tapping "no",
   long ads for a small reward, rewards that only come from ads.
7. Dark "flashlight" scenes and tiny cluttered objects that strain the eyes.
8. Buttons and side panels placed where they get tapped by accident.
9. No sign of which rooms are finished, so players wander and pixel-hunt.
10. Lost inventory, softlocks late in a case, broken first screen with no clear Play button.
11. Mini-games that cannot be skipped (sliding tiles, tilt controls).

### What players ask for
- One fair one-time purchase to remove ads.
- A map that marks rooms as cleared or "clues remaining", and a journal with the current goal.
- Free or earnable puzzle skips after a few failed tries.
- Relaxed mode without timers; bright, readable scenes.
- Ghost hunting: hold two tools, keep unused gear, real reward per solved case, cloud save without Facebook.
- Bonus stories that are earned by playing.

### Direction chosen from this (26 Dec 2026)
A 2D illustrated ghost detective game with self-contained cases, evidence tools (EMF, UV, spirit radio),
no energy system, hints in 3 levels that stay saved, one optional rewarded ad per hint at most,
one-time remove-ads purchase, Google Play Games sign-in, achievements and cloud save,
and a recurring detective across cases.

## Part B: Verified research (Dec 2026)

Full reports are in `research/`. This part is the short version. Sections marked "waiting" are not done.

### B1. Competitors (from `research/R1_competitors.md`)
- **The gap is small, not big.** Dark Dome's free "Ghost Case" is already a 2D ghost detective game:
  4.6 stars, 42.6K ratings, 1M+ installs. Dark Dome has a whole series rated 4.6–4.8.
- **Small new games stay small.** "Echoes: Point & Click Mystery" (new, haunted house, very close to our
  idea) has 5K+ installs and 4.2 stars. "The Darkside Detective" (paid) has 10K+.
- **Estimate, not a fact:** a new solo developer can expect 1,000–10,000 installs in year one.
  100,000 would be very good. With these numbers, ads and purchases earn little.
- "Small studios have no forced ads" was **not confirmed**. Dark Dome, Techyonic and Haiku all show
  "Contains ads", and recent reviews complain about ads.
- The low-rated ghost-hunting games are co-op horror and ghost-catching games. They do not prove demand
  for a story detective game.
- **What is still fresh:** ghost tools (EMF, UV, spirit radio) used for real deduction, and helping the
  ghost. No game combining these was found.
- **What players of the closest games praise:** story twists, puzzles that make you think, a connected
  series. **What they complain about:** ads, unclear clues, weak hints, no skip, bugs that block
  progress, a short or sudden ending.
- The name "Ghost Detective" was used by Wooga for a Netflix game. Play search for it shows many ghost
  "radar" toy apps. We need a unique name.

**What this means for the design**
1. The tools must drive real deduction. If they are only "walk and wait for a beep", we have no difference.
2. Story and twists are the main reason players give 5 stars. Writing quality matters as much as code.
3. Hints, skips and clear goals are not extras. They are what the rivals get wrong.
4. Release small first (tutorial + 1–2 cases), measure, then add cases. This is the Director's advice;
   the owner decides at Gate 1.

### B2. Google rules (from `research/R2_policies.md`)
Four key rules were re-checked by the Director on Google's own pages. The rest must be re-read before release.
- **Audience:** advice is 13+ only. Including under 13 means certified child ad sources only, ads that
  close after 5 seconds (also rewarded ads), an age screen for a mixed audience, and no Play Games
  sign-in for a child-directed game. With 13+, the detective is a teen or adult and store pictures must
  not look made for small children.
- **Interstitial ad:** only after the results screen of a case. Never at launch, at exit, during play,
  or between tapping "Next case" and the case opening.
- **Rewarded ad:** the player chooses it, the reward is shown before the ad and always given. Fixed
  rewards, not random.
- **Consent:** EEA, UK and Swiss players need Google's consent message (UMP SDK) and a "Privacy options" button.
- **Play Games Services v2:** sign-in is automatic at start. The game must work fully without it. Local
  save first, cloud save as backup. At least 10 achievements, 4 reachable in the first hour.
  Unity 6000.3 support of the plugin is not stated anywhere: test it early.
- **Billing:** Unity IAP 5.4 or newer. "Remove ads" must be acknowledged and restored on a new phone.
- **Release:** target API 36; 16 KB page support in every native plugin; closed test with 12 testers for
  14 days in a row; Data safety form; privacy policy; `app-ads.txt` on a developer website.

### B3. Art (from `research/R4_art_options.md`, and the owner's decision)
- **Owner's decision (2026-12-26): budget is zero.** All art is made in-house by the AI team with
  Blender and free tools. No hired artist, no paid packs, no AI image generators.
- No free or paid pack gives 30+ matching rooms. Several cheap haunted packs are AI-made.
- Rooms and items rendered from Blender in one fixed style give consistency. Other developers have
  shipped point-and-click scenes this way.
- Characters are the weak point of this method. The design should avoid close-up talking faces.
- Free CC0 3D packs (Kenney, Quaternius, KayKit, Poly Haven) can fill rooms. Record each licence.
- Not yet proven: that this PC can render the rooms, and that the result looks like a real game.
  Task R6 tests one room. Task R7 researches the style and technique first.

### B4. How top games work, and UI style
Waiting for `research/R3_game_teardowns.md`.

### B5. Art direction
Waiting for `research/R7_art_direction.md` and the art test (R6).
