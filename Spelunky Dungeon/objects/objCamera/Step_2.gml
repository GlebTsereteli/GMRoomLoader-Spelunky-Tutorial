
// Toggle between dungeon overview and player focus
if (keyboard_check_pressed(ord("C"))) {
	followingPlayer = not followingPlayer;
	if (not followingPlayer) {
		FocusOnDungeon();
	}
}

if (followingPlayer) {
	FollowPlayer();
}
