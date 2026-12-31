function scr_tilemarks_one(argument0, argument1, argument2, argument3, argument4)
{
    // Draws one mark. argument0, 1 = the tile's top left corner, 2 = 0 for what lies on the floor and 1 for what is above it, 3 = colour, 4 = the look.
    var _x = argument0;
    var _y = argument1;
    var _c = argument3;
    var _u = (current_time % 3200) / 3200;
    var _p = 0.5 + 0.5 * sin(_u * 2 * pi);
    if (argument2 == 0)
    {
        var _halo = 0.18 + 0.08 * _p;
        if (argument4 == "Glowing tile")
            _halo = 0.3 + 0.22 * _p;
        if (argument4 == "Light beam")
            _halo = 0.25 + 0.12 * _p;
        if (argument4 == "Moving dashes")
            _halo = 0.08;
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(s_tilemarks_halo, 0, _x + 13, _y + 13, 1, 1, 0, _c, _halo);
        if (argument4 == "Glowing tile")
            draw_sprite_ext(s_tilemarks_dot, 0, _x, _y, 26 / 3, 26 / 3, 0, _c, 0.14 + 0.1 * _p);
        gpu_set_blendmode(bm_normal);
        exit;
    }
    // In the dark the light on the floor is hard to see, so a little of it goes over the darkness too.
    if (argument4 == "Glowing tile")
    {
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(s_tilemarks_halo, 0, _x + 13, _y + 13, 1, 1, 0, _c, 0.12 + 0.1 * _p);
        draw_sprite_ext(s_tilemarks_dot, 0, _x, _y, 26 / 3, 26 / 3, 0, _c, 0.08 + 0.08 * _p);
        gpu_set_blendmode(bm_normal);
    }
    if (argument4 == "Moving dashes")
        draw_sprite_ext(s_tilemarks_dashes, floor(_u * 50) % 10, _x, _y, 1, 1, 0, _c, 1);
    // Standing on the tile yourself: the sign in front of your face goes faint.
    var _f = 1;
    if (instance_exists(o_player))
    {
        if (point_in_rectangle(o_player.x, o_player.y, _x, _y, _x + 25, _y + 25))
            _f = 0.3;
    }
    if (argument4 == "Exclamation mark")
        draw_sprite_ext(s_tilemarks_bang, 0, _x + 10, _y - 14 - round(_p * 3), 1, 1, 0, _c, _f);
    if (argument4 == "Flag")
    {
        draw_sprite_ext(s_tilemarks_flag, floor(_u * 32) % 16, _x + 6, _y - 13, 1, 1, 0, _c, _f);
        draw_sprite_ext(s_tilemarks_pole, 0, _x + 4, _y - 11, 1, 1, 0, c_white, _f);
    }
    if (argument4 == "Light beam")
    {
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(s_tilemarks_beam, 0, _x + 13, _y + 16, 1, 1, 0, _c, (0.6 + 0.25 * _p) * (_f + 1) / 2);
        gpu_set_blendmode(bm_normal);
    }
    if (argument4 == "Glowing tile" || argument4 == "Light beam")
    {
        var _a = 0.35;
        if (argument4 == "Glowing tile")
            _a = 0.45 + 0.3 * _p;
        draw_sprite_ext(s_tilemarks_dot, 0, _x, _y, 26 / 3, 1 / 3, 0, _c, _a);
        draw_sprite_ext(s_tilemarks_dot, 0, _x, _y + 25, 26 / 3, 1 / 3, 0, _c, _a);
        draw_sprite_ext(s_tilemarks_dot, 0, _x, _y + 1, 1 / 3, 8, 0, _c, _a);
        draw_sprite_ext(s_tilemarks_dot, 0, _x + 25, _y + 1, 1 / 3, 8, 0, _c, _a);
    }
    if (argument4 == "Rising sparks")
    {
        for (var _i = 0; _i < 12; _i++)
        {
            var _v = frac(_u + _i * 5 / 12);
            var _s = 1 / 3;
            if (_i % 3 == 0)
                _s = 2 / 3;
            draw_sprite_ext(s_tilemarks_dot, 0, round(_x + 2 + (_i * 7) % 22 + sin((_v + _i / 5) * 2 * pi) * 1.5), round(_y + 23 - _v * 40), _s, _s, 0, _c, sin(_v * pi));
        }
    }
}
