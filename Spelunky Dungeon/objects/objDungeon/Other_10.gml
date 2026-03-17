/// @desc Methods

CreateBorder = function() {
	var _layer = "Walls";
	
	// Top and bottom rows
	for (var _col = 0; _col < DUNGEON_SIZE * ROOM_W_TILES; _col++) {
	    instance_create_layer(_col * TILE_SIZE, -TILE_SIZE, _layer, objBlock);
	    instance_create_layer(_col * TILE_SIZE, DUNGEON_SIZE * ROOM_H_WORLD, _layer, objBlock);
	}

	// Left and right columns + corners
	for (var _row = -1; _row <= DUNGEON_SIZE * ROOM_H_TILES; _row++) {
	    instance_create_layer(-TILE_SIZE, _row * TILE_SIZE, _layer, objBlock);
	    instance_create_layer(DUNGEON_SIZE * ROOM_W_WORLD, _row * TILE_SIZE, _layer, objBlock);
	}
};
Generate = function() {
	#region Initialize a 2D grid of room data
	
	rooms = array_create_ext(DUNGEON_SIZE, function() {
	    return array_create_ext(DUNGEON_SIZE, function() {
			return {
				type: ROOM_SIDE, // Default to Side rooms, off the main path
				asset: undefined,
			};
		});
	});
	
	#endregion
	#region Generate main path
	
	path = [];
	
	// Pick a random column to start from on the first row
	var _entryCol = irandom(DUNGEON_SIZE - 1);
	
	for (var _row = 0; _row < DUNGEON_SIZE; _row++) {
		var _onFirstRow = (_row == 0);
		var _onLastRow = (_row == DUNGEON_SIZE - 1);
		
		// Pick a random column to walk to and drop down from at the end of this row
		var _exitCol = irandom(DUNGEON_SIZE - 1);
		
		// Walk direction along the row: left or right depending on entry vs exit
		var _dir = (_exitCol >= _entryCol) ? 1 : -1;
		
		// Walk each room along this row, from entry column to exit column
		for (var _col = _entryCol; _col != _exitCol + _dir; _col += _dir) {
			// Did we drop into this row here? (not the first row, and this is where we entered)
			var _hasCeiling = (not _onFirstRow and (_col == _entryCol));
			
			// Do we drop out of this row here? (not the last row, and this is where we exit)
			var _hasFloor = (not _onLastRow and (_col == _exitCol));
			
			// Pick the room type based on which passages it needs
			with (rooms[_col][_row]) {
				type = ROOM_LR;
				if (_hasCeiling and _hasFloor) type = ROOM_LRUD;
				else if (_hasFloor) type = ROOM_LRD;
				else if (_hasCeiling) type = ROOM_LRU;
			}
			
			// [@TEMP] Add point to debug path
			array_push(path, {
				x: (_col * ROOM_W_WORLD) + (ROOM_W_WORLD / 2),
				y: (_row * ROOM_H_WORLD) + (ROOM_H_WORLD / 2),
			});
		}
		
		// The exit of this row becomes the entry of the next
		_entryCol = _exitCol;
	}
	
	#endregion
	#region Load rooms using GMRoomLoader
	
	payloads = [];
	
	for (var _col = 0; _col < DUNGEON_SIZE; _col++) {
		for (var _row = 0; _row < DUNGEON_SIZE; _row++) {
			var _room = rooms[_col][_row];
			
			// Grab a random room asset
			var _type = "Room" + _room.type;
			var _assets = tag_get_asset_ids(_type, asset_room);
			_room.asset = method_call(choose, _assets);
			
			// Calculate position
			var _x = _col * ROOM_W_WORLD;
			var _y = _row * ROOM_H_WORLD;
			
			// 50% chance to mirror room horizontally
			if (choose(true, false)) {
				_x += ROOM_W_WORLD;
				RoomLoader.Mirror();
			}
			
			// Load and store payload to clean up later
			var _payload = RoomLoader.Load(_room.asset, _x, _y);
			array_push(payloads, _payload);
		}
	}
	
	#endregion
};
Cleanup = function() {
	array_foreach(payloads, function(_payload) {
		_payload.Cleanup();
	});
};
