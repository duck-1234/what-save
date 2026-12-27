if (global.game_state != "playing") exit;
if (hp <= 0) {
    if (!score_given) {
        global.score += 250;
        global.stage1_boss_defeated = true;
        score_given = true;
    }
    instance_destroy();
    exit;
}
image_speed = 0;
image_index = 0;

var player_ref = noone;
if (instance_exists(Obj_player)) player_ref = instance_nearest(x, y, Obj_player);

if (boss_state == 0) {
    x += move_dir * move_speed;
    if (x <= start_x - patrol_range) { x = start_x - patrol_range; move_dir = 1; }
    if (x >= start_x + patrol_range) { x = start_x + patrol_range; move_dir = -1; }
    if (player_ref != noone && point_distance(x,y,player_ref.x,player_ref.y) < 620) {
        boss_state = 1;
        state_timer = 38;
        dash_dir = sign(player_ref.x - x);
        if (dash_dir == 0) dash_dir = move_dir;
    }
} else if (boss_state == 1) {
    // Flash twice to telegraph the charge, then dash toward the player's last side.
    state_timer -= 1;
    if (state_timer <= 0) {
        boss_state = 2;
        state_timer = 24;
    }
} else if (boss_state == 2) {
    x += dash_dir * dash_speed;
    x = clamp(x, 64, room_width - 64);
    state_timer -= 1;
    if (state_timer <= 0) {
        // Make the landing point the new patrol center so the next patrol check
        // cannot snap the golem back to the pre-dash position.
        start_x = x;
        move_dir = -dash_dir;
        boss_state = 3;
        state_timer = 48;
    }
} else {
    state_timer -= 1;
    if (state_timer <= 0) {
        boss_state = 0;
        state_timer = 72;
    }
}

// Contact damage, with an invulnerability window on the player.
if (contact_wait > 0) contact_wait -= 1;
if (player_ref != noone && contact_wait <= 0 && player_ref.player_hp > 0
    && player_ref.invuln_frames <= 0 && point_distance(x,y,player_ref.x,player_ref.y) < 82) {
    player_ref.player_hp = max(0,player_ref.player_hp - 12);
    player_ref.invuln_frames = 42;
    contact_wait = 48;
}
