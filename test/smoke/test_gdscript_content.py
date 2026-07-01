from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]

EXPECTED = {
    "scripts/player/PlayerController.gd": [
        "class_name PlayerController",
        "extends CharacterBody2D",
        "signal health_changed",
        "func take_damage",
        "func bounce_from_enemy",
    ],
    "scripts/levels/LevelController.gd": [
        "class_name LevelController",
        "extends Node2D",
        "func collect_star",
        "func complete_level",
        "func restart_level",
    ],
    "scripts/enemies/SweetSlug.gd": [
        "class_name SweetSlug",
        "extends CharacterBody2D",
        "func stomp",
    ],
    "scripts/pickups/StarCandy.gd": [
        "class_name StarCandy",
        "extends Area2D",
    ],
    "scripts/levels/MovingPlatform.gd": [
        "class_name MovingPlatform",
        "extends AnimatableBody2D",
    ],
    "scripts/levels/GoalDoor.gd": [
        "class_name GoalDoor",
        "extends Area2D",
    ],
    "scripts/levels/Hazard.gd": [
        "class_name Hazard",
        "extends Area2D",
    ],
    "scripts/ui/HUD.gd": [
        "class_name HUD",
        "extends CanvasLayer",
        "func set_health",
        "func set_stars",
    ],
    "scripts/ui/PauseMenu.gd": [
        "class_name PauseMenu",
        "extends CanvasLayer",
    ],
    "scripts/ui/ResultPanel.gd": [
        "class_name ResultPanel",
        "extends CanvasLayer",
        "func show_result",
    ],
}


class GDScriptContentTest(unittest.TestCase):
    def test_core_gdscript_files_cover_gdd_mechanics(self):
        for path, snippets in EXPECTED.items():
            file_path = ROOT / path
            self.assertTrue(file_path.is_file(), path)
            text = file_path.read_text(encoding="utf-8")
            for snippet in snippets:
                self.assertIn(snippet, text, f"{path} missing {snippet!r}")


if __name__ == "__main__":
    unittest.main()
