// 웹 줄과 연결 지점 표시
if (web_active) {
    draw_set_alpha(0.9);
    draw_set_color(make_color_rgb(235, 242, 245));
    draw_line_width(x, y - player_body_h * 0.55, web_x, web_y, 3);

    draw_set_color(make_color_rgb(255, 112, 45));
    draw_circle(web_x, web_y, 6, false);

    draw_set_alpha(1);
    draw_set_color(c_white);
}


draw_self();

// 스프레이 시작 4프레임 뒤 확산 이펙트를 그립니다. 스프라이트 원점은 좌측 중앙입니다.
if (spray_effect_visible && attack_kind == 1) {
    var effect_x = x + facing * 52;
    var effect_y = y - 48;
    draw_sprite_ext(Spr_spray_spread, spray_effect_frame, effect_x, effect_y,
        0.78 * facing, 0.78, 0, c_white, 0.96);
}

