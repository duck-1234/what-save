if(global.game_state!="playing")exit;
if(hp<=0){global.score+=90;instance_destroy();exit;}
image_speed=0.15; x+=move_dir*move_speed; if(x<base_x-patrol_range){x=base_x-patrol_range;move_dir=1;}if(x>base_x+patrol_range){x=base_x+patrol_range;move_dir=-1;}
y=base_y+sin((current_time+phase)/220)*26; image_xscale=-0.62*move_dir; image_yscale=0.62;
if(attack_wait>0)attack_wait-=1;
if(attack_wait<=0 && instance_exists(Obj_player)){var p=instance_nearest(x,y,Obj_player);if(p!=noone && point_distance(x,y,p.x,p.y)<600){var q=instance_create_layer(x,y,"Instances",Obj_golem_fireball);q.shot_dir=point_direction(x,y,p.x,p.y);q.shot_speed=4.7;q.damage=11;q.shot_color=make_color_rgb(60,224,255);attack_wait=105;}}
if(contact_wait>0)contact_wait-=1;if(contact_wait<=0 && instance_exists(Obj_player)){var p2=instance_nearest(x,y,Obj_player);if(p2!=noone&&p2.invuln_frames<=0&&point_distance(x,y,p2.x,p2.y)<58){p2.player_hp=max(0,p2.player_hp-8);p2.invuln_frames=35;contact_wait=45;}}
