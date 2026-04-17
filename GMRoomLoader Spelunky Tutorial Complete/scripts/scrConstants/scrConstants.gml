
// game resolution
#macro RESOLUTION_W 1280
#macro RESOLUTION_H 720

// room types
#macro ROOM_LR "LR" // Left Right, on the main path
#macro ROOM_LRU "LRU" // Left Right Up, on the main path
#macro ROOM_LRD "LRD" // Left Righ Down, on the main path
#macro ROOM_LRUD "LRUD" // Left Right Up Down, on the main path
#macro ROOM_SIDE "Side" // Side, off the main path

#macro ROOM_TYPES [ROOM_LR, ROOM_LRU, ROOM_LRD, ROOM_LRUD, ROOM_SIDE]

// sizes
#macro TILE_SIZE 64

#macro ROOM_COLS 10
#macro ROOM_ROWS 8
#macro ROOM_W (ROOM_COLS * TILE_SIZE)
#macro ROOM_H (ROOM_ROWS * TILE_SIZE)
