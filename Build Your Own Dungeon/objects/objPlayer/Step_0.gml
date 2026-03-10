
var _inputX = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _inputY = keyboard_check(ord("S")) - keyboard_check(ord("W"));

if ((_inputX != 0) or (_inputY != 0)) {
	var _dir = point_direction(0, 0, _inputX, _inputY);
	var _speedX = lengthdir_x(moveSpeed, _dir);
	var _speedY = lengthdir_y(moveSpeed, _dir);
	move_and_collide(_speedX, _speedY, objWall, moveSpeed);
}
