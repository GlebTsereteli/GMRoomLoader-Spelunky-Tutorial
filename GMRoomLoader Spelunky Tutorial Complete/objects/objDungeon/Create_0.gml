/// @desc Initialize

randomize();

// Initialize methods
event_user(0);

// Storage variables
rooms = undefined;
path = undefined;
payloads = undefined;

// Parse room assets from tags
assets = {};
array_foreach(ROOM_TYPES, function(_type) {
	var _tag = "Room" + _type;
	assets[$ _type] = tag_get_asset_ids(_tag, asset_room);
});

// Parse blocker and spawnable objects from tags
blockers = tag_get_asset_ids("Blocker", asset_object);
spawnables = tag_get_asset_ids("Spawnable", asset_object);

// Debug flags
gridVisible = true;
pathVisible = true;
roomNamesVisible = true;

// Start by generating the dungeon
Generate();
