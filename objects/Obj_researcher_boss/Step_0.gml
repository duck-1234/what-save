if (global.game_state!="playing") exit;
if (hp<=0) { global.score+=300; instance_destroy(); exit; }
image_speed=0;
var p=instance_exists(Obj_player)?instance_nearest(x,y,Obj_player):noone;
if (boss_state==0) {
    x+=move_dir*move_speed; if(x<base_x-patrol_range){x=base_x-patrol_range;move_dir=1;} if(x>base_x+patrol_range){x=base_x+patrol_range;move_dir=-1;}
    if(p!=noone && point_distance(x,y,p.x,p.y)<720){boss_state=1;state_timer=55;}
} else if(boss_state==1) {
    state_timer-=1; if(state_timer<=0){
        if(p!=noone){var q=instance_create_layer(x,y-45,"Instances",Obj_golem_fireball);q.shot_dir=point_direction(x,y-45,p.x,p.y);q.shot_speed=5.1;q.damage=16;q.shot_color=make_color_rgb(255,80,46);}
        boss_state=2;state_timer=78;
    }
} else {state_timer-=1;if(state_timer<=0){boss_state=0;state_timer=70;}}
if(contact_wait>0)contact_wait-=1;
if(p!=noone && contact_wait<=0 && p.invuln_frames<=0 && point_distance(x,y,p.x,p.y)<82){p.player_hp=max(0,p.player_hp-14);p.invuln_frames=42;contact_wait=50;}
