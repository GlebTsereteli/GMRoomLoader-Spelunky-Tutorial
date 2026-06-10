/// @desc Initial focus on dungeon
dungeon_width = instance_exists(objDungeon) ? objDungeon.width : room_width;
dungeon_height = instance_exists(objDungeon) ? objDungeon.height : room_height;
FocusOnDungeon();
