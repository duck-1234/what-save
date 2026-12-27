// Controller owns pause, retry and ending flow; freeze player outside active play.
if (global.game_state != "playing") exit;
if (player_hp <= 0) {
    global.game_state = "gameover";
    exit;
}
if (invuln_frames > 0) invuln_frames -= 1;
if (spray_damage_wait > 0) spray_damage_wait -= 1;

// 스프레이 확산 효과는 이번 프레임에 다시 계산
spray_effect_visible = false;
spray_effect_frame = 0;

// 좌우 이동 입력
var move_x = 0;
if (keyboard_check(ord("D")) || keyboard_check(vk_right)) move_x += 1;
if (keyboard_check(ord("A")) || keyboard_check(vk_left)) move_x -= 1;

// 웹을 잡고 있을 때 Shift는 회전 추진 1회, 평소에는 달리기
var current_speed = move_speed;
if (!web_active && keyboard_check(vk_shift)) current_speed = run_speed;

if (move_x != 0) facing = sign(move_x);

// 가장자리에서 바로 떨어지지 않도록 짧은 점프 유예(코요테 타임)와 입력 버퍼
if (drop_through_timer > 0) drop_through_timer -= 1;
if (on_ground) coyote_timer = coyote_max;
else coyote_timer = max(0, coyote_timer - 1);
var drop_pressed = on_ground && keyboard_check(ord("S")) && keyboard_check_pressed(vk_space);
if (drop_pressed) {
    drop_through_timer = 14;
    on_ground = false;
    coyote_timer = 0;
    jump_buffer_timer = 0;
    vsp = 2;
}
if (keyboard_check_pressed(vk_space) && !drop_pressed) jump_buffer_timer = jump_buffer_max;
else jump_buffer_timer = max(0, jump_buffer_timer - 1);

// X: 손도끼 1회 공격. Z: 누르는 동안 소화 스프레이 공격
if (keyboard_check_pressed(ord("X")) && attack_kind != 2) {
    attack_kind = 2;
    attack_age = 0;
    axe_hit_done = false;
} else if (attack_kind == 0 && keyboard_check(ord("Z"))) {
    attack_kind = 1;
    attack_age = 0;
}

