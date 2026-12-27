if (is_victo) {
    draw_sprite_ext(Spr_victo, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);
} else {
    draw_self();
}
draw_set_font(-1);
draw_set_halign(fa_center);

if (is_victo && !rescued) {
    draw_set_color(make_color_rgb(255, 178, 82));
    draw_text(x, y - 122, "VICTO  //  ENGINEER");
}

if (rescued) {
    draw_set_color(make_color_rgb(145, 238, 180));
    draw_text(x, y - 82, "ESCORTING");
} else {
    var nearby_player = noone;
    if (instance_exists(Obj_player)) nearby_player = instance_nearest(x, y, Obj_player);

    if (nearby_player != noone
    && nearby_player.player_hp > 0
    && point_distance(x, y, nearby_player.x, nearby_player.y) <= 150) {
        draw_set_color(make_color_rgb(255, 239, 190));
        draw_text(x, y - 82, is_victo ? "PRESS E TO RESCUE VICTO" : "PRESS E TO RESCUE");
    }
}

draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_font(-1);




