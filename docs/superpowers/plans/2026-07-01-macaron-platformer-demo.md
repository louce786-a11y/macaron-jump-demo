# Macaron Platformer Demo Implementation Plan

> **For agentic workers:** REQUIRED: Use superpowers:subagent-driven-development (if subagents available) or superpowers:executing-plans to implement this plan. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a complete playable Godot 4 2D side-scrolling platformer demo with three polished macaron-themed levels and no placeholder visible assets.

**Architecture:** The project is a Godot 4.6 2D game using focused scenes and GDScript modules. Gameplay state is managed by `LevelController`, persistent progression by `GameState`, and menus/UI by separate Control scenes so gameplay scripts stay small and testable.

**Tech Stack:** Godot 4.6.3, GDScript, CharacterBody2D, Area2D, TileMapLayer-style static terrain via reusable scene blocks, generated PNG art assets, shell-based validation, LGF evidence files.

---

## Chunk 1: Project Skeleton And Tests

### Task 1: Create Godot Project And Automated Smoke Test

**Files:**
- Create: `project.godot`
- Create: `scripts/autoload/GameState.gd`
- Create: `scripts/autoload/SceneLoader.gd`
- Create: `scripts/autoload/AudioManager.gd`
- Create: `test/smoke/test_project_files.py`

- [ ] **Step 1: Write the failing test**

```python
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

def test_project_declares_main_scene_and_autoloads():
    project = (ROOT / "project.godot").read_text(encoding="utf-8")
    assert 'run/main_scene="res://scenes/Main.tscn"' in project
    assert 'GameState="*res://scripts/autoload/GameState.gd"' in project
    assert 'SceneLoader="*res://scripts/autoload/SceneLoader.gd"' in project
    assert 'AudioManager="*res://scripts/autoload/AudioManager.gd"' in project
```

- [ ] **Step 2: Run test to verify it fails**

Run: `python3 -m unittest test.smoke.test_project_files`
Expected: FAIL because `project.godot` and autoload scripts do not exist yet.

- [ ] **Step 3: Implement minimal project config**

Create `project.godot` with Godot 4 config, input map actions, main scene, display size, and autoloads. Create minimal autoload scripts.

- [ ] **Step 4: Verify**

Run: `python3 -m unittest test.smoke.test_project_files`
Expected: PASS.

## Chunk 2: Gameplay Scripts

### Task 2: Implement Player, Level, Enemy, Pickup, And UI Scripts

**Files:**
- Create: `scripts/player/PlayerController.gd`
- Create: `scripts/enemies/SweetSlug.gd`
- Create: `scripts/pickups/StarCandy.gd`
- Create: `scripts/levels/LevelController.gd`
- Create: `scripts/levels/MovingPlatform.gd`
- Create: `scripts/levels/GoalDoor.gd`
- Create: `scripts/levels/Hazard.gd`
- Create: `scripts/ui/HUD.gd`
- Create: `scripts/ui/PauseMenu.gd`
- Create: `scripts/ui/ResultPanel.gd`
- Create: `test/smoke/test_gdscript_content.py`

- [ ] **Step 1: Write failing content tests**

Test that core scripts exist and contain expected class names, signals, and exported properties for the GDD mechanics.

- [ ] **Step 2: Run tests to verify failure**

Run: `python3 -m unittest test.smoke.test_gdscript_content`
Expected: FAIL because scripts are missing.

- [ ] **Step 3: Implement GDScript**

Use `CharacterBody2D` for the player, `Area2D` for pickups/goals/hazards, `CharacterBody2D` or `Area2D` for SweetSlug, and Control scripts for HUD/menus.

- [ ] **Step 4: Verify scripts parse**

Run: `godot --headless --path . --quit`
Expected: exit 0.

## Chunk 3: Finished-Quality Art Assets

### Task 3: Generate Or Build Project-Bound Art Assets

**Files:**
- Create: `assets/generated/player_mascot.png`
- Create: `assets/generated/sweet_slug.png`
- Create: `assets/generated/star_candy.png`
- Create: `assets/generated/macaron_goal.png`
- Create: `assets/generated/macaron_tiles.png`
- Create: `assets/generated/background_cream_meadow.png`
- Create: `assets/generated/background_frosting_islands.png`
- Create: `assets/generated/background_macaron_gate.png`
- Create: `assets/generated/ui_panel.png`
- Update: `assets/manifest.json`
- Update: `.lgf/asset_index.json`

- [ ] **Step 1: Write failing asset test**

Validate that all required PNG files exist, are larger than tiny placeholder size, and have image dimensions suitable for runtime use.

- [ ] **Step 2: Generate assets**

Use the approved `STYLE-PROMPTS.md` and `ART-DIRECTION.md` direction. Assets must be coherent with `references/confirmed_style.png`.

- [ ] **Step 3: Verify asset quality mechanically**

Run: `python3 -m unittest test.smoke.test_assets`
Expected: PASS with no 1x1 fake PNGs.

## Chunk 4: Scenes And Levels

### Task 4: Build Menus, Player Scene, Entities, And Three Levels

**Files:**
- Create: `scenes/Main.tscn`
- Create: `scenes/Menu.tscn`
- Create: `scenes/player/Player.tscn`
- Create: `scenes/enemies/SweetSlug.tscn`
- Create: `scenes/pickups/StarCandy.tscn`
- Create: `scenes/ui/HUD.tscn`
- Create: `scenes/ui/PauseMenu.tscn`
- Create: `scenes/ui/ResultPanel.tscn`
- Create: `scenes/levels/Level01_CreamMeadow.tscn`
- Create: `scenes/levels/Level02_FrostingIslands.tscn`
- Create: `scenes/levels/Level03_MacaronGate.tscn`
- Create: `test/smoke/test_scene_files.py`

- [ ] **Step 1: Write failing scene tests**

Validate all scenes exist and reference expected scripts/assets.

- [ ] **Step 2: Create scenes**

Build with Godot text scene files. Use finished PNG assets, CollisionShape2D nodes, Camera2D, HUD, pickups, enemies, moving platforms, hazards, and goal doors.

- [ ] **Step 3: Verify Godot can load project**

Run: `godot --headless --path . --quit`
Expected: exit 0.

## Chunk 5: LGF Verification And Evidence

### Task 5: Run LGF And Project Smoke Checks

**Files:**
- Update: `DEV-PLAN.md`
- Update: `STRUCTURE.md`
- Update: `SCENES.md`
- Update: `ASSETS.md`
- Update: `TEST-PLAN.md`
- Update: `TAG-PLAN.md`
- Update: `.lgf/task_graph.json`
- Update: `.lgf/test_matrix.json`

- [ ] **Step 1: Run smoke tests**

Run: `python3 -m unittest discover -s test/smoke -p 'test_*.py'`
Expected: PASS.

- [ ] **Step 2: Run Godot headless load**

Run: `godot --headless --path . --quit`
Expected: exit 0.

- [ ] **Step 3: Run LGF verify**

Run: `/Users/omg/Documents/LGF/.venv/bin/lgf verify --scope v0.1.0`
Expected: PASS or environment-only warning, not gameplay failure.

- [ ] **Step 4: Report gaps**

If any verification fails, record the exact failure and fix before claiming the demo is ready.
