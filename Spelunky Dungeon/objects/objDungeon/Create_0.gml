
randomize();

// Initialize methods
event_user(0);

rooms = undefined;
path = undefined;
payloads = undefined;

assets = {};
array_foreach(ROOM_TYPES, function(_type) {
	var _tag = "Room" + _type;
	assets[$ _type] = tag_get_asset_ids(_tag, asset_room);
});

blockers = tag_get_asset_ids("Blocker", asset_object);
spawnables = tag_get_asset_ids("Spawnable", asset_object);

gridVisible = true;
pathVisible = true;
roomNamesVisible = true;

Generate();
