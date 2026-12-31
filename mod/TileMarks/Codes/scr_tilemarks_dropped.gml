function scr_tilemarks_dropped()
{
    // Runs on an item in the bag that was just dropped: loot_object is the same item, now on the ground.
    // (The item in the bag is already being removed, so instance questions about it answer no: read it directly.)
    if (instance_exists(loot_object))
        loot_object.tilemarks_mine = true;
}
