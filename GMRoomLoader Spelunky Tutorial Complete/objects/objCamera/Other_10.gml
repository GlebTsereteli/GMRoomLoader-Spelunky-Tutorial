/// @desc Methods

/// @desc Zoom out and center on the full dungeon, with some padding around the edges.
FocusOnDungeon = function() {
	// Pad the dungeon bounds so the camera doesn't sit flush against the border
	var _pad = TILE_SIZE * 2;
	var _paddedW = objDungeon.width + (_pad * 2);
	var _paddedH = objDungeon.height + (_pad * 2);
	
	// Pick the zoom that fits the larger axis
	var _zoom = max(_paddedW / RESOLUTION_W, _paddedH / RESOLUTION_H);
	var _camW = RESOLUTION_W * _zoom;
	var _camH = RESOLUTION_H * _zoom;
	camera_set_view_size(camera, _camW, _camH);
	
	// Center on the dungeon
	var _x = -_pad + (_paddedW / 2) - (_camW / 2);
	var _y = -_pad + (_paddedH / 2) - (_camH / 2);
	camera_set_view_pos(camera, _x, _y);
};

/// @desc Track the player at 1:1 zoom, clamped to the dungeon bounds so the camera never leaves it.
/// @param {Bool} snap Whether to snap to the target position instantly instead of smoothing. [Default: false]
FollowPlayer = function(_snap = false) {
	camera_set_view_size(camera, RESOLUTION_W, RESOLUTION_H);
	
	var _width = camera_get_view_width(camera);
	var _height = camera_get_view_height(camera);
	
	// Grab the target player position, clamped inside the dungeon
	var _targetX = objPlayer.x - (_width / 2);
	_targetX = clamp(_targetX, -TILE_SIZE, objDungeon.width + TILE_SIZE - _width);
	
	var _targetY = mean(objPlayer.bbox_top, objPlayer.bbox_bottom) - (_height / 2);
	_targetY = clamp(_targetY, -TILE_SIZE, objDungeon.height + TILE_SIZE - _height);
	
	// Lerp towards the target. The step is 1 if snapped (instant), otherwise 0.15 (smooth)
	var _step = max(0.15, _snap);
	var _x = lerp(camera_get_view_x(camera), _targetX, _step);
	var _y = lerp(camera_get_view_y(camera), _targetY, _step);
	camera_set_view_pos(camera, _x, _y);
};

/// @desc Reframes the camera on the current dungeon.
/// Called after objDungeon's Regenerate(). Snaps if we were following the player.
Refresh = function() {
	if (followingPlayer) {
		FollowPlayer(true);
	}
	else {
		FocusOnDungeon();
	}
};
