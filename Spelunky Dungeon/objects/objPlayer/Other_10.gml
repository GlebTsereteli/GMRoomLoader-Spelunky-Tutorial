/// @desc Methods

MoveAndCollide = function() {
	// Move horizontally
	var _moveInput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
	speedX = _moveInput * moveSpeed;
	
	// Apply gravity, clamp at maximum y speed
	speedY = min(speedY + grav, speedYMax);
	
	// Jump
	if (keyboard_check_pressed(vk_space) and place_meeting(x, y + 1, objParentCollider)) {
		speedY = -jumpSpeed;
	}
	
	// Horizontal collision
	repeat (abs(speedX)) {
	    if (place_meeting(x + sign(speedX), y, objParentCollider)) {
			speedX = 0;
			break;
		}
		x += sign(speedX);
	}
	
	// Vertical collision
	repeat (abs(speedY)) {
	    if (place_meeting(x, y + sign(speedY), objParentCollider)) {
			speedY = 0;
			break;
		}
		y += sign(speedY);
	}
};
