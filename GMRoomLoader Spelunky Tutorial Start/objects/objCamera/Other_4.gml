/// @desc Initial focus on dungeon

dungeonWidth = instance_exists(objDungeon) ? objDungeon.width : room_width;
dungeonHeight = instance_exists(objDungeon) ? objDungeon.height : room_height;

Refresh();
