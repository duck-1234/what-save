if(global.game_state!="playing")exit;
if(hp<=0){global.score+=500;instance_destroy();exit;}
image_speed=0;
y=base_y+sin(current_time/250)*22;
if(beam_hit_wait>0)beam_hit_wait-=1;

if(boss_state==0){
    state_timer-=1;
    if(state_timer<=0 && instance_exists(Obj_player)){
        var target=instance_nearest(x,y,Obj_player);
        beam_dir=sign(target.x-x);
        if(beam_dir==0)beam_dir=-1;
        beam_y=y;
        boss_state=1;
        state_timer=48;
    }
} else if(boss_state==1){
    // Hold a visible warning line, then fire a horizontal energy beam.
    state_timer-=1;
    if(state_timer<=0){boss_state=2;state_timer=38;beam_hit_wait=0;}
} else if(boss_state==2){
    state_timer-=1;
    if(instance_exists(Obj_player) && beam_hit_wait<=0){
        var beam_target=instance_nearest(x,y,Obj_player);
        var beam_end=clamp(x+beam_dir*1600,0,room_width);
        var inside_beam=(beam_dir>0 && beam_target.x>=x && beam_target.x<=beam_end)
            || (beam_dir<0 && beam_target.x<=x && beam_target.x>=beam_end);
        var beam_intersects=(beam_target.y+beam_target.player_body_h*0.5>=beam_y-10)
            && (beam_target.y-beam_target.player_body_h*0.5<=beam_y+10);
        if(inside_beam && beam_intersects && beam_target.invuln_frames<=0){
            beam_target.player_hp=max(0,beam_target.player_hp-20);
            beam_target.invuln_frames=48;
            beam_hit_wait=55;
        }
    }
    if(state_timer<=0){boss_state=3;state_timer=82;}
} else {
    state_timer-=1;
    if(state_timer<=0){boss_state=0;state_timer=72;}
}

if(contact_wait>0)contact_wait-=1;
if(contact_wait<=0 && instance_exists(Obj_player)){
    var p2=instance_nearest(x,y,Obj_player);
    if(p2!=noone&&p2.invuln_frames<=0&&point_distance(x,y,p2.x,p2.y)<104){
        p2.player_hp=max(0,p2.player_hp-16);p2.invuln_frames=45;contact_wait=50;
    }
}
