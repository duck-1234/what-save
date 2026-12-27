// Player health bar
draw_set_font(-1);
var bar_x = 28;
var bar_y = 116;
var bar_w = 220;
var bar_h = 16;
var hp_ratio = clamp(player_hp / player_hp_max, 0, 1);
draw_set_color(make_color_rgb(18,20,27));
draw_rectangle(bar_x-3,bar_y-3,bar_x+bar_w+3,bar_y+bar_h+21,false);
draw_set_color(make_color_rgb(65,36,35));
draw_rectangle(bar_x,bar_y,bar_x+bar_w,bar_y+bar_h,false);
if (hp_ratio > 0.3) draw_set_color(make_color_rgb(255,123,48));
else draw_set_color(make_color_rgb(230,55,48));
draw_rectangle(bar_x,bar_y,bar_x+bar_w*hp_ratio,bar_y+bar_h,false);
draw_set_color(c_white);
draw_rectangle(bar_x,bar_y,bar_x+bar_w,bar_y+bar_h,true);
draw_text(bar_x,bar_y+18,"HP " + string(player_hp) + "/" + string(player_hp_max));
draw_set_color(c_white); draw_set_font(-1);
