/// @desc Initialize

randomize();

// Initialize methods
event_user(0);

#region Core

// Configuration
cols = 4;
rows = 4;
coinChance = 20; // Percentage from 0 to 100
spikeChance = 30; // Percentage from 0 to 100

width = undefined; // Dungeon width in pixels
height = undefined; // Dungeon height in pixels

RefreshDimensions();

// Storage
rooms = undefined;
path = undefined;

// Parse room assets from tags
assets = {};
array_foreach(ROOM_TYPES, function(_type) {
	var _tag = "Room" + _type;
	assets[$ _type] = tag_get_asset_ids(_tag, asset_room);
});

// Parse blocker and spawnable objects from tags
blockers = tag_get_asset_ids("Blocker", asset_object);
spawnables = tag_get_asset_ids("Spawnable", asset_object);

#endregion
#region Debug

debug = {
	// Flags
	grid: true,
	path: true,
	roomNames: true,
	
	// View + tracked variable names for live regeneration
	view: undefined,
	trackedVarNames: ["rows", "cols", "coinChance", "spikeChance"],
};

// Collect tracked variables
array_foreach(debug.trackedVarNames, function(_varName) {
	debug[$ _varName] = self[$ _varName];
});

#endregion

// Start by generating the dungeon
Generate();
