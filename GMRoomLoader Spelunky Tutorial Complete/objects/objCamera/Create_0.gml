/// @desc Initialize

// Initialize methods
event_user(0); 

// Enable camera
view_visible[0] = true;
view_enabled[0] = true;
camera = view_camera[0];

followingPlayer = false;

// Start by focusing on the dungeon
FocusOnDungeon();