if (attack_kind == 1) {
    if (keyboard_check(ord("Z"))) {
        attack_age += 1;

        // 시작 후 4프레임이 지나면 확산 효과 표시
        if (attack_age >= spray_effect_delay + 1) {
            spray_effect_visible = true;
            var effect_age = attack_age - (spray_effect_delay + 1);
            if (effect_age < 15) {
                // 처음에는 1, 2, 3, 4, 5 프레임 순서로 한 번 재생
                spray_effect_frame = floor(effect_age / 3);
            } else {
                // 이후 누르는 동안 4, 5 프레임만 반복
                spray_effect_frame = 3 + (floor((effect_age - 15) / 3) mod 2);
            }
        }

        // 확산 이펙트와 같은 방향/범위의 스프레이 충돌 박스
        // 전방 52~245px, 플레이어 상체 높이 구간에 닿은 적·불길만 피격
        if (spray_effect_visible && spray_damage_wait <= 0) {
            spray_hit_left = min(x + facing * 52, x + facing * 245);
            spray_hit_right = max(x + facing * 52, x + facing * 245);
            spray_hit_top = y - 100;
            spray_hit_bottom = y + 18;

            with (Obj_brazier_golem) {
                var overlaps_spray = bbox_right >= other.spray_hit_left
                    && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top
                    && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) {
                    hp = max(0, hp - other.spray_damage);
                }
            }

            with (Obj_stage_fire) {
                var overlaps_spray = bbox_right >= other.spray_hit_left
                    && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top
                    && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) hp = max(0, hp - other.spray_damage);
            }
            with (Obj_ash_crawler) {
                var overlaps_spray = bbox_right >= other.spray_hit_left && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) { hp = max(0, hp - other.spray_damage); stunned = max(stunned, 45); }
            }
            with (Obj_cinder_leaper) {
                var overlaps_spray = bbox_right >= other.spray_hit_left && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) hp = max(0, hp - other.spray_damage);
            }
        with (Obj_researcher_boss) {
                var overlaps_spray = bbox_right >= other.spray_hit_left && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) hp = max(0, hp - other.spray_damage);
            }
            with (Obj_security_drone) {
                var overlaps_spray = bbox_right >= other.spray_hit_left && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray) hp = max(0, hp - other.spray_damage);
            }
            with (Obj_system_core) {
                var overlaps_spray = bbox_right >= other.spray_hit_left && bbox_left <= other.spray_hit_right
                    && bbox_bottom >= other.spray_hit_top && bbox_top <= other.spray_hit_bottom;
                if (hp > 0 && overlaps_spray && global.relay_disabled >= global.relay_total) hp = max(0, hp - other.spray_damage);
            }
            spray_damage_wait = 9;
        }
    } else {
        attack_kind = 0;
        attack_age = 0;
    }
} else if (attack_kind == 2) {
    attack_age += 1;
    // 손도끼 휘두르는 활성 프레임에 전방 근접 공격 박스를 한 번 판정
    if (attack_age >= 4 && attack_age <= 8 && !axe_hit_done) {
        axe_hit_left = min(x + facing * 12, x + facing * 112);
        axe_hit_right = max(x + facing * 12, x + facing * 112);
        axe_hit_top = y - 82;
        axe_hit_bottom = y + 24;

        with (Obj_brazier_golem) {
            var overlaps_axe = bbox_right >= other.axe_hit_left
                && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top
                && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) {
                hp = max(0, hp - other.axe_damage);
            }
        }

        with (Obj_stage_fire) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) hp = max(0, hp - other.axe_damage);
        }
        with (Obj_ash_crawler) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) hp = max(0, hp - other.axe_damage);
        }
        with (Obj_cinder_leaper) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) hp = max(0, hp - other.axe_damage);
        }
        with (Obj_researcher_boss) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) hp = max(0, hp - other.axe_damage);
        }
        with (Obj_security_drone) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe) hp = max(0, hp - other.axe_damage);
        }
        with (Obj_system_core) {
            var overlaps_axe = bbox_right >= other.axe_hit_left && bbox_left <= other.axe_hit_right
                && bbox_bottom >= other.axe_hit_top && bbox_top <= other.axe_hit_bottom;
            if (hp > 0 && overlaps_axe && global.relay_disabled >= global.relay_total) hp = max(0, hp - other.axe_damage);
        }
        axe_hit_done = true;
    }
    if (attack_age >= 12) {
        attack_kind = 0;
        attack_age = 0;
    }
}

// Left click: attach only to a platform or a placed web-anchor instance.
// Clicking empty space or other objects will not create a rope.
if (mouse_check_button_pressed(mb_left)) {
    if (web_active) {
        // Release the line and carry the swing momentum into a launch.
        web_active = false;
        web_target_id = noone;
        vsp = rope_vy * rope_release_boost;
        air_hsp = rope_vx * rope_release_boost;
    } else {
        // Convert GUI cursor coordinates into room/world coordinates using the active camera.
        // This keeps clicking aligned even while the camera follows the player.
        var gui_mx = device_mouse_x_to_gui(0);
        var gui_my = device_mouse_y_to_gui(0);
        var cam = view_camera[0];
        var gui_w = max(1, display_get_gui_width());
        var gui_h = max(1, display_get_gui_height());
        var aim_x = camera_get_view_x(cam) + gui_mx * camera_get_view_width(cam) / gui_w;
        var aim_y = camera_get_view_y(cam) + gui_my * camera_get_view_height(cam) / gui_h;
        var shot_distance = point_distance(x, y, aim_x, aim_y);
        var hook_target = noone;

        if (shot_distance <= web_max_range) {
            // Hook to a stable platform first, then to an intact crumble platform.
            // collision_point returns the instance under the converted room-space cursor.
            hook_target = collision_point(aim_x, aim_y, Obj_stage_platform, false, true);

            if (hook_target == noone) {
                var crumble_target = collision_point(aim_x, aim_y, Obj_crumble_platform, false, true);
                if (crumble_target != noone && !crumble_target.is_broken) {
                    hook_target = crumble_target;
                }
            }

            // Designated anchor points have a forgiving 36px clickable radius.
            if (hook_target == noone) {
                var anchor = instance_nearest(aim_x, aim_y, Obj_web_anchor);
                if (anchor != noone && point_distance(aim_x, aim_y, anchor.x, anchor.y) <= max(anchor.hook_radius, 36)) {
                    hook_target = anchor;
                }
            }

            if (hook_target != noone) {
                web_target_id = hook_target;
                web_offset_x = aim_x - hook_target.x;
                web_offset_y = aim_y - hook_target.y;
                web_x = aim_x;
                web_y = aim_y;
                web_active = true;
                rope_length = max(rope_min_length, shot_distance);
                rope_swing_used = false;
                // Preserve current movement so the grapple catches the player's momentum.
                rope_vx = air_hsp + move_x * current_speed * 0.35;
                rope_vy = vsp;
            }
        }
    }
}

