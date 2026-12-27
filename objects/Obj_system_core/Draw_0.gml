var ko_pulse=0.5+0.5*sin(current_time/100);
var ko_floor=y+155;
draw_set_alpha(0.18);draw_set_color(make_color_rgb(0,0,0));draw_ellipse(x-92,ko_floor-13,x+92,ko_floor+13,false);draw_set_alpha(1);
draw_set_alpha(0.22+ko_pulse*0.12);draw_set_color(make_color_rgb(40,210,255));draw_circle(x,y,90+ko_pulse*8,true);draw_set_alpha(1);
if(global.relay_disabled<global.relay_total){draw_set_alpha(0.35);draw_set_color(make_color_rgb(50,180,255));draw_circle(x,y,108,true);draw_set_alpha(1);}
if(boss_state==1){draw_set_alpha(0.18+ko_pulse*0.18);draw_set_color(make_color_rgb(255,60,65));draw_circle(x,y,70+ko_pulse*12,true);draw_set_alpha(1);}

if(boss_state==1 || boss_state==2){
    var beam_end_x=clamp(x+beam_dir*1600,0,room_width);
    if(boss_state==1){
        draw_set_alpha(0.42+ko_pulse*0.24);draw_set_color(make_color_rgb(255,74,78));
        draw_line_width(x,beam_y,beam_end_x,beam_y,3);
    } else {
        draw_set_alpha(0.22);draw_set_color(make_color_rgb(44,218,255));draw_line_width(x,beam_y,beam_end_x,beam_y,30);
        draw_set_alpha(0.72);draw_line_width(x,beam_y,beam_end_x,beam_y,12);
        draw_set_alpha(1);draw_set_color(c_white);draw_line_width(x,beam_y,beam_end_x,beam_y,4);
    }
    draw_set_alpha(1);
}

var ko_pose=0;
if(global.relay_disabled<global.relay_total)ko_pose=(floor(current_time/420) mod 2)==0?0:2;
else if(boss_state==1)ko_pose=2;
else if(boss_state==2)ko_pose=3;
else if((floor(current_time/780) mod 4)==0)ko_pose=2;
var core_face=1;
if(instance_exists(Obj_player)){
    var core_target=instance_nearest(x,y,Obj_player);
    core_face=(core_target.x<x)?-1:1;
}
draw_sprite_ext(Spr_system_core,ko_pose,x,y,image_xscale*core_face,image_yscale,image_angle,c_white,1);

draw_set_font(-1);draw_set_halign(fa_center);draw_set_color(make_color_rgb(90,232,255));
draw_text(x,y-142,"SYSTEM CORE");
if(global.relay_disabled<global.relay_total)draw_text(x,y-124,"SHIELDED - DISABLE RELAYS");
else if(boss_state==1)draw_text(x,y-124,"BEAM CHARGING!");
draw_set_halign(fa_left);
var r=clamp(hp/hp_max,0,1);var bx=x-78;var by=y-102;
draw_set_color(make_color_rgb(22,26,34));draw_rectangle(bx-3,by-3,bx+159,by+13,false);
draw_set_color(make_color_rgb(32,56,66));draw_rectangle(bx,by,bx+156,by+10,false);
draw_set_color(make_color_rgb(52,226,255));draw_rectangle(bx,by,bx+156*r,by+10,false);
draw_set_color(c_white);draw_rectangle(bx,by,bx+156,by+10,true);
