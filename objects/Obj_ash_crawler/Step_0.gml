if (global.game_state != "playing") exit;
if (hp <= 0) { global.score += 65; instance_destroy(); exit; }
if (stunned > 0) { stunned -= 1; image_speed = 0; } else {
    image_speed = 0.18; x += move_dir * move_speed;
    if (x < start_x-patrol_range) { x=start_x-patrol_range; move_dir=1; }
    if (x > start_x+patrol_range) { x=start_x+patrol_range; move_dir=-1; }
}
image_xscale = 0.48 * move_dir; image_yscale = 0.48;
if (contact_wait>0) contact_wait -= 1;
if (contact_wait<=0 && instance_exists(Obj_player)) {
    var p=instance_nearest(x,y,Obj_player);
    if (p!=noone && p.invuln_frames<=0 && point_distance(x,y,p.x,p.y)<76) {
        p.player_hp=max(0,p.player_hp-9); p.invuln_frames=34; contact_wait=42;
    }
}
