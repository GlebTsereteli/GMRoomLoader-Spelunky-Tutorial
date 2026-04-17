
// Game resolution
#macro RESOLUTION_WIDTH 1280 // Base render width in pixels
#macro RESOLUTION_HEIGHT 720 // Base render height in pixels

// Room types (letters indicate which sides have openings)
#macro ROOM_LR "LR" // Openings on left and right (horizontal corridor)
#macro ROOM_LRU "LRU" // Openings on left, right, and up (path enters from above)
#macro ROOM_LRD "LRD" // Openings on left, right, and down (path exits below)
#macro ROOM_LRUD "LRUD" // Openings on all four sides (path enters and exits)
#macro ROOM_SIDE "Side" // Decorative room off the main path

// Used by objDungeon to iterate room types when parsing asset tags
#macro ROOM_TYPES [ROOM_LR, ROOM_LRU, ROOM_LRD, ROOM_LRUD, ROOM_SIDE]

// Sizes
#macro TILE_SIZE 64 // Base tile size in pixels

#macro ROOM_COLS 10 // Tiles per room, horizontally
#macro ROOM_ROWS 8 // Tiles per room, vertically
#macro ROOM_WIDTH (ROOM_COLS * TILE_SIZE) // Room width in pixels
#macro ROOM_HEIGHT (ROOM_ROWS * TILE_SIZE) // Room height in pixels
