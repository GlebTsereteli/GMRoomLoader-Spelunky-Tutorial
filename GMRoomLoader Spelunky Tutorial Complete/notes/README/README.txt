# GMRoomLoader Spelunky Tutorial: Complete

## Intro

Welcome to the GMRoomLoader Spelunky Tutorial!

This is the finished project from the tutorial, with all mechanics implemented and the entire codebase thoroughly commented.

If you'd like to follow along from the beginning, start with the [Starter Project](https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial/releases/latest/download/GMRoomLoader.Spelunky.Tutorial.Start.yyz).

## Links

- Tutorial Video: https://www.youtube.com/watch?v=gUlcha0e7Hg
- Source Code: https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial
- GMRoomLoader: https://github.com/glebtsereteli/GMRoomLoader

Below you'll find an overview of how the project is structured.

## Overview

### Scripts

- `scrInit`. Performs initial project initialization.
- `scrConstants`. Defines macro constants related to dungeon generation.

### Core Objects
- `objDungeon`. The generation controller. Owns the grid of rooms and the main path, and handles the full generation and cleanup lifecycle.
- `objCamera`. Handles camera framing. Has two modes toggled with **C**: zoomed-out dungeon overview, and standard player following with dungeon-bound clamping.
- `objPlayer`. Platformer movement, collision, and animation, plus a coin counter HUD.

### Collider Objects
- `objParentCollider`. Parent of all solid objects the player collides with (`objBorder` and `objWall`).
- `objBorder`. Solid tiles wrapping the dungeon, placed by `objDungeon` during generation to keep the player inside.
- `objWall`. Solid tiles placed inside rooms as part of each room's layout.

### Dungeon Content Objects
- `objEntrance`. Visual marker placed on a random wall in the first room of the main path, showing where the player spawned.
- `objExit`. The dungeon's goal, placed on the lowest wall of the last path room. Press **E** while overlapping it to regenerate into a new dungeon.
- `objCoin`. Collectible coin with randomized sine-wave bobbing. Adds to the player's coin count on collision.
- `objSpike`. Hazard that restarts the game on contact with the player.

### Generation Algorithm

The dungeon is generated in a few distinct stages, each handled in its own region inside `objDungeon`'s `Generate()` method:

1. **Border**. Solid blocks wrap the entire dungeon so the player can't escape through room openings that land on the outer edges.
2. **Room grid**. A 2D array of `objRoom` instances is initialized, with every cell defaulting to a decorative Side room (off the main path).
3. **Main path**. A snaking walk carves the main path from the top row to the bottom. On each row, the algorithm picks a random entry column and exit column, walks horizontally between them, and drops into the next row. Rooms along the path are reassigned to connected types based on their openings:
    - `ROOM_LR`: horizontal corridor room (openings on left and right).
    - `ROOM_LRU`: path enters from above (openings on left, right, up).
    - `ROOM_LRD`: path exits below (openings on left, right, down).
    - `ROOM_LRUD`: path both enters from above and exits below (openings on all four sides).
4. **Load rooms**. Each room's layout is loaded into the world using GMRoomLoader. Rooms are randomly [mirrored horizontally](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#mirror) for visual variety, so a single room layout can appear flipped left-to-right without a duplicate needing to be made. `ROOM_LRUD` rooms are additionally randomly [flipped vertically](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#flip), since they're the only type with openings on all four sides and can be flipped without breaking the path.
5. **Player & entrance**. The first path room gets the player and entrance, placed on top of a randomly chosen wall with empty space above it.
6. **Exit**. The last path room gets the exit, placed on its lowest valid wall with space above it, so it's as deep in the dungeon as possible and can always be reached.
7. **Spikes**. Rooms initially contain spikes in every valid position, then thinned out based on `spikeChance`. This keeps difficulty tunable on the fly, rather than having to hand-build easier and harder versions of the same room.
8. **Coins**. Placed programmatically. Each wall in the dungeon has a `coinChance` probability to spawn a coin floating above it, skipping walls that are blocked above.

Room variations and object categories are discovered via asset tags, so new rooms or object types can be added without touching the generator code:
- **RoomLR / RoomLRU / RoomLRD / RoomLRUD / RoomSide**. Room type tags, see **Dungeon Rooms** below.
- **Blocker**. Objects tagged here are treated as solid from above. `GetFreeWall()` uses this to find valid spawn spots for the player, entrance, and exit. The coin spawn loop checks it directly to skip walls blocked from above.
- **Spawnable**. Objects tagged here are destroyed during `Cleanup()` so the next `Generate()` starts clean.

### GMRoomLoader Usage

