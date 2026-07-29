/// @desc Methods

#region Core

/// @desc Builds a full dungeon: a bordered grid of rooms with a snaking main path from top to bottom,
/// populated with a player, exit, spikes, and coins.
Generate = function() {
	#region Create border around the dungeon
	
	// Wrap the dungeon in solid blocks so the player can't escape through room openings
	// that happen to land on the outer edges
	var _layer = "Walls";
	
	// Top and bottom rows
	for (var _col = 0; _col < cols * ROOM_COLS; _col++) {
		var _x = _col * TILE_SIZE;
		instance_create_layer(_x, -TILE_SIZE, _layer, objBorder);
		instance_create_layer(_x, height, _layer, objBorder);
	}
	
	// Left and right columns + corners
	for (var _row = -1; _row <= rows * ROOM_ROWS; _row++) {
		var _y = _row * TILE_SIZE;
		instance_create_layer(-TILE_SIZE, _y, _layer, objBorder);
		instance_create_layer(width, _y, _layer, objBorder);
	}
	
	#endregion
	#region Initialize a 2D grid of room objects
	
	rooms = array_create(cols);
	for (var _col = 0; _col < cols; _col++) {
		rooms[_col] = array_create(rows);
		for (var _row = 0; _row < rows; _row++) {
			var _x = _col * ROOM_WIDTH;
			var _y = _row * ROOM_HEIGHT;
			rooms[_col][_row] = instance_create_depth(_x, _y, 0, objRoom, {
				type: ROOM_SIDE,
				asset: GetRandomRoom(ROOM_SIDE),
				col: _col,
				row: _row,
				payload: undefined,
			});
		}
	}
	
	#endregion
	#region Generate main path
	
	// Build a snaking path from the top of the dungeon to the bottom.
	// On each row, walk horizontally from an entry column to an exit column,
	// then drop down into the next row. Rooms along this walk get assigned
	// the correct type (LR, LRU, LRD, LRUD) based on which openings they need
	
	// Track path rooms for spawning player and entrance/exit
	var _pathRooms = [];
	
	// Pick a random column to start from on the first row
	var _entryCol = irandom(cols - 1);
	
	// Track the previous room asset so it isn't picked twice in a row
	var _prevAsset = undefined;
	
	// Reset the debug path overlay for this generation
	debug.path = [];
	
	for (var _row = 0; _row < rows; _row++) {
		var _onFirstRow = (_row == 0);
		var _onLastRow = (_row == rows - 1);
		
		// Pick a random column to walk to and drop down from at the end of this row
		var _exitCol = irandom(cols - 1);
		
		// Walk direction along the row: left or right depending on entry vs exit
		var _dir = (_exitCol >= _entryCol) ? 1 : -1;
		
		// Walk each room along this row, from entry column to exit column
		for (var _col = _entryCol; _col != _exitCol + _dir; _col += _dir) {
			// Did we drop into this row here? (not the first row, and this is where we entered)
			var _cameFromAbove = (not _onFirstRow and (_col == _entryCol));
			
			// Will we drop out of this row here? (not the last row, and this is where we exit)
			var _droppingDown = (not _onLastRow and (_col == _exitCol));
			
			// Pick the room type based on whether we came from above and/or are dropping down
			with (rooms[_col][_row]) {
				type = ROOM_LR;
				if (_cameFromAbove and _droppingDown) {
					type = ROOM_LRUD;
				}
				else if (_droppingDown) {
					type = ROOM_LRD;
				}
				else if (_cameFromAbove) {
					type = ROOM_LRU;
				}
				
				// Pick a random asset for this room type, re-rolling if it matches the previous room
				// so the player doesn't walk through two identical rooms in a row
				do {
					asset = other.GetRandomRoom(type);
				}
				until (asset != _prevAsset)
				_prevAsset = asset;
				
				// Track this room for spawning the player (first) and exit (last)
				array_push(_pathRooms, self);
			}
			
			// Record the center of this room for the debug path overlay
			array_push(debug.path, {
				x: (_col * ROOM_WIDTH) + (ROOM_WIDTH / 2),
				y: (_row * ROOM_HEIGHT) + (ROOM_HEIGHT / 2),
			});
		}
		
		// The exit column of this row becomes the entry column for the next row
		_entryCol = _exitCol;
	}
	
	#endregion
	#region Load rooms using GMRoomLoader
	
	// Load every room into the world. Rooms are randomly mirrored/flipped to add visual variety
	// without needing to create separate variants.
	// Mirroring shifts the anchor by ROOM_WIDTH, and flipping LRUD rooms shifts it by ROOM_HEIGHT,
	// because the transform pivots around the top-left origin
	with (objRoom) {
		var _x = x;
		var _y = y;
		
		// 50% chance to mirror any room horizontally
		if (choose(true, false)) {
			_x += ROOM_WIDTH;
			RoomLoader.Mirror(); // @GMRoomLoader
		}
		
		// 50% chance to flip LRUD rooms vertically
		if ((type == ROOM_LRUD) and choose(true, false)) {
			_y += ROOM_HEIGHT;
			RoomLoader.Flip(); // @GMRoomLoader
		}
		
		// Load room and store payload for cleanup and wall spawning
		payload = RoomLoader.Load(asset, _x, _y); // @GMRoomLoader
	}
	
	#endregion
	#region Spawn player & entrance
	
	// Grab all walls in the first path room and shuffle them for a random pick
	var _walls = array_first(_pathRooms).payload.GetInstances(objWall); // @GMRoomLoader
	array_shuffle_ext(_walls);
	
	// Find a wall with empty space above it, then spawn the player and entrance on top
	with (GetFreeWall(_walls)) {
		var _x = mean(bbox_left, bbox_right);
		
		// Spawn the player centered horizontally on top of the wall
		instance_create_layer(_x, bbox_top, "Player", objPlayer);
		
		// Spawn the entrance one tile above the wall
		instance_create_layer(_x, bbox_top, "Walls", objEntrance);
	}
	
	#endregion
	#region Spawn exit
	
	// Grab all walls in the last path room and sort them bottom-to-top so the exit spawns as low as possible
	var _walls = array_last(_pathRooms).payload.GetInstances(objWall); // @GMRoomLoader
	array_sort(_walls, function(_a, _b) {
		return sign(_b.y - _a.y);
	});
	
	// Find the lowest wall with empty space above it, then spawn the exit one tile above it
	with (GetFreeWall(_walls)) {
		var _x = mean(bbox_left, bbox_right);
		instance_create_layer(_x, bbox_top, "Walls", objExit);
	}
	
	#endregion
	#region Thin out spikes
	
	// Room layouts include every possible spike position. Roll 'spikeChance' to thin them out
	// so difficulty stays tunable without re-creating rooms
	with (objSpike) {
		if (random(100) > other.spikeChance) {
			instance_destroy();
		}
	}
	
	#endregion
	#region Spawn coins
	
	// For each wall, roll 'coinChance' to spawn a coin floating above it.
	// Skip walls that are blocked from above
	with (objWall) {
		if (random(100) > other.coinChance) continue;
		if (place_meeting(x, bbox_top - 1, other.blockers)) continue;
		
		var _x = mean(bbox_left, bbox_right);
		var _y = bbox_top - (TILE_SIZE / 2);
		instance_create_layer(_x, _y, "Coins", objCoin);
	}
	
	#endregion
};

