/// @desc Initialize

// Methods live in User Event 0 to keep the Create event focused on data setup
event_user(0); 

// Enable camera
view_visible[0] = true;
view_enabled[0] = true;
camera = view_camera[0];

// Toggled with C to switch Refresh() between focusing on the dungeon and following the player
followingPlayer = instance_exists(objPlayer); 

// Initialized in the Room Start Event
dungeon_width =  0;  
dungeon_height =  0; 