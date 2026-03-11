
Move();

if (keyboard_check_pressed(vk_space)) {
	OpenDoors();
}

// debug teleport
if (keyboard_check_pressed(ord("T"))) {
	x = mouse_x;
	y = mouse_y;
}
