/// @desc Methods

FocusOnDungeon = function() {
	// Zoom to fit the larger padded side of the dungeon
	var _pad = TILE_SIZE * 2;
	var _paddedW = objDungeon.width + (_pad * 2);
	var _paddedH = objDungeon.height + (_pad * 2);
	
	var _zoom = max(_paddedW / RESOLUTION_W, _paddedH / RESOLUTION_H);
	var _camW = RESOLUTION_W * _zoom;
	var _camH = RESOLUTION_H * _zoom;
	camera_set_view_size(CAM, _camW, _camH);
	
	// Center on the dungeon
	var _x = -_pad + (_paddedW / 2) - (_camW / 2);
	var _y = -_pad + (_paddedH / 2) - (_camH / 2);
	camera_set_view_pos(CAM, _x, _y);
};
FollowPlayer = function(_snap = false) {
	camera_set_view_size(CAM, RESOLUTION_W, RESOLUTION_H);
	
	// Grab the target player position, clamped inside the dungeon
	var _targetX = clamp(objPlayer.x - CAM_HALFW, -TILE_SIZE, objDungeon.width + TILE_SIZE - CAM_W);
	var _targetY = clamp(mean(objPlayer.bbox_top, objPlayer.bbox_bottom) - CAM_HALFH, -TILE_SIZE, objDungeon.height + TILE_SIZE - CAM_H);
	
	// Lerp towards the target position
	var _step = max(0.15, _snap);
	var _x = lerp(CAM_X1, _targetX, _step);
	var _y = lerp(CAM_Y1, _targetY, _step);
	camera_set_view_pos(CAM, _x, _y);
};
Refresh = function() {
	if (followingPlayer) {
		FollowPlayer(true);
	}
	else {
		FocusOnDungeon();
	}
};