This project uses the following GMRoomLoader features. All relevant lines in the codebase are marked with `// @GMRoomLoader` comments.
- [RoomLoader.Load()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#load) loads each dungeon room into the world and returns a [Payload](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/overview) stored per room to find walls for player and exit spawning.
- [RoomLoader.Mirror()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#mirror) is applied randomly to every room when loading, and [RoomLoader.Flip()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#flip) is applied randomly to `ROOM_LRUD` rooms. Together they stretch a small set of hand-built rooms into a much larger pool of visual variations.
- [payload.GetInstances(objWall)](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/getters#getinstances) retrieves the wall instances from the first and last path rooms to find valid spawn positions for the player, entrance, and exit.
- [payload.Cleanup()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/cleanup#cleanup-1) unloads each room's contents when the dungeon regenerates.
- The [ROOMLOADER_MERGE_LAYERS](https://glebtsereteli.github.io/GMRoomLoader/pages/api/config#roomloader-merge-layers) configuration macro is set to `true` so that loaded room layers merge into the host room's existing layers, preserving depth ordering and layer effects, and ensuring loaded content always lands on the same named layers as the host room.

### Main Room & Layers

`rmGame` is the main room we start in. It's where `objDungeon` lives and where we load the contents of other rooms into, acting as the host room.

It has the following layers:
- **Control**. Holds the `objDungeon` dungeon controller and `objCamera` objects.
- **Player**. Holds the `objPlayer` player object.
- **Coins**. Holds programmatically spawned instances of `objCoin`.
- **Spikes**. Holds instances of `objSpike` loaded via GMRoomLoader.
- **Decor**. Holds decorative sprites placed in loaded rooms.
- **Walls**. Holds programmatically spawned `objBorder` instances and `objWall` instances from rooms loaded via GMRoomLoader.
- **BackgroundPattern** and **BackgroundFill**. Used for the background pattern and fill respectively.

### Dungeon Rooms

Dungeon rooms live in the Game/Dungeon/Rooms folder and follow the `rmRoom<Type><Index>` naming convention, where `<Type>` is one of the five room types and `<Index>` distinguishes variants of the same type (e.g. `rmRoomLRUD1`, `rmRoomLRUD2`).

Every dungeon room is the same size: `ROOM_COLS` tiles wide by `ROOM_ROWS` tiles tall. They share the same layer structure as `rmGame` (`Spikes`, `Walls`, and `Decor`) so GMRoomLoader's layer merging works correctly.

Rooms are grouped by type using asset tags:
- **RoomLR**. Horizontal corridor rooms (openings on left and right).
- **RoomLRU**. Rooms with an opening above (openings on left, right, and up).
- **RoomLRD**. Rooms with an opening below (openings on left, right, and down).
- **RoomLRUD**. Rooms with openings on all four sides.
- **RoomSide**. Decorative rooms off the main path. No openings are required, though some rooms may still have them.

`objDungeon` parses these rooms in the Create event via [tag_get_asset_ids()](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Assets_And_Tags/tag_get_asset_ids.htm), so adding a new variant is a matter of creating a room and tagging it with the right type.

Each room contains hand-placed walls on the `Walls` layer and spikes on the `Spikes` layer.

### Player

`objPlayer` is a straightforward platformer character controller.
- **Movement and jumping.** Movement reads `-1/0/+1` from the `A/D` keys, jumping uses variable height (releasing Space early caps the upward speed for a shorter hop), and gravity is a constant added each frame up to a terminal velocity.
- **Collision.** Walls and borders inherit from `objParentCollider`, so all collision checks target a single parent type. Movement is resolved one pixel at a time, stopping the moment a collider is hit.
- **Interactions.** Collisions with `objCoin` add to the coin count, collisions with `objSpike` regenerate the dungeon, and pressing **E** while overlapping `objExit` regenerates the dungeon as well, acting as a "win" condition.
- **HUD.** The coin counter is drawn in the top-left of the GUI layer, with the coin icon and the count side by side.

### Camera

`objCamera` handles all camera framing. It has two modes, toggled with **C**:
- **Dungeon Overview** (`FocusOnDungeon()` method). Zooms out and centers on the full dungeon with padding around the edges, so the whole layout is visible at once. This is the default mode the camera starts in.
- **Player Follow** (`FollowPlayer()` method). Tracks the player at 1:1 zoom, smoothly lerping toward their position each frame. The target is clamped to the dungeon bounds so the camera never reveals empty space outside the border.

The `Refresh()` method is called on mode switch, and by `objDungeon` after regeneration to reframe the camera on the newly generated dungeon. If the camera is in follow mode, it snaps instantly to the player's position; otherwise it recomputes the overview.

## Controls

### General

- **R**. Regenerate the dungeon. Hold **Ctrl+R** to regenerate every frame.
- **F1**. Toggle the debug controls window.
- **1**. Toggle debug grid drawing.
- **2**. Toggle debug path drawing.
- **3**. Toggle debug room names drawing.
- **C**. Toggle the camera between Dungeon Overview and Player Follow.

### Player

- **A/D**. Move left/right.
- **Space**. Jump.
- **E**. Exit (when touching objExit).
- **T**. Debug teleport to mouse.

## Credits

- [Tutorial video](https://www.youtube.com/watch?v=gUlcha0e7Hg) by [Pixelated Pope](https://www.youtube.com/@PixelatedPope/).
- [GMRoomLoader](https://github.com/glebtsereteli/GMRoomLoader) library and [tutorial codebase](https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial) by [Gleb Tsereteli](https://linktr.ee/GlebTsereteli).
- Support and organization by [GameMaker](https://gamemaker.io/).
- Graphics by [Kenney](https://kenney.nl/): [Platformer Pack](https://kenney.nl/assets/new-platformer-pack) and [Pattern Pack](https://kenney.nl/assets/pattern-pack).