// Right click releases the rope.
if (mouse_check_button_pressed(mb_right) && web_active) {
    web_active = false;
    web_target_id = noone;
    vsp = rope_vy * rope_release_boost;
    air_hsp = rope_vx * rope_release_boost;
}

// Keep the hook fixed to the platform/anchor instance. Release if it disappears.
if (web_active) {
    if (!instance_exists(web_target_id)) {
        web_active = false;
        web_target_id = noone;
        vsp = rope_vy * rope_release_boost;
        air_hsp = rope_vx * rope_release_boost;
    } else if (web_target_id.object_index == Obj_crumble_platform && web_target_id.is_broken) {
        web_active = false;
        web_target_id = noone;
        vsp = rope_vy * rope_release_boost;
        air_hsp = rope_vx * rope_release_boost;
    } else {
        web_x = web_target_id.x + web_offset_x;
        web_y = web_target_id.y + web_offset_y;
    }
}

var old_x = x;
var old_y = y;

if (web_active) {
    // Space를 누르고 있으면 로프를 감아 당김
    if (keyboard_check(vk_space)) {
        rope_length = max(rope_min_length, rope_length - rope_reel_speed);
    }

    // Shift를 누르면 연결할 때마다 한 번만 접선 방향 추진
    if (keyboard_check_pressed(vk_shift) && !rope_swing_used) {
        var dx = x - web_x;
        var dy = y - web_y;
        var d = max(1, point_distance(x, y, web_x, web_y));
        var tangent_x = -dy / d;
        var tangent_y = dx / d;

        // 바라보는 방향으로 회전 추진
        if (tangent_x * facing < 0) {
            tangent_x = -tangent_x;
            tangent_y = -tangent_y;
        }

        rope_vx += tangent_x * rope_swing_power;
        rope_vy += tangent_y * rope_swing_power;
        rope_swing_used = true;
    }

    // Pendulum swing: gravity accelerates the body and A/D pumps along the rope tangent.
    // Holding Space reels the line; directional input steers the swing instead of walking in air.
    var radial_x = x - web_x;
    var radial_y = y - web_y;
    var radial_len = max(1, point_distance(x, y, web_x, web_y));
    var tangent_x = -radial_y / radial_len;
    var tangent_y = radial_x / radial_len;

    if (move_x != 0) {
        if (tangent_x * move_x < 0) {
            tangent_x = -tangent_x;
            tangent_y = -tangent_y;
        }
        rope_vx += tangent_x * rope_swing_accel;
        rope_vy += tangent_y * rope_swing_accel;
    }

    // Gravity and mild air drag create a continuous arc; Shift remains a one-shot boost.
    rope_vy = min(rope_vy + gravity_force, max_fall_speed);
    rope_vx *= 0.998;
    rope_vy *= 0.998;
    var rope_speed = point_distance(0, 0, rope_vx, rope_vy);
    if (rope_speed > rope_max_speed) {
        rope_vx = rope_vx / rope_speed * rope_max_speed;
        rope_vy = rope_vy / rope_speed * rope_max_speed;
    }

    x += rope_vx;
    y += rope_vy;

    // 로프 길이보다 멀어지면 길이 안쪽으로 당기고 바깥쪽 속도를 제거
    var rope_dx = x - web_x;
    var rope_dy = y - web_y;
    var rope_dist = point_distance(x, y, web_x, web_y);

    if (rope_dist > rope_length && rope_dist > 0) {
        var nx = rope_dx / rope_dist;
        var ny = rope_dy / rope_dist;
        x = web_x + nx * rope_length;
        y = web_y + ny * rope_length;

        var outward_speed = rope_vx * nx + rope_vy * ny;
        if (outward_speed > 0) {
            rope_vx -= outward_speed * nx;
            rope_vy -= outward_speed * ny;
        }
    }
} else {
    // 일반 이동 + 로프에서 풀려난 뒤 남은 수평 관성
    x += move_x * current_speed + air_hsp;
    air_hsp *= 0.92;

    // 바닥 가장자리에서도 짧은 시간 안에 Space를 누르면 점프
    if (jump_buffer_timer > 0 && coyote_timer > 0) {
        vsp = jump_speed;
        on_ground = false;
        coyote_timer = 0;
        jump_buffer_timer = 0;
        image_index = 0;
    }

    // 중력 적용
    vsp = min(vsp + gravity_force, max_fall_speed);
    y += vsp;
}

