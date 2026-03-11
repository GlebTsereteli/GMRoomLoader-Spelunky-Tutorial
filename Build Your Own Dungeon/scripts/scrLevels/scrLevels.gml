
function SpawnLevel(_room, _x, _y) {
	var _w = RoomLoader.DataGetWidth(_room);
	var _h = RoomLoader.DataGetHeight(_room);
	
	return instance_create_depth(_x, _y, 0, objLevel, {
		image_xscale: _w,
		image_yscale: _h,
		payload: RoomLoader.Load(_room, _x, _y),
		centerX: _x + (_w / 2),
		centerY: _y + (_h / 2),
	});
}
