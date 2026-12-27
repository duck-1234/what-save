// Visible, non-solid web hook point
var pulse = 1 + 0.18 * sin(current_time / 180);
draw_set_alpha(0.75);
draw_set_color(make_color_rgb(255, 146, 60));
draw_circle(x, y, 12 * pulse, false);
draw_set_alpha(1);
draw_set_color(make_color_rgb(255, 230, 170));
draw_circle(x, y, 4, false);
draw_line(x - 8, y, x + 8, y);
draw_line(x, y - 8, x, y + 8);
draw_set_color(c_white);
