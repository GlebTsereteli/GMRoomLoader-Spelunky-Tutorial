
MoveAndCollide();

// Exit dungeon
if (keyboard_check_pressed(ord("E")) and place_meeting(x, y, objExit)) {
	objDungeon.Regenerate();
}

// Debug teleport to mouse
if (keyboard_check_pressed(ord("T"))) {
	x = mouse_x;
	y = mouse_y;
}