/// @desc Cleans up the current dungeon, generates a new one, and reframes the camera.
Regenerate = function() {
	Cleanup();
	Generate();
	objCamera.Refresh();
};

/// @desc Recalculates the dungeon's pixel width and height from cols and rows.
RefreshDimensions = function() {
	width = cols * ROOM_WIDTH;
	height = rows * ROOM_HEIGHT;
};

/// @desc Destroys the current dungeon: unloads each room's payload, destroys room instances, and all spawnables.
Cleanup = function() {
	with (objRoom) {
		payload.Cleanup();
		instance_destroy();
	}
	
	array_foreach(spawnables, function(_object) {
		instance_destroy(_object);
	});
};

#endregion
#region Getters

/// @desc Returns a random room asset of the given type.
/// @param {String} type The room type constant (ROOM_LR, ROOM_LRU, ROOM_LRD, ROOM_LRUD, ROOM_SIDE).
/// @returns {Asset.GMRoom}
GetRandomRoom = function(_type) {
	var _rooms = assets[$ _type];
	return _rooms[irandom(array_length(_rooms) - 1)];
};

/// @desc Returns the first wall in the given array with empty space directly above it, or noone if none exist.
/// Used to find valid spawn spots for the player, entrance, and exit.
/// @param {Array<Id.Instance>} walls The array of wall instances to check.
/// @returns {Id.Instance}
GetFreeWall = function(_walls) {
	for (var _i = 0; _i < array_length(_walls); _i++) {
		with (_walls[_i]) {
			if (not place_meeting(x, bbox_top - 1, other.blockers)) {
				return id;
			}
		}
	}
	
	return noone;
};


#endregion
#region Debug

/// @desc Toggles the debug overlay view with live-editable config sliders and visual toggles.
ToggleDebugView = function() {
	if (is_debug_overlay_open()) {
		show_debug_overlay(false);
	}
	else {
		if (debug.view != undefined) {
			dbg_view_delete(debug.view);
		}
		
		debug.view = dbg_view("Dungeon", true, 10, 29, 400, 485);
		
		dbg_section("Configuration"); {
			dbg_slider_int(ref_create(debug, "cols"), 2, 10, "Columns");
			dbg_slider_int(ref_create(debug, "rows"), 2, 10, "Rows");
			
			dbg_slider_int(ref_create(debug, "coinChance"), 0, 100, "Coin Chance"); dbg_same_line(); dbg_text("%");
			dbg_slider_int(ref_create(debug, "spikeChance"), 0, 100, "Spike Chance"); dbg_same_line(); dbg_text("%");
		}
		dbg_section("Debug Visuals"); {
			dbg_checkbox(ref_create(debug, "gridVisible"), "Grid");
			dbg_checkbox(ref_create(debug, "pathVisible"), "Path");
			dbg_checkbox(ref_create(debug, "roomNamesVisible"), "Room Names");
		}
		dbg_section("Controls"); {
			dbg_text_separator("General");
				dbg_text("[F1]: Toggle the debug controls window");
				dbg_text("[R]: Regenerate the dungeon");
				dbg_text("[1]: Toggle debug grid drawing");
				dbg_text("[2]: Toggle debug path drawing");
				dbg_text("[3]: Toggle debug room names drawing");
				dbg_text("[C]: Toggle Dungeon Overview/Player Follow camera");
			dbg_text_separator("Player");
				dbg_text("[A/D]: Move left/right");
				dbg_text("[Space]: Jump");
				dbg_text("[E]: Exit (when touching objExit)");
				dbg_text("[T]: Debug teleport to mouse");
		}
	}
};

#endregion
