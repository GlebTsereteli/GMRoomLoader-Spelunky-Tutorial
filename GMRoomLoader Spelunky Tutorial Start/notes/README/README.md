# GMRoomLoader Spelunky Tutorial: Starter Project

## Intro

Welcome to the GMRoomLoader Spelunky Tutorial!

This is the starter project. It has the platformer foundation in place: player movement, collision, camera, dungeon content objects, and a full set of preset dungeon rooms ready to be loaded, but none of the dungeon generation or GMRoomLoader integration yet. Follow along with the [tutorial video](https://www.youtube.com/watch?v=gUlcha0e7Hg) to build out the procedural dungeon from here.

If you'd rather see the finished result first, check out the [Completed Project](https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial/releases/latest/download/GMRoomLoader.Spelunky.Tutorial.Complete.yyz).

## Links

- Tutorial Video: https://www.youtube.com/watch?v=gUlcha0e7Hg
- Source Code: https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial
- GMRoomLoader: https://github.com/glebtsereteli/GMRoomLoader

## What's Included

- `objPlayer`. Platformer movement, collision, and animation, plus a coin counter HUD.
- `objParentCollider` and `objWall`. Collision setup for the test room.
- `objCamera`. Works mostly the same as in the completed project, just adjusted to account for `objDungeon` not existing in the room yet.
- `objCoin`, `objSpike`, `objEntrance`, and `objExit`. Ready to be placed once the dungeon generator spawns them.
- A test room to move around and try out the controls in.
- The full set of preset dungeon rooms, tagged and ready to be loaded once GMRoomLoader is wired up.

## What's Not Included

- Dungeon generation with the room grid, main path, and all the stages that build it.
- GMRoomLoader integration: the library is not imported and no rooms are loaded at runtime yet.

For the full picture of what you'll end up with, see the Completed Project's README.

## Controls

### Player
- **A/D**. Move left/right.
- **Space**. Jump.
- **C**. Toggle the camera between Dungeon Overview and Player Follow.

## Credits
- [Tutorial video](https://www.youtube.com/watch?v=gUlcha0e7Hg) by [Pixelated Pope](https://www.youtube.com/@PixelatedPope/).
- [GMRoomLoader](https://github.com/glebtsereteli/GMRoomLoader) library and [tutorial codebase](https://github.com/glebtsereteli/GMRoomLoader-Spelunky-Tutorial) by [Gleb Tsereteli](https://linktr.ee/GlebTsereteli).
- Support and organization by [GameMaker](https://gamemaker.io/).
- Graphics by [Kenney](https://kenney.nl/): [Platformer Pack](https://kenney.nl/assets/new-platformer-pack) and [Pattern Pack](https://kenney.nl/assets/pattern-pack).
