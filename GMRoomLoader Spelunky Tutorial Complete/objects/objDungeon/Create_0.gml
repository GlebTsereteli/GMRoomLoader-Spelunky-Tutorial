/// @desc Initialization

// Methods live in User Event 0 to keep the Create event focused on data setup
event_user(0);

#region Core

// Configuration
cols = 4; // Dungeon width in rooms
rows = 4; // Dungeon height in rooms
coinChance = 20; // Percentage from 0 to 100
spikeChance = 25; // Percentage from 0 to 100

width = undefined; // Dungeon width in pixels
height = undefined; // Dungeon height in pixels
RefreshDimensions(); // Calculate width/height from cols/rows

rooms = undefined; // 2D array of objRoom instances, indexed [col][row]. Populated by Generate()

// Group room assets by type, pulled from asset tags ("RoomLR", "RoomLRU", etc.).
// New room variations can be added just by tagging them
assets = {};
array_foreach(ROOM_TYPES, function(_type) {
	var _tag = "Room" + _type;
	assets[$ _type] = tag_get_asset_ids(_tag, asset_room);
});

blockers = tag_get_asset_ids("Blocker", asset_object); // Treated as "solid above" by GetFreeWall() when picking spawn spots
spawnables = tag_get_asset_ids("Spawnable", asset_object); // Destroyed during Cleanup() so the next Generate() starts clean

#endregion
#region Debug

debug = {
	// Array of {x, y} points along the main path, used for the visual overlay
	path: undefined, 
	
	// Overlay toggles (bound to keys 1/2/3)
	gridVisible: true,
	pathVisible: true,
	roomNamesVisible: true,
	
	// Debug view handle + names of tracked config variables for live regeneration
	view: undefined,
	trackedVarNames: ["rows", "cols", "coinChance", "spikeChance"],
};

// Mirror each tracked variable onto the debug struct so sliders edit copies,
// causing the dungeon to Regenerate() automatically when you change a value
array_foreach(debug.trackedVarNames, function(_varName) {
	debug[$ _varName] = self[$ _varName];
});

#endregion

// Start by generating the dungeon
Generate();

// Show debug controls panel
ToggleDebugView();
