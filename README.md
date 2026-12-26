# AuraGames

One repo for many games. Each game has its own folder; anything used by two or more games goes in `shared/`.

```
AuraGames/
├─ games/
│  ├─ _template/      copy this to start a new game
│  └─ <game_name>/    docs, assets, marketing, and the engine project
└─ shared/
   ├─ packages/       reusable code
   ├─ library/        reusable art, audio, fonts (with licences)
   └─ docs/           guides that apply to every game
```

## Rules
- Folder names are lowercase `snake_case`.
- A game may use `shared/`, but never files from another game.
- Start code and assets inside the game. Move them to `shared/` when a second game needs them.
- Existing Unity code lives in the separate `gamekit` repo. Use it; do not copy it here.
- Every third-party asset has its source and licence recorded.
- Never commit builds, keystores or passwords.

## New game
1. Copy `games/_template` to `games/<game_name>`.
2. Fill in the docs before writing code.
3. Add the engine project as `unity/` or `app/` (Flutter).
4. Add the game to the table below.

## Games
| Game | Folder | Engine | Status |
|---|---|---|---|
| Ghost Detective (working title) | `games/ghost_detective` | Flutter | Foundations |
