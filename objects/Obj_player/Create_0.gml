move_speed = 6;
run_speed = 9;
facing = 1;
mask_index = Spr_player_move; // 공격/점프 스프라이트로 바뀌어도 충돌 크기는 일정하게 유지

// 점프와 중력
vsp = 0;
gravity_force = 0.65;
jump_speed = -13;
max_fall_speed = 16;
on_ground = false;
coyote_max = 7;
coyote_timer = 0;
jump_buffer_max = 7;
jump_buffer_timer = 0;
drop_through_timer = 0;

player_body_h = 140;
player_body_w = 90; // 충돌 판정용 고정 폭
jump_sprite_scale = (player_body_h / sprite_get_height(Spr_player_jump)) * 1.5;

// 웹/로프 설정
web_active = false;
web_x = x;
web_y = y;
web_target_id = noone;
web_offset_x = 0;
web_offset_y = 0;
web_max_range = 600;
rope_length = 0;
rope_min_length = 70;
rope_reel_speed = 4;
rope_swing_power = 8;
rope_swing_accel = 0.42;
rope_max_speed = 17;
rope_release_boost = 1.08;
rope_swing_used = false;
rope_vx = 0;
rope_vy = 0;
air_hsp = 0;

image_speed = 0;
image_index = 0;

// 카메라 설정
view_enabled[0] = true;
view_visible[0] = true;

var cam = view_camera[0];
camera_set_view_size(cam, 1366, 768);
camera_set_view_pos(cam, 0, 0);

// 전투/체력 설정
player_hp_max = 100;
player_hp = player_hp_max;
invuln_frames = 0;

// 공격 상태: 0=없음, 1=소화 스프레이(Z), 2=손도끼(X)
attack_kind = 0;
attack_age = 0;
axe_hit_done = false;
spray_damage_wait = 0;
spray_damage = 8;
axe_damage = 35;
attack_sprite_scale = player_body_h / sprite_get_height(Spr_player_spray);


// 스프레이 확산 효과 애니메이션 상태
spray_effect_visible = false;
spray_effect_frame = 0;
spray_effect_delay = 4;
