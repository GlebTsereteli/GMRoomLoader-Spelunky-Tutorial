
// game resolution
#macro RESOLUTION_W 1280
#macro RESOLUTION_H 720

// room types
#macro ROOM_LR "LR"
#macro ROOM_LRU "LRU"
#macro ROOM_LRD "LRD"
#macro ROOM_LRUD "LRUD"
#macro ROOM_SIDE "Side"

#macro ROOM_TYPES [ROOM_LR, ROOM_LRU, ROOM_LRD, ROOM_LRUD, ROOM_SIDE]

// sizes
#macro TILE_SIZE 64

#macro DUNGEON_COLS 4
#macro DUNGEON_ROWS 4
#macro DUNGEON_W (DUNGEON_COLS * ROOM_W)
#macro DUNGEON_H (DUNGEON_ROWS * ROOM_H)

#macro ROOM_COLS 10
#macro ROOM_ROWS 8
#macro ROOM_W (ROOM_COLS * TILE_SIZE)
#macro ROOM_H (ROOM_ROWS * TILE_SIZE)
