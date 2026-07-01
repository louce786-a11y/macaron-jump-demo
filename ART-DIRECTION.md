# ART-DIRECTION

## Approved Reference

- Chosen style image: `references/confirmed_style.png`
- Source candidate: `references/style_candidates/candidate_001.png`
- Image hash: `sha256:714cf94189660f0f8b4800fe6d15704e6062b2b609e31f0fa822a5d89da06b70`
- Target quality: polished in-game 2D platformer screenshot quality, not placeholder or greybox art.

## Visual Direction

The game uses a cute macaron dessert-world style: soft pastel colors, rounded silhouettes, clean hand-painted 2D shapes, and clear side-scrolling gameplay readability. The image should feel like a finished Godot 4 2D platformer demo with cohesive sprites, tile art, UI, effects, and background layers.

## Palette

- Cream white: `#FFF6E8`
- Strawberry pink: `#FFB7C8`
- Mint green: `#A8E6CF`
- Butter yellow: `#FFE6A7`
- Blueberry purple: `#C9B6FF`
- Sky blue: `#BDE7FF`
- Cocoa accent: `#8B5E4A`

Use low-to-medium contrast for background layers and stronger readable contrast for playable foreground surfaces, the player, enemies, pickups, hazards, and UI.

## Gameplay Readability Rules

- Foreground platforms must be visually distinct from decorative background shapes.
- Collision surfaces need clear top edges, rounded but readable silhouettes, and consistent tile thickness.
- Background details must never hide pits, enemies, collectibles, or the player path.
- HUD elements must remain readable over bright pastel backgrounds.
- The player collision body should be slightly smaller than the visible sprite.
- Enemy and hazard colors must differ enough from collectibles to avoid misreads.

## Asset Direction

### Player

Original cute mascot, round and toy-like, with clear animation poses for idle, run, jump, fall, hurt, death, and victory. Avoid plumber, mushroom, pipe, or any Mario-like visual identity.

### Enemy

`SweetSlug` is a simple candy slug enemy with a soft body, readable patrol direction, squash/stun feedback, and non-threatening cute styling.

### Pickups

Use star candy or macaron coins with a small shine loop. Pickups should be brighter than the background and readable at small size.

### Tileset

Macaron platforms, frosting grass, cream edges, floating dessert blocks, and castle-gate tiles. Tiles must support repeated Godot TileMap use without obvious seams.

### UI

Rounded dessert-themed UI with heart icons, collectible counter, level label, pause panel, and result panel. UI text should be minimal, high contrast, and readable.

### Effects

Jump dust, landing cream puff, pickup sparkle, hurt blink, enemy squash, and win confetti/star particles. Effects should be brief and soft, not noisy.

## Avoid

- Placeholder boxes, greybox blocks, programmer art, temporary UI, test labels, or fake watermarks.
- Mixed asset packs with conflicting outlines, resolutions, lighting, or palettes.
- Dark, gritty, realistic, or 3D-rendered style.
- Mario/Nintendo-specific designs, including plumber-like characters, question blocks, pipes, copied mushrooms, or recognizable franchise motifs.
