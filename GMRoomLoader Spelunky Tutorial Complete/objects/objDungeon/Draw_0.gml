/// @desc Draw debug

// Grid. Draw vertical and horizontal lines between each row and column
if (debug.gridVisible) {
	draw_set_color(#DDE3F0);
	for (var _col = 0; _col <= cols; _col++) {
	    var _x = _col * ROOM_WIDTH;
	    draw_line_width(_x, 0, _x, height, 4);
	}
	for (var _row = 0; _row <= rows; _row++) {
	    var _y = _row * ROOM_HEIGHT;
	    draw_line_width(0, _y, width, _y, 4);
	}
}

// Path. Draw a line between each pair of adjacent path points (stopping one short to avoid overflow)
if (debug.pathVisible) {
	draw_set_color(#F2C200);
	for (var _i = 0; _i < array_length(debug.path) - 1; _i++) {
	    var _a = debug.path[_i];
	    var _b = debug.path[_i + 1];
	    draw_line_width(_a.x, _a.y, _b.x, _b.y, 8);
	}
	draw_set_color(c_white);
}

// Room names. Draw each room's asset name in its top-left corner
if (debug.roomNamesVisible) {
	draw_set_font(fntGeneral);
	var _offset = 16;
	for (var _col = 0; _col < cols; _col++) {
	    for (var _row = 0; _row < rows; _row++) {
	        var _x = (_col * ROOM_WIDTH) + _offset;
	        var _y = (_row * ROOM_HEIGHT) + _offset;
	        draw_text(_x, _y, room_get_name(rooms[_col][_row].asset));
	    }
	}
}
