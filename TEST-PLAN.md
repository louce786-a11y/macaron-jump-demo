# TEST-PLAN

## Commands

- `python3 -m unittest discover -s test/smoke -p 'test_*.py'`
- `godot --headless --path . --quit`
- `godot --headless --path . --script test/godot/load_levels.gd`
- `godot --headless --path . --script test/godot/acceptance.gd`
- `godot --headless --path . --script test/godot/layout_acceptance.gd`
- `/Users/omg/Documents/LGF/.venv/bin/lgf verify --scope v0.1.0`

## Manual QA

- Keyboard controls: move left, move right, jump, pause, restart, quit.
- Level flow: Level 1 -> Level 2 -> Level 3 -> demo complete result.
- Failure flow: hazard/enemy damage, life loss, respawn, game over, restart.
- Visual pass: compare screenshots with `references/confirmed_style.png`; reject visible placeholders.

## Known Risk

Godot CLI can validate project loading. Full visual/gameplay verification still needs an interactive playtest or render capture after implementation.
