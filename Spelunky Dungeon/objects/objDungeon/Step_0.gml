
// Regenerate
var _checker = keyboard_check(vk_control) ? keyboard_check : keyboard_check_pressed;
if (_checker(ord("R"))) {
	Cleanup();
	Generate();
}

// Toggle debug visuals
gridVisible ^= keyboard_check_pressed(ord("1"));
pathVisible ^= keyboard_check_pressed(ord("2"));
roomNamesVisible ^= keyboard_check_pressed(ord("3"));
