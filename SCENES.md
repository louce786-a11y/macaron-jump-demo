# SCENES

## Core Scenes

- `scenes/Main.tscn`: root scene, opens menu and owns global UI entry points.
- `scenes/Menu.tscn`: start menu, level entry, quit.
- `scenes/player/Player.tscn`: `CharacterBody2D`, sprite, collision, camera.
- `scenes/enemies/SweetSlug.tscn`: enemy patrol body, sprite, collision.
- `scenes/pickups/StarCandy.tscn`: collectible `Area2D`.
- `scenes/ui/HUD.tscn`: health, star candy count, level label.
- `scenes/ui/PauseMenu.tscn`: resume, restart, menu, quit.
- `scenes/ui/ResultPanel.tscn`: win/lose/demo-complete results.

## Levels

- `scenes/levels/Level01_CreamMeadow.tscn`: basics, 8-12 pickups, 1-2 enemies, safe practice pit.
- `scenes/levels/Level02_FrostingIslands.tscn`: floating platforms, 2-3 moving platforms, 10-15 pickups, 2-3 enemies.
- `scenes/levels/Level03_MacaronGate.tscn`: combined challenge, 12-18 pickups, 3-4 enemies, final goal.

## Scene Rules

- Each level has `LevelController`, spawn point, player, HUD, terrain, hazards, collectibles, enemies, and goal.
- Every visible sprite uses `assets/generated/*` assets matching `references/confirmed_style.png`.
- Camera framing must keep player path, hazards, and goal readable.
