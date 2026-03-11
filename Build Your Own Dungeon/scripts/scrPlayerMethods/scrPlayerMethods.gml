
function PlayerMethods() {
	Move = function() {
		var _inputX = keyboard_check(ord("D")) - keyboard_check(ord("A"));
		var _inputY = keyboard_check(ord("S")) - keyboard_check(ord("W"));
		if ((_inputX == 0) and (_inputY == 0)) return;
		
		var _dir = point_direction(0, 0, _inputX, _inputY);
		var _speedX = lengthdir_x(moveSpeed, _dir);
		var _speedY = lengthdir_y(moveSpeed, _dir);
		move_and_collide(_speedX, _speedY, objWall, moveSpeed);
	};
	OpenDoors = function() {
		for (var _angle = 0; _angle < 360; _angle += 90) {
			var _doorX = x + lengthdir_x(doorOpenRange, _angle);
			var _doorY = y + lengthdir_y(doorOpenRange, _angle);
			
			var _door = instance_place(_doorX, _doorY, objDoor);
			if (_door == noone) continue;
			
			// load a random room
			var _currentLevel = instance_position(x, y, objLevel);
			var _room = method_call(choose, global.levels);
			var _roomX = _currentLevel.x;
			var _roomY = _currentLevel.y;
			var _snapX = floor(x / LEVEL_SIZE) * LEVEL_SIZE;
			var _snapY = floor(y / LEVEL_SIZE) * LEVEL_SIZE;
			
			switch (_angle) {
			    case 0: {
					_roomX += _currentLevel.sprite_width;
					_roomY = _snapY;
					break;
				}
			    case 90: {
					_roomX = _snapX;
					_roomY -= RoomLoader.DataGetHeight(_room);
					break;
				}
			    case 180: {
					_roomX -= RoomLoader.DataGetWidth(_room);
					_roomY = _snapY;
					break;
				}
			    case 270: {
					_roomX = _snapX;
					_roomY += _currentLevel.sprite_height;
					break;
				}
			}
			
			var _level = SpawnLevel(_room, _roomX, _roomY);
			
			// destroy neighbor doors
			array_foreach(_level.payload.GetInstances(), function(_inst) {
				with (_inst) {
					if (object_index != objDoor) return;
					
					var _neighborDoor = collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_right + 1, bbox_bottom + 1, objDoor, false, true);
					if (_neighborDoor != noone) {
						instance_destroy();
						instance_destroy(_neighborDoor);
					}
				}
			});
			
			break;
		}
	};
}
