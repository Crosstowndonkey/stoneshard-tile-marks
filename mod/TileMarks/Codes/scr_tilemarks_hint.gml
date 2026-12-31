function scr_tilemarks_hint(argument0, argument1)
{
    // One line in the game's own message log. argument0 = the hint's name: each is shown once per character (remembered in the save). "" = every time. argument1 = the text.
    if (!global.tilemarks_hints)
        exit;
    if (argument0 != "")
    {
        if (ds_map_exists(global.characterDataMap, "tilemarks_hint " + argument0))
            exit;
        ds_map_set(global.characterDataMap, "tilemarks_hint " + argument0, 1);
    }
    scr_actionsLogUpdate(argument1);
}
