function scr_tilemarks_list(argument0, argument1)
{
    // The tiles kept in the save for one area, as text: ";12_5;13_7;". argument0 = "marks" or "drops", argument1 = the area.
    var _text = ds_map_find_value(global.characterDataMap, "tilemarks_" + argument0 + " " + argument1);
    if (is_undefined(_text))
        return ";";
    return string(_text);
}
