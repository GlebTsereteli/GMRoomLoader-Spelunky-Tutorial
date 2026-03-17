
// Enable camera
view_visible[0] = true;
view_enabled[0] = true;

// Zoom to fit the larger padded side of the dungeon
var _pad = TILE_SIZE * 1;
var _paddedW = DUNGEON_W + (_pad * 2);
var _paddedH = DUNGEON_H + (_pad * 2);

var _zoom = max(_paddedW / RESOLUTION_W, _paddedH / RESOLUTION_H);
var _camW = RESOLUTION_W * _zoom;
var _camH = RESOLUTION_H * _zoom;
camera_set_view_size(CAM, _camW, _camH);

// Center on the dungeon
var _x = -_pad + (_paddedW / 2) - (_camW / 2);
var _y = -_pad + (_paddedH / 2) - (_camH / 2);
camera_set_view_pos(CAM, _x, _y);
