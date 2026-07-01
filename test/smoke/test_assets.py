import json
import struct
from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]

REQUIRED_ASSETS = {
    "assets/generated/player_mascot.png": (256, 128),
    "assets/generated/sweet_slug.png": (128, 64),
    "assets/generated/heart_icon.png": (64, 64),
    "assets/generated/star_icon.png": (64, 64),
    "assets/generated/star_candy.png": (64, 64),
    "assets/generated/macaron_goal.png": (128, 128),
    "assets/generated/macaron_tiles.png": (256, 128),
    "assets/generated/platform_segment.png": (128, 32),
    "assets/generated/platform_small.png": (96, 32),
    "assets/generated/background_cream_meadow.png": (960, 540),
    "assets/generated/background_frosting_islands.png": (960, 540),
    "assets/generated/background_macaron_gate.png": (960, 540),
    "assets/generated/ui_panel.png": (256, 128),
    "assets/generated/result_panel.png": (512, 384),
    "assets/generated/start_menu_cn.png": (960, 540),
}


def png_size(path: Path) -> tuple[int, int]:
    with path.open("rb") as handle:
        header = handle.read(24)
    if header[:8] != b"\x89PNG\r\n\x1a\n":
        raise AssertionError(f"{path} is not a PNG")
    width, height = struct.unpack(">II", header[16:24])
    return width, height


class AssetTest(unittest.TestCase):
    def test_required_assets_exist_with_non_placeholder_dimensions(self):
        for path, minimum in REQUIRED_ASSETS.items():
            asset = ROOT / path
            self.assertTrue(asset.is_file(), path)
            self.assertGreater(asset.stat().st_size, 1024, f"{path} is too small and likely placeholder")
            width, height = png_size(asset)
            min_width, min_height = minimum
            self.assertGreaterEqual(width, min_width, f"{path} width {width} < {min_width}")
            self.assertGreaterEqual(height, min_height, f"{path} height {height} < {min_height}")

    def test_asset_manifest_lists_required_assets(self):
        manifest = json.loads((ROOT / "assets/manifest.json").read_text(encoding="utf-8"))
        paths = {item["runtime_path"] for item in manifest["assets"]}
        for path in REQUIRED_ASSETS:
            self.assertIn(path, paths)


if __name__ == "__main__":
    unittest.main()
