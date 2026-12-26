# Ghost Detective (working title)

Cozy-spooky 2D ghost detective game: short story cases, clues, ghost tools, puzzles. No energy timers.

- **Engine:** Flutter (Dart); Flame only where a game loop helps
- **Platform:** Android first
- **Status:** Foundations; see [docs/STATUS.md](docs/STATUS.md)
- **How the work is run:** [docs/STUDIO_LOOP.md](docs/STUDIO_LOOP.md)

## Folders
- `app/`: Flutter project (package `ghost_app`), added when app code starts
- `packages/case_core/`: pure Dart data model and rules
- `studio/`: pure Dart studio tool that makes and checks cases
- `content/`: what writers edit (YAML)
- `art/`: scripts that paint and bake pictures
- `tool/`: `fl.sh` (build lock) and checks
- `spikes/services_smoke/`: throw-away app for the package test
- `docs/`: STATUS, STUDIO_LOOP, numbered design documents, `evidence/`
- `progress/`: progress page for the owner
- `assets/`: source art and audio for this game only
- `marketing/`: store text, icon, screenshots, trailer
- `builds/`: APK/AAB, logs and screenshots, ignored by git
