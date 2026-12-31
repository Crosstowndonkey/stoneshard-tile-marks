function scr_tilemarks_read()
{
    // The area's marks from the save, as numbers, ready to draw.
    var _text = scr_tilemarks_list("marks", area);
    count = 0;
    var _rest = string_delete(_text, 1, 1);
    while (string_length(_rest) > 0)
    {
        var _end = string_pos(";", _rest);
        var _one = string_copy(_rest, 1, _end - 1);
        var _mid = string_pos("_", _one);
        mark_x[count] = real(string_copy(_one, 1, _mid - 1));
        mark_y[count] = real(string_delete(_one, 1, _mid));
        count++;
        _rest = string_delete(_rest, 1, _end);
    }
}
