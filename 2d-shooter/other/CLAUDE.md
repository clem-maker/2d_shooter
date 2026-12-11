# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**2D Shooter** — a Godot 4 project (mobile renderer, GL compatibility, Jolt Physics). Viewport: 1280×720, 200 physics ticks/s, no gravity. Runs on Windows via D3D12.

## Running the Project

- Open this directory in the **Godot Editor** and press F5 (or click "Play Selected Scene") to run.
- Main scene: `res://main.tscn` — set as the project's `run/main_scene`.

## Input Map

| Action     | Binding(s)                          |
|------------|-------------------------------------|
| left/right | A / D keys                          |
| up/down    | W / S keys                          |
| jump       | Spacebar                            |
| shot       | Left mouse button                   |
| zoom_in    | Mouse wheel scroll-in + key combo   |
| zoom_out   | Mouse wheel scroll-out + key combo  |
| quit       | Ctrl+SysReq (PrintScreen)           |
| restart    | Ctrl+R                              |

## Architecture & Key Files

### Autoloads (globals/)
- **Global** (`globals/global.gd`) — autoload singleton holding shared runtime state: `target_vec`, `player_position`, `explosion_position`. Also polls quit/restart inputs in `_process`.
- **SignalBus** (`globals/Signal_bus.gd`) — empty Node placeholder for future signal-based communication. Not yet used.

### Core Scripting (globals/main.gd)
- Acts as a runtime spawner and helper hub. On "shot" input it instantiates target, bullet, and explosion from UID references and places them in the scene tree. Also provides random transformation helpers for explosions.
- **UID-based loading**: `load("uid://...")` is used throughout to avoid hard paths. Changing a scene file regenerates its UID and will break these references — note this when restructuring scenes.

### Scene Scripts (by directory)

| Directory        | Root Node     | Script            | Role                                  |
|------------------|---------------|-------------------|---------------------------------------|
| player/          | CharacterBody2D | player.gd     | Movement, acceleration/friction, Camera2D follow + zoom. Also flips character scale.x for facing direction. |
| bullet/          | RigidBody2D   | bullet.gd         | Flies toward `Global.target_vec`. On collision or timer timeout, spawns an explosion particle and frees itself. |
| gegner/          | CharacterBody2D | gegner.gd     | Enemy: moves toward player when far (>340px), circles back when close (<1250px). Debug label node for hit feedback. |
| target/          | TextureRect   | target.gd         | Crosshair-style cursor that follows the mouse; despawns after a short timer. |
| explosion/       | Node2D        | explosion.gd      | Plays an AnimationPlayer "explosion" animation for 0.2s then frees itself. Randomized scale/rotation/offset on spawn. |
| walls/           | (static)      | —                 | Static collision geometry (`wand_oben_unten.tscn`, `wand_rechts_links.tscn`). |

### Layer Names (project.godot `[layer_names]`)
- Layer 1: **walls** (2D physics)
- Layer 2: **enemy** ("enemy " with trailing space — check collisions carefully)
- Layer 3: **player**
- Layer 4: **bullet**

## Key Code Patterns

- **Movement**: Player uses custom velocity + `test_move` for axis-separated sliding (not `move_and_slide()`). Enemies use `move_and_slide()`.
- **Bullet physics**: RigidBody2D with manually set `linear_velocity = direction * SPEED`; collision handled by `_on_area_2d_body_entered`.
- **Explosion spawning**: Both bullet and main.gd duplicate explosion logic (`randomnis_explosion_combined`, UID load). Consider consolidating.
- **Animation**: `$AnimationPlayer.play(...)` called directly in player.gd — checks `current_animation` but not safely (the check could miss frames).

## Intentional Design Decisions (do NOT "fix" these)

- **Enemy kiting behavior is intentional** (`gegner/gegner.gd`, `get_gegner_movment()`): the enemy deliberately flees when the player gets closer than 340 px, approaches while the distance is between 340 and 1250 px, and stops entirely beyond 1250 px. A pure charge-at-player AI was considered boring, so the flee behavior was designed on purpose. The enemy is planned to get a weapon and attack the player in the future — keep the kiting behavior as the foundation for that (e.g. it holds its distance and shoots).
- **Bullet speed scaling with click distance is intentional** (`bullet/bullet.gd`): `direction` is set to `Global.target_vec` and deliberately NOT normalized, so the bullet's velocity is proportional to the distance between the gun and the mouse cursor. Click far away = fast bullet, click close = slow bullet. This is a game mechanic, not a missing `.normalized()` call.

## Known Issues / Bug Flags

- `player/player.gd`: `BIGGEST_CAMERA_ZOOM = 0.5` and `SMALEST_CAMERA_ZOOM = 10` are **swapped** (bigger zoom value = more zoomed in; names/consts are backwards — also the zoom direction logic inverts them).
- `player/player.gd`: Line 64: `if zoom_goal.x >= BIGGEST_CAMERA_ZOOM` compares wrong for zoom-out intent (likely should be `<=`).
- **Godot 4.7+ API gaps**: Godot removed `RenderingServer.set_scene_space()`, `RenderingServer.set_shadow_atlas()`, and the `Environment.UltraVignette` enum — projects migrating from 4.6 may crash if they reference these on newer engines. Also check that any `Environment.screen_space_aa` calls are compatible with the target Godot version (API changed in 4.2+).
- **Trailing space** in layer name `"enemy "` (project.godot) — watch for mismatches in collision layers.

## Development Notes

- Scene files use `.tscn` text format (not binary). They reference nodes by `uid://...`.
- C# project file exists (`2d shooter.csproj`) but no `.cs` source is in the tree except a stray `bullet_scribt.cs` (note spelling) that does not appear linked. Can be safely removed if unused.
- Physics runs on a separate thread (`physics/2d/run_on_separate_thread=true`).