// 한 방향 발판 충돌: 위에서 내려올 때만 발판 윗면에 착지합니다.
// 발판 옆면과 밑면은 통과하므로 가장자리에 걸려 순간이동할 일이 없습니다.
on_ground = false;
old_feet = old_y + player_body_h * 0.5;
new_feet = y + player_body_h * 0.5;
player_left = x - player_body_w * 0.5;
player_right = x + player_body_w * 0.5;
landing_top = room_height + 10000;

if (y >= old_y && drop_through_timer <= 0) {
    // Stable ledges.
    with (Obj_stage_platform) {
        var horizontal_overlap = (other.player_right > bbox_left + 2)
            && (other.player_left < bbox_right - 2);
        var crossed_top = (other.old_feet <= bbox_top + 2)
            && (other.new_feet >= bbox_top);
        if (horizontal_overlap && crossed_top && bbox_top < other.landing_top) {
            other.landing_top = bbox_top;
        }
    }

    // Crumbling ledges use the same one-way landing rule while intact.
    with (Obj_crumble_platform) {
        if (!is_broken) {
            var horizontal_overlap = (other.player_right > bbox_left + 2)
                && (other.player_left < bbox_right - 2);
            var crossed_top = (other.old_feet <= bbox_top + 2)
                && (other.new_feet >= bbox_top);
            if (horizontal_overlap && crossed_top && bbox_top < other.landing_top) {
                other.landing_top = bbox_top;
            }
        }
    }

    if (landing_top < room_height + 10000) {
        y = landing_top - player_body_h * 0.5;
        vsp = 0;
        rope_vy = 0;
        on_ground = true;
    }
}

// 안전망: 맵 아래로 떨어지면 시작 지점으로 복귀
if (y > room_height + 160) {
    x = 96; y = 610; vsp = 0; rope_vx = 0; rope_vy = 0; air_hsp = 0;
    on_ground = false;
    coyote_timer = 0;
}

// 공격 스프라이트 우선, 그 외 로프/점프/이동/대기 순서
if (attack_kind == 1) {
    sprite_index = Spr_player_spray;
    image_xscale = attack_sprite_scale * facing;
    image_yscale = attack_sprite_scale;
    image_speed = 0;
    image_index = floor((attack_age mod 12) / 3);
} else if (attack_kind == 2) {
    sprite_index = Spr_player_axe;
    image_xscale = attack_sprite_scale * facing;
    image_yscale = attack_sprite_scale;
    image_speed = 0;
    image_index = clamp(floor(attack_age / 3), 0, 3);
} else if (web_active) {
    // 웹을 쓰는 동안 점프 시트 3번째 프레임에 고정
    sprite_index = Spr_player_jump;
    image_xscale = jump_sprite_scale * facing;
    image_yscale = jump_sprite_scale;
    image_speed = 0;
    image_index = 2;
} else if (!on_ground) {
    sprite_index = Spr_player_jump;
    image_xscale = jump_sprite_scale * facing;
    image_yscale = jump_sprite_scale;
    image_speed = 0.12;
} else if (move_x != 0) {
    sprite_index = Spr_player_move;
    image_xscale = 0.5 * facing;
    image_yscale = 0.5;
    image_speed = 1;
} else {
    sprite_index = Spr_player_idle;
    image_xscale = 0.215 * facing;
    image_yscale = 0.215;
    image_speed = 0.5;
}

// 룸 좌우 경계 제한
// 플레이어 원점은 중앙이므로 몸 폭의 절반만큼 룸 경계에서 여유를 둡니다.
x = clamp(x, player_body_w * 0.5, room_width - player_body_w * 0.5);

// 카메라 추적
var cam = view_camera[0];
var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);
var cam_x = clamp(x - cam_w * 0.35, 0, max(0, room_width - cam_w));
var cam_y = clamp(y - cam_h * 0.5, 0, max(0, room_height - cam_h));
camera_set_view_pos(cam, cam_x, cam_y);
