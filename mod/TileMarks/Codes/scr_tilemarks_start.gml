function scr_tilemarks_start()
{
    if (!instance_exists(o_tilemarks))
        instance_create_depth(0, 0, -5, o_tilemarks);
    if (!instance_exists(o_tilemarks_air))
        instance_create_depth(0, 0, -11003, o_tilemarks_air);
}
