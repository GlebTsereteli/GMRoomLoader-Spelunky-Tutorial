/// @desc Move & collide, animate, interact

#region Movement

// Move horizontally
var _moveInput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
speedX = _moveInput * moveSpeed;

// Apply gravity, clamp at maximum fall speed
speedY = min(speedY + grav, maxFallSpeed);

// Jump
var _grounded = place_meeting(x, y + 1, objParentCollider);
if (keyboard_check_pressed(vk_space) and _grounded) {
	speedY = -jumpSpeed;
}

// Variable jump height: releasing jump early caps upward speed for a shorter hop
if (keyboard_check_released(vk_space) and (speedY < 0)) {
	speedY = max(speedY, -jumpSpeed * jumpCutoff);
}

#endregion
#region Collision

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

#endregion
#region Animation

var _moving = (_moveInput != 0);
if (_moving) {
	facing = _moveInput;
}
if (_grounded) {
	sprite_index = _moving ? sprPlayerWalk : sprPlayerIdle;
}
else {
	sprite_index = sprPlayerJump;
}

#endregion
#region Interactions

// Exit dungeon
if (keyboard_check_pressed(ord("E")) and place_meeting(x, y, objExit)) {
	objDungeon.Regenerate();
}

// Debug teleport to mouse
if (keyboard_check_pressed(ord("T"))) {
	x = mouse_x;
	y = mouse_y;
}

#endregion
