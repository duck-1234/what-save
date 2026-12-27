if (global.game_state != "playing") exit;
x += lengthdir_x(shot_speed, shot_dir);
y += lengthdir_y(shot_speed, shot_dir);
life -= 1;
if (life <= 0 || x < 0 || x > room_width || y < -80 || y > room_height + 80) {
    instance_destroy();
    exit;
}
if (instance_exists(Obj_player)) {
    var p = instance_nearest(x,y,Obj_player);
    if (p != noone && p.player_hp > 0 && p.invuln_frames <= 0
        && point_distance(x,y,p.x,p.y-35) < 28) {
        p.player_hp = max(0,p.player_hp-damage);
        p.invuln_frames = 38;
        instance_destroy();
    }
}
