/// @desc Draw debug

// Draw grid
if (debug.grid) {
	draw_set_color(#DDE3F0);
	for (var _col = 0; _col <= cols; _col++) {
	    var _x = _col * ROOM_W;
	    draw_line_width(_x, 0, _x, height, 4);
	}
	for (var _row = 0; _row <= rows; _row++) {
	    var _y = _row * ROOM_H;
	    draw_line_width(0, _y, width, _y, 4);
	}
}

// Draw path
if (debug.path) {
	draw_set_color(#F2C200);
	// Draw a line between each pair of adjacent path points (stopping one short to avoid overflow)
	for (var _i = 0; _i < array_length(path) - 1; _i++) {
	    var _a = path[_i];
	    var _b = path[_i + 1];
	    draw_line_width(_a.x, _a.y, _b.x, _b.y, 8);
	}
	draw_set_color(c_white);
}

// Draw room names
if (debug.roomNames) {
	draw_set_font(fntGeneral);
	var _offset = 16;
	for (var _col = 0; _col < cols; _col++) {
	    for (var _row = 0; _row < rows; _row++) {
	        var _x = (_col * ROOM_W) + _offset;
	        var _y = (_row * ROOM_H) + _offset;
	        draw_text(_x, _y, room_get_name(rooms[_col][_row].asset));
	    }
	}
}
