function scr_tilemarks_colour()
{
    switch (scr_tilemarks_set("colour"))
    {
        case "Cyan": return make_color_rgb(90, 225, 255);
        case "Green": return make_color_rgb(130, 255, 120);
        case "Violet": return make_color_rgb(205, 130, 255);
        case "White": return make_color_rgb(245, 245, 255);
    }
    return make_color_rgb(255, 205, 80);
}
