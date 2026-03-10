
function CameraMethods() {
	UpdateSize = function() {
		var _w = RESOLUTION_W / zoom.current;
		var _h = RESOLUTION_H / zoom.current;
		camera_set_view_size(CAM, _w, _h);
	};
	UpdatePos = function() {
		var _x = x - CAM_HALFW;
		var _y = y - CAM_HALFH;
		camera_set_view_pos(CAM, _x, _y);
	};
	Follow = function(_snap = false) {
		var _step = max(lerpStep, _snap);
		x = lerp(x, target.x, _step);
		y = lerp(y, target.y, _step);
		UpdatePos();
	};
}
