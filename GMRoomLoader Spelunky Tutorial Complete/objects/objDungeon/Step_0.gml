/// @desc Generation & debug controls

// Toggle fullscreen
if (keyboard_check_pressed(vk_f11)) {
	window_set_fullscreen(not window_get_fullscreen());
}

// Regenerate on R. Holding Ctrl switches to continuous regeneration for quick iteration
var _checker = keyboard_check(vk_control) ? keyboard_check : keyboard_check_pressed;
if (_checker(ord("R"))) {
	Regenerate();
}

// Toggle debug visuals
debug.grid ^= keyboard_check_pressed(ord("1"));
debug.path ^= keyboard_check_pressed(ord("2"));
debug.roomNames ^= keyboard_check_pressed(ord("3"));

// Toggle debug view
if (keyboard_check_pressed(vk_f1)) {
	ToggleDebugView();
}

// Regenerate if any tracked variable was edited through the debug view.
// Cleanup runs first (using the old dimensions), then we apply the new value and regenerate
for (var _i = 0; _i < array_length(debug.trackedVarNames); _i++) {
	var _varName = debug.trackedVarNames[_i];
	var _value = debug[$ _varName];
	if (_value == self[$ _varName]) continue;
	
	Cleanup();
	
	self[$ _varName] = _value;
	RefreshDimensions();
	
	Generate();
	objCamera.Refresh();
	
	break; // Only one variable can change per frame, no need to check the rest
}
