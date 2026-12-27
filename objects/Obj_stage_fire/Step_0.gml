if (global.game_state != "playing") exit;
if (hp <= 0) {
    if (!score_given) {
        global.score += 50;
        score_given = true;
    }
    instance_destroy();
    exit;
}
if (damage_wait > 0) damage_wait -= 1;
// Fire is a hazardous obstacle: touching it hurts; the spray hitbox extinguishes it.
if (instance_exists(Obj_player) && damage_wait <= 0) {
    var p = instance_nearest(x, y, Obj_player);
    if (p != noone && p.player_hp > 0 && p.invuln_frames <= 0
        && abs(p.x - x) < 58 && abs(p.y - y) < 88) {
        p.player_hp = max(0, p.player_hp - 8);
        p.invuln_frames = 35;
        damage_wait = 40;
    }
}
