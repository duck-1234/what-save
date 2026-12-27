if (global.game_state != "playing") exit;
if (hp <= 0) { global.score += 85; instance_destroy(); exit; }
var p = noone;
if (instance_exists(Obj_player)) p = instance_nearest(x, y, Obj_player);

if (leap_state == 0) {
    image_speed = 0.16;
    x += move_dir * move_speed;
    if (x < start_x - patrol_range) { x = start_x - patrol_range; move_dir = 1; }
    if (x > start_x + patrol_range) { x = start_x + patrol_range; move_dir = -1; }
    if (p != noone && abs(p.y - y) < 190 && abs(p.x - x) < 350) {
        leap_state = 1;
        leap_timer = 28;
        leap_dir = sign(p.x - x);
        if (leap_dir == 0) leap_dir = move_dir;
        leap_origin_x = x;
        var leap_distance = clamp(abs(p.x - x), 76, 112);
        leap_target_x = clamp(x + leap_dir * leap_distance, 72, room_width - 72);
        image_speed = 0;
    }
} else if (leap_state == 1) {
    // Flashing embers warn the player before the short, aimed leap.
    leap_timer -= 1;
    if (leap_timer <= 0) { leap_state = 2; leap_timer = 26; image_speed = 0.24; }
} else if (leap_state == 2) {
    var progress = 1 - leap_timer / 26;
    x = lerp(leap_origin_x, leap_target_x, progress);
    y = base_y - sin(progress * 180) * 88;
    leap_timer -= 1;
    if (leap_timer <= 0) {
        x = leap_target_x;
        y = base_y;
        move_dir = -leap_dir;
        leap_state = 3;
        leap_timer = 30;
    }
} else {
    // Land, recover briefly, then resume patrol around the original position.
    x = lerp(x, clamp(x, start_x - patrol_range, start_x + patrol_range), 0.16);
    y = base_y;
    leap_timer -= 1;
    if (leap_timer <= 0) leap_state = 0;
}

image_xscale = 0.48 * (leap_state == 1 || leap_state == 2 ? leap_dir : move_dir);
image_yscale = (leap_state == 1 && leap_timer mod 8 < 4) ? 0.44 : 0.48;
if (leap_state == 1) image_blend = (leap_timer mod 8 < 4) ? make_color_rgb(255,140,55) : c_white;
else image_blend = c_white;

if (contact_wait > 0) contact_wait -= 1;
if (contact_wait <= 0 && p != noone && p.invuln_frames <= 0 && point_distance(x,y-33,p.x,p.y) < 78) {
    p.player_hp = max(0,p.player_hp - 10);
    p.invuln_frames = 36;
    contact_wait = 44;
}
