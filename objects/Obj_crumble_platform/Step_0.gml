if(global.game_state!="playing")exit;
if(is_broken){reset_timer-=1;if(reset_timer<=0){is_broken=false;crumble_timer=0;image_alpha=1;}exit;}
if(instance_exists(Obj_player)){var p=instance_nearest(x+64,y,Obj_player);if(p!=noone && p.bbox_bottom>=y-3 && p.bbox_bottom<=y+18 && p.x>x-10 && p.x<x+138){crumble_timer+=1;}else crumble_timer=max(0,crumble_timer-2);}
if(crumble_timer>45){is_broken=true;reset_timer=150;image_alpha=0;}
