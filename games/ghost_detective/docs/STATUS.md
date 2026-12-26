# Status

**Phase:** 0 Research
**Gate:** none waiting
**Last updated:** 2026-12-26 (iteration 1: Phase 0 research started)

## Owner inbox
Questions only the owner can answer. The owner writes the answer in the last column.

| # | Date | Question | Director's advice | Owner's answer |
|---|---|---|---|---|
| 1 | 2026-12-26 | Target age groups in Play Console: 13+ only, or include children under 13? (Needed at Gate 1. Facts: `research/R2_policies.md` section 2.) | 13+ only. Under 13 means no Play Games for a child-only app, an age screen for a mixed app, child-only ad sources, and ads that close after 5 seconds. With 13+ the detective must be a teen or adult and the store pictures must not look made for small children. | |
| 2 | 2026-12-26 | Do you have a website for the studio? AdMob needs an `app-ads.txt` file on the developer website before ads fully serve. (Needed before release, not now.) | A simple free site is enough. | |

## Tasks (current phase)
| ID | Task | Role | State | Evidence |
|---|---|---|---|---|
| R1 | Verify competitors on Google Play: rating, installs, links; is the gap real? Output `research/R1_competitors.md` | Researcher | doing | |
| R2 | Current Google rules from official pages: Families, AdMob, Play Games, billing, release rules. Output `research/R2_policies.md` | Researcher | done | Director read the full file. 4 key rules re-checked on Google's own pages on 2026-12-26: 12 testers for 14 days; target API 36; Play Games not for child-directed apps, optional only for mixed audience; ads for children must close after 5 seconds. Other rules were read through a summarising tool: re-check before release. |
| R3 | How 3 top games handle start screen, tutorial, core loop, hints, rewards, ads, endings; UI style of hit games. Output `research/R3_game_teardowns.md` | Researcher | doing | |
| R4 | Art options with cost and time. Output `research/R4_art_options.md` | Researcher | todo | |
| R5 | Director writes `01_RESEARCH.md` Part B from R1–R4 | Director | todo | |

States: todo, doing, review, done, blocked.

## Iteration log
One line per loop iteration, newest first: date, what was done, what was verified, what is next.
- 2026-12-26, iteration 1: committed the repo setup. Started R1 and R2. Next: verify them, then R3 and R4.
- 2026-12-26, iteration 1 (cont.): R2 verified and done. R3 started. R1 still running. Next: verify R1 and R3, then R4 (art options).
