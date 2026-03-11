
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
		static _levels = tag_get_asset_ids("Level", asset_room);
		
		for (var _angle = 0; _angle < 360; _angle += 90) {
			var _checkX = x + lengthdir_x(doorOpenRange, _angle);
			var _checkY = y + lengthdir_y(doorOpenRange, _angle);
			
			var _door = instance_place(_checkX, _checkY, objDoor);
			if (_door != noone) {
				var _roomX = (floor(x / ROOM_SIZE) * ROOM_SIZE) + lengthdir_x(ROOM_SIZE, _angle);
				var _roomY = (floor(y / ROOM_SIZE) * ROOM_SIZE) + lengthdir_y(ROOM_SIZE, _angle);
				
				// load a random room
				var _room = method_call(choose, _levels);
				var _payload = RoomLoader.Load(_room, _roomX, _roomY);
				
				// destroy neighbor doors
				var _doorsData = RoomLoader.DataGetInstances(_room, objDoor);
				array_foreach(_doorsData, method({_payload}, function(_doorData) {
					with (_payload.GetInstance(_doorData.id)) {
						var _nextDoor = collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_right + 1, bbox_bottom + 1, objDoor, false, true);
						if (_nextDoor != noone) {
							instance_destroy();
							instance_destroy(_nextDoor);
						}
					}
				}));
				
				break;
			}
		}
	};
}
