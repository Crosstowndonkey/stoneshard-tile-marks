function scr_tilemarks_toggle(argument0, argument1)
{
    // Puts a mark on a tile, or takes it away. One too many: the oldest goes.
    trimmed = false;
    var _tile = string(argument0) + "_" + string(argument1) + ";";
    var _text = scr_tilemarks_list("marks", area);
    if (string_pos(";" + _tile, _text) > 0)
        _text = string_replace(_text, ";" + _tile, ";");
    else
    {
        _text += _tile;
        if (scr_tilemarks_set("limit") != "No limit")
        {
            var _most = real(scr_tilemarks_set("limit"));
            while (string_count(";", _text) - 1 > _most)
            {
                trimmed = true;
                _text = string_delete(_text, 1, 1);
                _text = string_delete(_text, 1, string_pos(";", _text) - 1);
            }
        }
    }
    if (_text == ";")
        ds_map_delete(global.characterDataMap, "tilemarks_marks " + area);
    else
        ds_map_set(global.characterDataMap, "tilemarks_marks " + area, _text);
    hidden = false;
    scr_tilemarks_read();
}
