function scr_tilemarks_draw(argument0)
{
    if (hidden || (count == 0 && auto_count == 0))
        exit;
    var _c = scr_tilemarks_colour();
    var _look = scr_tilemarks_set("look");
    for (var _i = 0; _i < count; _i++)
        scr_tilemarks_one(mark_x[_i] * 26, mark_y[_i] * 26, argument0, _c, _look);
    // A tile that glows by itself and is marked too is drawn once.
    for (var _j = 0; _j < auto_count; _j++)
    {
        var _twice = false;
        for (var _k = 0; _k < count; _k++)
        {
            if (mark_x[_k] == auto_x[_j] && mark_y[_k] == auto_y[_j])
                _twice = true;
        }
        if (!_twice)
            scr_tilemarks_one(auto_x[_j] * 26, auto_y[_j] * 26, argument0, _c, _look);
    }
}
