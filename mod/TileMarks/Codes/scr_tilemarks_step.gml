function scr_tilemarks_step()
{
    if (!instance_exists(o_player) || !variable_global_exists("characterDataMap") || !variable_global_exists("tilemarks_always"))
    {
        area = "";
        count = 0;
        auto_count = 0;
        welcome_done = false;
        welcome_wait = 0;
        exit;
    }
    if (!ds_exists(global.characterDataMap, 1))
        exit;
    var _area = scr_tilemarks_area();
    if (_area != area || room != area_room || global.characterDataMap != area_map)
    {
        area = _area;
        area_room = room;
        area_map = global.characterDataMap;
        auto_count = 0;
        // Everything has a second to appear before we look at what lies around.
        scan_wait = 60;
        scr_tilemarks_read();
    }
    if (scan_wait > 0)
        scan_wait--;
    else
    {
        scan_wait = 10;
        if (scr_tilemarks_set("mode") == "Only by hand")
            auto_count = 0;
        else
        {
            scr_tilemarks_scan();
            if (auto_count > 0 && !hidden && scr_tilemarks_list("drops", area) != ";")
                scr_tilemarks_hint("drops", "Items you drop light up their tile. You can change this in Settings, MODS.");
        }
    }
    if (global.consoleEnabled || scr_is_cutscene())
        exit;
    scr_tilemarks_welcome();
    // The same key chosen for both: it marks.
    var _two = scr_tilemarks_set("key_hide") != scr_tilemarks_set("key_mark");
    if (_two && scr_tilemarks_pressed("key_hide"))
    {
        hidden = !hidden;
        if (hidden)
            scr_tilemarks_hint("", "Marks hidden. Press " + scr_tilemarks_set("key_hide") + " to show them.");
    }
    if (scr_tilemarks_pressed("key_mark") && instance_exists(o_floor_target))
    {
        // invis = the mouse is over the ground, not over a window or a button (the game's own name for it). Tiles nobody has seen yet can't be marked.
        if (o_floor_target.invis && !o_floor_target.is_in_fog)
        {
            var _before = count;
            scr_tilemarks_toggle(o_floor_target.grid_x, o_floor_target.grid_y);
            if (trimmed)
                scr_tilemarks_hint("limit", "Only " + scr_tilemarks_set("limit") + " marks fit in an area, so the oldest was removed. You can change this in Settings, MODS.");
            if (count > _before)
            {
                // Found the key without help: the welcome isn't needed any more.
                if (!welcome_done)
                    ds_map_set(global.characterDataMap, "tilemarks_hint welcome", 1);
                welcome_done = true;
                if (_two)
                    scr_tilemarks_hint("hide", "Press " + scr_tilemarks_set("key_hide") + " to hide or show all marks.");
            }
        }
    }
}
