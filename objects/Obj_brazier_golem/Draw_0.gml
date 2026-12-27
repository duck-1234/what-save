// Two brief visibility drops warn that the golem is about to charge.
var blink_elapsed = 38 - state_timer;
var blinking = boss_state == 1 && ((blink_elapsed >= 6 && blink_elapsed < 10) || (blink_elapsed >= 20 && blink_elapsed < 24));
if (boss_state == 1) {
    draw_set_alpha(0.18 + 0.12 * (0.5 + 0.5 * sin(current_time / 35)));
    draw_set_color(make_color_rgb(255,70,30));
    draw_circle(x,y-10,58,true);
    draw_set_alpha(1);
}
if (boss_state == 2) {
    draw_set_alpha(0.55);
    draw_set_color(make_color_rgb(255,105,35));
    draw_line_width(x - dash_dir * 28, y - 18, x - dash_dir * 150, y - 18, 5);
    draw_line_width(x - dash_dir * 18, y + 8, x - dash_dir * 105, y + 8, 3);
    draw_set_alpha(1);
}
draw_sprite_ext(Spr_brazier_golem, 0, x, y, image_xscale, image_yscale, 0, c_white, blinking ? 0.16 : 1);
if (boss_state == 1) {
    draw_set_alpha(0.45); draw_set_color(make_color_rgb(255,70,30));
    draw_circle(x,y-10,50,true);
    draw_set_alpha(1);
}
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_color(make_color_rgb(255,191,83));
draw_text(x,y-145,"FIRE GOLEM");
if (boss_state == 1) draw_text(x,y-128,"BLINK x2  /  CHARGING");
else if (boss_state == 2) draw_text(x,y-128,"CHARGE! EVADE");
draw_set_halign(fa_left);
var hp_ratio=clamp(hp/hp_max,0,1);
var bw=118; var bh=11; var bx=x-bw*0.5; var by=y-120;
draw_set_color(make_color_rgb(22,18,22));
draw_rectangle(bx-2,by-2,bx+bw+2,by+bh+2,false);
draw_set_color(make_color_rgb(80,36,30));
draw_rectangle(bx,by,bx+bw,by+bh,false);
draw_set_color(make_color_rgb(255,94,38));
draw_rectangle(bx,by,bx+bw*hp_ratio,by+bh,false);
draw_set_color(c_white); draw_rectangle(bx,by,bx+bw,by+bh,true);
