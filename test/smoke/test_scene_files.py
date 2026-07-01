from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]

SCENES = {
    "scenes/Main.tscn": ["res://scenes/Menu.tscn"],
    "scenes/Menu.tscn": ["res://scripts/ui/Menu.gd"],
    "scenes/player/Player.tscn": ["res://scripts/player/PlayerController.gd", "player_mascot.png"],
    "scenes/enemies/SweetSlug.tscn": ["res://scripts/enemies/SweetSlug.gd", "sweet_slug.png"],
    "scenes/pickups/StarCandy.tscn": ["res://scripts/pickups/StarCandy.gd", "star_candy.png"],
    "scenes/ui/HUD.tscn": ["res://scripts/ui/HUD.gd"],
    "scenes/ui/PauseMenu.tscn": ["res://scripts/ui/PauseMenu.gd"],
    "scenes/ui/ResultPanel.tscn": ["res://scripts/ui/ResultPanel.gd"],
    "scenes/levels/Level01_CreamMeadow.tscn": ["LevelController.gd", "background_cream_meadow.png", "GoalDoor"],
    "scenes/levels/Level02_FrostingIslands.tscn": ["LevelController.gd", "background_frosting_islands.png", "MovingPlatform"],
    "scenes/levels/Level03_MacaronGate.tscn": ["LevelController.gd", "background_macaron_gate.png", "SweetSlug"],
}


class SceneFilesTest(unittest.TestCase):
    def test_required_scenes_exist_and_reference_runtime_assets(self):
        for path, snippets in SCENES.items():
            scene = ROOT / path
            self.assertTrue(scene.is_file(), path)
            text = scene.read_text(encoding="utf-8")
            for snippet in snippets:
                self.assertIn(snippet, text, f"{path} missing {snippet!r}")


if __name__ == "__main__":
    unittest.main()
