var ko_pulse=0.5+0.5*sin(current_time/85);
var ko_floor=y+sprite_get_height(Spr_researcher_boss)*image_yscale*0.48;
draw_set_alpha(0.24);draw_set_color(make_color_rgb(0,0,0));draw_ellipse(x-60,ko_floor-9,x+60,ko_floor+9,false);draw_set_alpha(1);
if(boss_state==1){
    var ko_target=instance_exists(Obj_player)?instance_nearest(x,y,Obj_player):noone;
    draw_set_alpha(0.12+ko_pulse*0.12);draw_set_color(make_color_rgb(255,68,35));draw_circle(x,y-20,48+ko_pulse*8,true);
    if(ko_target!=noone){draw_set_alpha(0.28+ko_pulse*0.22);draw_line_width(x,y-42,ko_target.x,ko_target.y-30,2);}
    draw_set_alpha(1);
}
var ko_pose=0;
if(boss_state==1)ko_pose=state_timer>22?1:2;
else if(boss_state==2 && state_timer>68)ko_pose=3;
var ko_breath=1+sin(current_time/320)*0.012;
draw_sprite_ext(Spr_researcher_boss,ko_pose,x,y,image_xscale,image_yscale*ko_breath,image_angle,c_white,1);
draw_set_font(-1);draw_set_halign(fa_center);draw_set_color(make_color_rgb(255,177,110));draw_text(x,y-155,"ROGUE RESEARCHER");if(boss_state==1)draw_text(x,y-137,"ATTACK TELEGRAPH");draw_set_halign(fa_left);
var r=clamp(hp/hp_max,0,1);var bx=x-70;var by=y-124;draw_set_color(make_color_rgb(22,18,22));draw_rectangle(bx-3,by-3,bx+143,by+13,false);draw_set_color(make_color_rgb(66,30,28));draw_rectangle(bx,by,bx+140,by+10,false);draw_set_color(make_color_rgb(240,82,63));draw_rectangle(bx,by,bx+140*r,by+10,false);draw_set_color(c_white);draw_rectangle(bx,by,bx+140,by+10,true);
