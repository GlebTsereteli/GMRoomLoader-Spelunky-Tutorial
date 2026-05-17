/// @desc Methods

/// @desc Track the player at 1:1 zoom, clamped to the dungeon bounds so the camera never leaves it.
/// @param {Bool} snap Whether to snap to the target position instantly instead of smoothing. [Default: false]
FollowPlayer = function(_snap = false) {
	camera_set_view_size(camera, RESOLUTION_WIDTH, RESOLUTION_HEIGHT);
	
	var _width = camera_get_view_width(camera);
	var _height = camera_get_view_height(camera);
	
	// Grab the target player position, clamped inside the dungeon
	var _targetX = objPlayer.x - (_width / 2);
	_targetX = clamp(_targetX, 0, room_width - _width);
	
	var _targetY = mean(objPlayer.bbox_top, objPlayer.bbox_bottom) - (_height / 2);
	_targetY = clamp(_targetY, 0, room_height- _height);
	
	// Lerp towards the target. The step is 1 if snapped (instant), otherwise 0.15 (smooth)
	var _step = max(0.15, _snap);
	var _x = lerp(camera_get_view_x(camera), _targetX, _step);
	var _y = lerp(camera_get_view_y(camera), _targetY, _step);
	camera_set_view_pos(camera, _x, _y);
};