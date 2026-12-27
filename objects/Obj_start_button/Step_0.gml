var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
var bx1 = (gui_w - button_w) * 0.5;
var by1 = gui_h * 0.78;
var bx2 = bx1 + button_w;
var by2 = by1 + button_h;
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
button_hover = (mx >= bx1 && mx <= bx2 && my >= by1 && my <= by2);
var start_game = (button_hover && mouse_check_button_pressed(mb_left))
    || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
if (start_game) {
    global.cutscene_seen = [false, false, false];
    global.ending_choice = 0;
    room_goto(Room1);
}
