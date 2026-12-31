function scr_tilemarks_area()
{
    // The game's own names for the place on the map and the room or dungeon floor in it: the same ones its saves use.
    return string(scr_locationGenerateTag()) + "/" + string(scr_locationRoomGenerateTag());
}
