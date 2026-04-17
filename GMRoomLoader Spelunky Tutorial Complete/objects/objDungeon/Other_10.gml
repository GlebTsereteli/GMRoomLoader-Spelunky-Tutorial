/// @desc Methods

Generate = function() {
	static _GetFreeWall = function(_walls) {
		for (var _i = 0; _i < array_length(_walls); _i++) {
			with (_walls[_i]) {
				if (not place_meeting(x, y - 1, other.blockers)) {
					return id;
				}
			}
		}
		return noone;
	};
	
	// Track path rooms for spawning player and doors
	var _pathRooms = [];
	
	#region Create border around the dungeon
	
	var _layer = "Border";
	
	// Top and bottom rows
	for (var _col = 0; _col < DUNGEON_COLS * ROOM_COLS; _col++) {
	    instance_create_layer(_col * TILE_SIZE, -TILE_SIZE, _layer, objBorder);
	    instance_create_layer(_col * TILE_SIZE, DUNGEON_H, _layer, objBorder);
	}

	// Left and right columns + corners
	for (var _row = -1; _row <= DUNGEON_ROWS * ROOM_ROWS; _row++) {
	    instance_create_layer(-TILE_SIZE, _row * TILE_SIZE, _layer, objBorder);
	    instance_create_layer(DUNGEON_W, _row * TILE_SIZE, _layer, objBorder);
	}
	
	#endregion
	#region Initialize a 2D grid of room data
	
	rooms = array_create(DUNGEON_COLS);
	for (var _col = 0; _col < DUNGEON_COLS; _col++) {
		rooms[_col] = array_create(DUNGEON_ROWS);
		for (var _row = 0; _row < DUNGEON_ROWS; _row++) {
			// Default to Side rooms, off the main path
			rooms[_col][_row] = {
				type: ROOM_SIDE, 
				asset: ArrayGetRandom(assets[$ ROOM_SIDE]), // Grab a random side room
				col: _col,
				row: _row,
				payload: undefined,
			};
		}
	}
	
	#endregion
	#region Generate main path
	
	path = [];
	
	// Pick a random column to start from on the first row
	var _entryCol = irandom(DUNGEON_COLS - 1);
	
	// Track the previous room asset used to not repeat the same one twice
	var _prevAsset = undefined;
	
	for (var _row = 0; _row < DUNGEON_ROWS; _row++) {
		var _onFirstRow = (_row == 0);
		var _onLastRow = (_row == DUNGEON_ROWS - 1);
		
		// Pick a random column to walk to and drop down from at the end of this row
		var _exitCol = irandom(DUNGEON_COLS - 1);
		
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
				if (_hasCeiling and _hasFloor) {
					type = ROOM_LRUD;
				}
				else if (_hasFloor) {
					type = ROOM_LRD;
				}
				else if (_hasCeiling) {
					type = ROOM_LRU;
				}
				
				// Assign unique room asset (don't repeat twice)
				do {
					asset = ArrayGetRandom(other.assets[$ type]);
				}
				until (asset != _prevAsset)
				_prevAsset = asset;
				
				// Track path rooms
				array_push(_pathRooms, self);
			}
			
			// Add point to debug path
			array_push(path, {
				x: (_col * ROOM_W) + (ROOM_W / 2),
				y: (_row * ROOM_H) + (ROOM_H / 2),
			});
		}
		
		// The exit of this row becomes the entry of the next
		_entryCol = _exitCol;
	}
	
	#endregion
	#region Load rooms using GMRoomLoader
	
	var _prevPathAsset = undefined;
	for (var _col = 0; _col < DUNGEON_COLS; _col++) {
		for (var _row = 0; _row < DUNGEON_ROWS; _row++) {
			with (rooms[_col][_row]) {
				// Calculate position
				var _x = _col * ROOM_W;
				var _y = _row * ROOM_H;
				
				// 50% chance to mirror any room horizontally
				if (choose(true, false)) {
					_x += ROOM_W;
					RoomLoader.Mirror();
				}
				
				// 50% chance to flip LRUD rooms vertically
				if ((type == ROOM_LRUD) and choose(true, false)) {
					_y += ROOM_H;
					RoomLoader.Flip();
				}
				
				// Load room and store payload to clean up later
				payload = RoomLoader.Load(asset, _x, _y);
			}
		}
	}
	
	#endregion
	#region Spawn player & entrance
	
	var _walls = array_first(_pathRooms).payload.GetInstances(objWall);
	array_shuffle_ext(_walls);
	
	with (_GetFreeWall(_walls)) {
		var _x = mean(bbox_left, bbox_right);
		instance_create_layer(_x, bbox_top, "Player", objPlayer);
		
		var _y = bbox_top - TILE_SIZE;
		instance_create_layer(bbox_left, _y, "Walls", objEntrance);
	}
	
	#endregion
	#region Spawn exit
	
	var _walls = array_last(_pathRooms).payload.GetInstances(objWall);
	array_sort(_walls, function(_a, _b) {
		return sign(_b.y - _a.y);
	});
	
	with (_GetFreeWall(_walls)) {
		var _y = bbox_top - TILE_SIZE;
		instance_create_layer(bbox_left, _y, "Walls", objExit);
	}
	
	#endregion
	#region Keep 30% of possible spikes
	
	var _destroyChance = 0.7; // Percentage from 0 to 1: 70%
	with (objSpike) {
		if (random(1) < _destroyChance) {
			instance_destroy();
		}
	}
	
	#endregion
	#region Spawn coins
	
	var _spawnChance = 0.15; // Percentage from 0 to 1: 15%
	with (objWall) {
		if (random(1) > _spawnChance) continue;
		if (place_meeting(x, y - 1, other.blockers)) continue;
		
		var _x = mean(bbox_left, bbox_right);
		var _y = y - (TILE_SIZE / 2);
		instance_create_layer(_x, _y, "Walls", objCoin);
	}
	
	#endregion
};
Regenerate = function() {
	Cleanup();
	Generate();
	objCamera.Refresh();
};
Cleanup = function() {
	// Clean up loaded rooms without destroying shared layers
	for (var _col = 0; _col < DUNGEON_COLS; _col++) {
		for (var _row = 0; _row < DUNGEON_ROWS; _row++) {
			rooms[_col][_row].payload.Cleanup(false);
		}
	}
	
	// Destroy spawnables
	array_foreach(spawnables, function(_object) {
		instance_destroy(_object);
	});
};
