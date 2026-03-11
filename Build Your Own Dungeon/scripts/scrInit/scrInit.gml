
function InitGame() {
	// window size
	var _scale = 2;
	var _w = RESOLUTION_W * _scale;
	var _h = RESOLUTION_H * _scale;
	window_set_size(_w, _h);
	window_center();
	
	// initialize room data
	global.levels = tag_get_asset_ids("Level", asset_room);
	RoomLoader.DataInitArray(global.levels);
	
	// start game
	randomize();
	room_goto(rmGame);
}
