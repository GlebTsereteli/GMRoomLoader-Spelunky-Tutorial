/// @desc Follow player, toggle mode

// Toggle between dungeon overview and player focus
if (keyboard_check_pressed(ord("C"))) {
	followingPlayer = not followingPlayer;
	objCamera.Refresh();
}

if (followingPlayer) {
	FollowPlayer();
}
