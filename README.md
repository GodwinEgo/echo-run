# Echo Run

A fast-paced 2D side-scrolling platformer built with Godot 4.

## Play Online
🎮 [Play on itch.io](#) ← add your itch.io link here

## Features
- 3 levels of increasing difficulty
- Double jump, coyote time, jump buffering, variable jump height
- Shift-dash mechanic
- Stomp-to-kill enemies
- Coin collectibles with wave-based unlock
- Moving platforms on Level 3
- 3 lives system with score tracking

## Controls
| Key | Action |
|-----|--------|
| Arrow Keys / WASD | Move |
| Space / W / Up | Jump (double jump supported) |
| Shift | Dash |
| R | Restart |
| N | Next Level (when level complete) |
| M / Escape | Main Menu |

## Built With
- **Engine:** Godot 4.7
- **Language:** GDScript
- **Rendering:** GL Compatibility (Web-ready)

## Project Structure
```
echo-run/
├── scenes/
│   ├── main_menu.tscn
│   └── game.tscn
├── scripts/
│   ├── main_menu.gd
│   ├── game.gd        # Level manager, HUD, spawning
│   ├── player.gd      # CharacterBody2D controller
│   ├── enemy.gd       # Patrol AI
│   └── coin.gd        # Collectible with bobbing animation
├── icon.svg
└── project.godot
```

## Running Locally
1. Download [Godot 4](https://godotengine.org)
2. Open Godot → Import → select `project.godot`
3. Press F5 to play
