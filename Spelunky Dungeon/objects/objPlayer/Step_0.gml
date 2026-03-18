
// Move horizontally
speedX = 0;
var _moveInput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
if (_moveInput != 0) {
	speedX = _moveInput * moveSpeed;
}

// Apply gravity, clamp at maximum y speed
speedY = min(speedY + grav, speedYMax);

// Jump
if (keyboard_check_pressed(vk_space) and place_meeting(x, y + 1, objBlock)) {
	speedY = -jumpSpeed;
}

// Horizontal collision
repeat (abs(speedX)) {
    if (place_meeting(x + sign(speedX), y, objBlock)) {
		speedX = 0;
		break;
	}
	x += sign(speedX);
}

// Vertical collision
repeat (abs(speedY)) {
    if (place_meeting(x, y + sign(speedY), objBlock)) {
		speedY = 0;
		break;
	}
	y += sign(speedY); 
}

// Debug teleport to mouse
if (keyboard_check_pressed(ord("T"))) {
	x = mouse_x;
	y = mouse_y;
}
