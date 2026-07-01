# STRUCTURE

## Runtime

- `project.godot`: Godot 4.6 project config, main scene, input map, autoloads.
- `scenes/`: Godot `.tscn` files for menus, UI, player, entities, and levels.
- `scripts/`: focused GDScript modules.
- `assets/generated/`: final runtime PNG assets used by scenes.
- `assets/manifest.json`: asset registry with usage and acceptance metadata.

## Scripts

- `scripts/autoload/GameState.gd`: current level index, health, score, unlocked levels.
- `scripts/autoload/SceneLoader.gd`: menu and level transitions.
- `scripts/autoload/AudioManager.gd`: centralized sound/music API with graceful no-audio fallback.
- `scripts/player/PlayerController.gd`: movement, jump, hurt, death, goal states.
- `scripts/levels/LevelController.gd`: spawn, respawn, collection count, win/loss flow.
- `scripts/levels/MovingPlatform.gd`: path-based moving platforms.
- `scripts/levels/GoalDoor.gd`: level completion trigger.
- `scripts/levels/Hazard.gd`: pits and damaging areas.
- `scripts/enemies/SweetSlug.gd`: patrol, stomp, side damage.
- `scripts/pickups/StarCandy.gd`: collectible behavior.
- `scripts/ui/*.gd`: HUD, pause, and result panels.

## Tests

- `test/smoke/`: Python smoke tests for project config, scene references, script presence, and asset quality.
