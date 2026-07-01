from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]


def read(path: str) -> str:
    return (ROOT / path).read_text(encoding="utf-8")


class ProjectFilesTest(unittest.TestCase):
    def test_project_declares_main_scene_and_autoloads(self):
        project = read("project.godot")

        self.assertIn('run/main_scene="res://scenes/Main.tscn"', project)
        self.assertIn('GameState="*res://scripts/autoload/GameState.gd"', project)
        self.assertIn('SceneLoader="*res://scripts/autoload/SceneLoader.gd"', project)
        self.assertIn('AudioManager="*res://scripts/autoload/AudioManager.gd"', project)

    def test_project_declares_required_input_actions(self):
        project = read("project.godot")

        for action in ("move_left", "move_right", "jump", "pause", "restart", "quit"):
            self.assertIn(f"{action}=", project)

    def test_autoload_scripts_exist(self):
        for path in (
            "scripts/autoload/GameState.gd",
            "scripts/autoload/SceneLoader.gd",
            "scripts/autoload/AudioManager.gd",
        ):
            self.assertTrue((ROOT / path).is_file(), path)


if __name__ == "__main__":
    unittest.main()
