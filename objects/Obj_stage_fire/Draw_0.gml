draw_self();
// 작은 불길 체력 표시
var r = clamp(hp / hp_max, 0, 1);
draw_set_color(make_color_rgb(35,25,26));
draw_rectangle(x-35,y-53,x+35,y-47,false);
draw_set_color(make_color_rgb(255,125,38));
draw_rectangle(x-35,y-53,x-35+70*r,y-47,false);
draw_set_color(c_white);
