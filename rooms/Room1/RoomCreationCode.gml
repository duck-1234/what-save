// Original Burning Block layout plus editor-placed extended route.
room_width = 8192;
var boss = instance_find(Obj_brazier_golem, 0);
if (boss != noone) { boss.x = 6900; boss.y = 560; boss.start_x = 6900; }
var exit_gate = instance_find(Obj_stage_exit, 0);
if (exit_gate != noone) { exit_gate.x = 8070; exit_gate.y = 680; }

