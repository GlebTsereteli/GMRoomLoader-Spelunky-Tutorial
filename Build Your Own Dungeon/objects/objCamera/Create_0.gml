
CameraMethods();

target = objPlayer;
lerpStep = 0.2;
zoom = {
	current: 1,
	target: 1,
	
	from: 0.25,
	to: 1,
	factor: 1.1,
	lerpStep: 0.2,
	
	Update: function() {
		var _input = mouse_wheel_up() - mouse_wheel_down();
		if (_input != 0) {
			var _step = power(factor, _input);
			target = clamp(target * _step, from, to);
		}
		current = lerp(current, target, lerpStep);
	},
};

UpdateSize();
Follow(true);
