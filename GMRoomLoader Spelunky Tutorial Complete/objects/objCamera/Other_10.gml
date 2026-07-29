/// @desc Methods

/// @desc Zoom out and center on the full dungeon, with some padding around the edges.
FocusOnDungeon = function() {
	// Pad the dungeon bounds so the camera doesn't sit flush against the border
	var _pad = TILE_SIZE * 2;
	var _paddedWidth = objDungeon.width + (_pad * 2);
	var _paddedHeight = objDungeon.height + (_pad * 2);
	
	// Pick the zoom that fits the larger axis
	var _zoom = max(_paddedWidth / RESOLUTION_WIDTH, _paddedHeight / RESOLUTION_HEIGHT);
	var _cameraWidth = RESOLUTION_WIDTH * _zoom;
	var _cameraHeight = RESOLUTION_HEIGHT * _zoom;
	camera_set_view_size(camera, _cameraWidth, _cameraHeight);
	
	// Center on the dungeon
	var _x = -_pad + (_paddedWidth / 2) - (_cameraWidth / 2);
	var _y = -_pad + (_paddedHeight / 2) - (_cameraHeight / 2);
	camera_set_view_pos(camera, _x, _y);
};

/// @desc Track the player at 1:1 zoom, clamped to the dungeon bounds so the camera never leaves it.
/// @param {Bool} snap Whether to snap to the target position instantly instead of smoothing. [Default: false]
FollowPlayer = function(_snap = false) {
	// Don't try to follow the player if it doesn't exist
	if (not instance_exists(objPlayer)) return;
	
	camera_set_view_size(camera, RESOLUTION_WIDTH, RESOLUTION_HEIGHT);
	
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

/// @desc Reframes the camera on the current dungeon: snaps to the player if following, otherwise zooms out
/// and centers on the full dungeon.
Refresh = function() {
	if (followingPlayer) {
		FollowPlayer(true);
	}
	else {
		FocusOnDungeon();
	}
};
