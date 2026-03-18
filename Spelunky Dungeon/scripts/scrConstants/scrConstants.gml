
// game resolution
#macro RESOLUTION_W 640
#macro RESOLUTION_H 360

// room types
#macro ROOM_SIDE "Side"
#macro ROOM_LR "LR"
#macro ROOM_LRD "LRD"
#macro ROOM_LRU "LRU"
#macro ROOM_LRUD "LRUD"

// sizes
#macro TILE_SIZE 32

#macro DUNGEON_SIZE 16
#macro DUNGEON_W (DUNGEON_SIZE * ROOM_W_WORLD)
#macro DUNGEON_H (DUNGEON_SIZE * ROOM_H_WORLD)

#macro ROOM_W_TILES 10
#macro ROOM_H_TILES 8
#macro ROOM_W_WORLD (ROOM_W_TILES * TILE_SIZE)
#macro ROOM_H_WORLD (ROOM_H_TILES * TILE_SIZE)
