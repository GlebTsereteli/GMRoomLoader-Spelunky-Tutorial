/// @desc Generation & debug controls

// Toggle fullscreen
if (keyboard_check_pressed(vk_f11)) {
	window_set_fullscreen(not window_get_fullscreen());
}

// Regenerate
var _checker = keyboard_check(vk_control) ? keyboard_check : keyboard_check_pressed;
if (_checker(ord("R"))) {
	Regenerate();
}

// Toggle debug visuals
gridVisible ^= keyboard_check_pressed(ord("1"));
pathVisible ^= keyboard_check_pressed(ord("2"));
roomNamesVisible ^= keyboard_check_pressed(ord("3"));
