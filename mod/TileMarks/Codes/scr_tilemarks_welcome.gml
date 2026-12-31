function scr_tilemarks_welcome()
{
    // The first hint: about five seconds after the player can really play (no conversation, no fight, no window open).
    if (welcome_done)
        exit;
    // (Moments when the game is busy, such as each step of a walk, only pause the count.)
    if (o_player.in_battle || !is_allow_actions())
        exit;
    welcome_wait++;
    if (welcome_wait < room_speed * 5)
        exit;
    welcome_done = true;
    scr_tilemarks_hint("welcome", "Tile Marks: point at a tile and press " + scr_tilemarks_set("key_mark") + " to mark it. Press " + scr_tilemarks_set("key_mark") + " again to remove it.");
}
