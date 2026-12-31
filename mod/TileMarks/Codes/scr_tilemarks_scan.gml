function scr_tilemarks_scan()
{
    // Which tiles light up by themselves: looks at the items lying on the ground.
    auto_count = 0;
    var _all = scr_tilemarks_set("mode") == "By hand + all drops";
    var _drops = scr_tilemarks_list("drops", area);
    var _before = _drops;
    var _here = ";";
    var _seen = ";";
    with (o_loot)
    {
        if (speed == 0)
        {
            var _gx = floor(x / 26);
            var _gy = floor(y / 26);
            var _tile = string(_gx) + "_" + string(_gy) + ";";
            var _kind = global.tilemarks_always;
            if (roomEntityType == "dynamic")
            {
                _kind = _all;
                if (variable_instance_exists(id, "tilemarks_mine"))
                {
                    if (string_pos(";" + _tile, _drops) == 0)
                        _drops += _tile;
                }
                _here += _tile;
                if (string_pos(";" + _tile, _drops) > 0)
                    _kind = true;
            }
            if (_kind && string_pos(";" + _tile, _seen) == 0 && !scr_isInFog(_gx, _gy, true))
            {
                _seen += _tile;
                other.auto_x[other.auto_count] = _gx;
                other.auto_y[other.auto_count] = _gy;
                other.auto_count++;
            }
        }
    }
    // The player's own things that were picked up again: forget their tile. Only tiles on the screen, as the game puts far things to sleep.
    if (_drops != ";" && _here != _drops)
    {
        var _cam = view_camera[view_current];
        var _x1 = camera_get_view_x(_cam);
        var _y1 = camera_get_view_y(_cam);
        var _x2 = _x1 + camera_get_view_width(_cam);
        var _y2 = _y1 + camera_get_view_height(_cam);
        var _rest = string_delete(_drops, 1, 1);
        _drops = ";";
        while (string_length(_rest) > 0)
        {
            var _end = string_pos(";", _rest);
            var _one = string_copy(_rest, 1, _end);
            _rest = string_delete(_rest, 1, _end);
            var _mid = string_pos("_", _one);
            var _px = real(string_copy(_one, 1, _mid - 1)) * 26 + 13;
            var _py = real(string_copy(_one, _mid + 1, string_length(_one) - _mid - 1)) * 26 + 13;
            var _gone = string_pos(";" + _one, _here) == 0 && _px > _x1 && _px < _x2 && _py > _y1 && _py < _y2;
            if (!_gone)
                _drops += _one;
        }
    }
    if (_drops != _before)
    {
        if (_drops == ";")
            ds_map_delete(global.characterDataMap, "tilemarks_drops " + area);
        else
            ds_map_set(global.characterDataMap, "tilemarks_drops " + area, _drops);
    }
}
