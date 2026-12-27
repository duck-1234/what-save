draw_self();
var r = clamp(hp / hp_max, 0, 1);
draw_set_color(make_color_rgb(27,22,25)); draw_rectangle(x-33,y-78,x+33,y-71,false);
draw_set_color(make_color_rgb(255,112,35)); draw_rectangle(x-33,y-78,x-33+66*r,y-71,false);
draw_set_color(c_white);
