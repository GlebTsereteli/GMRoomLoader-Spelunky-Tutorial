
var _checker = keyboard_check(vk_control) ? keyboard_check : keyboard_check_pressed;
if (_checker(vk_space)) {
	Cleanup();
	Generate();
}
