var gw = display_get_gui_width();
var gh = display_get_gui_height();
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);

// Cinematic opening uses cropped storyboard panels and the in-game rescuer sprite.
if (global.game_state == "cutscene") {
    var ko_opening = (stage_index == 1 && array_length(cutscene_pages) == 7);
    var ko_subtitle_sprite = -1;
    if (ko_opening) {
        draw_set_alpha(1);
        draw_set_alpha(0.82);
        draw_set_color(make_color_rgb(3, 8, 15));
        draw_rectangle(0, 0, gw, gh, false);
        draw_set_alpha(1);
        var ko_panel_page = clamp(cutscene_page, 0, 6);
        var ko_bg_sprite = -1;
        var ko_src_x = 0;
        var ko_src_y = 0;
        var ko_src_w = 0;
        var ko_src_h = 0;
        var ko_panel_scale = 1;
        var ko_panel_y = 0;
        if (ko_panel_page < 6) {
            ko_bg_sprite = (ko_panel_page < 4) ? global.mother_storyboard_sprites[0] : global.mother_storyboard_sprites[1];
            var ko_local_panel = (ko_panel_page < 4) ? ko_panel_page : ko_panel_page - 4;
            var ko_col = ko_local_panel mod 2;
            var ko_row = (ko_panel_page < 4) ? floor(ko_local_panel / 2) : 2;
            ko_src_x = ko_col * 896 + 4;
            ko_src_y = ko_row * 600 + 68;
            ko_src_w = 888;
            ko_src_h = 500;
            draw_sprite_part_ext(ko_bg_sprite, 0, ko_src_x, ko_src_y, ko_src_w, ko_src_h, 0, 0, gw / ko_src_w, gh / ko_src_h, c_white, 1);
        } else {
            ko_bg_sprite = global.mother_storyboard_sprites[1];
            ko_src_w = 1792;
            ko_src_h = 520;
            ko_panel_scale = gw / ko_src_w;
            ko_panel_y = (gh - ko_src_h * ko_panel_scale) * 0.5 - 42;
            // Keep the final panoramic rescue scene letterboxed to preserve the whole frame.
            draw_sprite_part_ext(ko_bg_sprite, 0, 0, 1880, ko_src_w, ko_src_h, 0, ko_panel_y, ko_panel_scale, ko_panel_scale, c_white, 1);
            var ko_player_frame = floor(current_time / 420) mod sprite_get_number(Spr_player_idle);
            draw_sprite_ext(Spr_player_idle, ko_player_frame, gw * 0.79, ko_panel_y + ko_src_h * ko_panel_scale - 78, 0.18, 0.18, 0, c_white, 1);
        }
        draw_set_alpha(0.10);
        draw_set_alpha(0.82);
        draw_set_color(make_color_rgb(3, 8, 15));
        draw_rectangle(0, 0, gw, gh, false);
        draw_set_alpha(1);
        draw_set_alpha(1);
        draw_set_color(c_white);
        ko_subtitle_sprite = global.ko_opening_sprites[ko_panel_page];
    } else {
        draw_set_alpha(0.28);
        draw_set_color(make_color_rgb(4, 10, 18));
        draw_rectangle(0, 0, gw, gh, false);
        draw_set_alpha(0.96);
        draw_rectangle(0, 0, gw, 76, false);
        draw_rectangle(0, gh - 260, gw, gh, false);
        draw_set_alpha(1);
        var ko_subtitle_index = (stage_index - 1) * 3 + cutscene_page;
        ko_subtitle_sprite = global.ko_cutscene_sprites[ko_subtitle_index];
    }
    // Victor appears beside the dialogue during the reveal in stage 3.
    if (stage_index == 3 && cutscene_page >= 1) {
        draw_set_alpha(0.88);
        draw_set_color(make_color_rgb(5, 12, 20));
        draw_rectangle(gw * 0.70, 96, gw - 32, gh - 250, false);
        draw_set_alpha(1);
        draw_sprite_ext(Spr_victo, 0, gw * 0.74, gh * 0.36, 0.42, 0.42, 0, c_white, 1);
        draw_set_halign(fa_center);
        draw_set_color(make_color_rgb(255, 180, 90));
        draw_text(gw * 0.83, gh - 272, "VICTO  //  FORMER ARCHITECT");
        draw_set_halign(fa_left);
    }
    if (ko_subtitle_sprite != -1) {
        var ko_subtitle_scale = min(1, (gw - 80) / sprite_get_width(ko_subtitle_sprite));
        var ko_subtitle_x = (gw - sprite_get_width(ko_subtitle_sprite) * ko_subtitle_scale) * 0.5;
        draw_sprite_ext(ko_subtitle_sprite, 0, ko_subtitle_x, gh - 230, ko_subtitle_scale, ko_subtitle_scale, 0, c_white, 1);
    }
    for (var i = 0; i < array_length(cutscene_pages); i++) {
        draw_set_color(i == cutscene_page ? make_color_rgb(255, 174, 86) : make_color_rgb(85, 98, 110));
        draw_circle(gw - 96 + i * 18, gh - 42, 4, false);
    }
    draw_set_halign(fa_right);
    draw_set_color(make_color_rgb(206, 216, 224));
    draw_text(gw - 54, gh - 76, "SPACE / ENTER  다음     ESC  건너뛰기");
    draw_set_halign(fa_left);
    draw_set_color(c_white);
    exit;
}
// Compact mission card and readable objective hierarchy.
draw_set_alpha(0.88);
draw_set_color(make_color_rgb(8, 17, 27));
draw_rectangle(24, 22, 450, 166, false);
draw_set_alpha(1);
draw_set_color(make_color_rgb(65, 205, 224));
draw_rectangle(24, 22, 29, 166, false);
draw_set_color(make_color_rgb(255, 181, 92));
draw_text(46, 34, "FIELD OPS   //   " + string(stage_index) + " OF 3");
draw_set_color(c_white);
draw_text(46, 59, mission_title);
if (stage_index < 3) {
    draw_text(46, 91, "SURVIVORS   " + string(global.rescued_count) + " / " + string(global.rescue_total));
    var objective_text = "RESCUE ALL  +  DEFEAT THE THREAT";
    if (stage_index == 2) objective_text = "RESCUE ALL  +  STOP THE RESEARCHER";
    draw_set_color(make_color_rgb(198, 211, 220));
    draw_text(46, 116, objective_text);
} else {
    draw_text(46, 91, "POWER RELAYS   " + string(global.relay_disabled) + " / " + string(global.relay_total));
    draw_set_color(make_color_rgb(198, 211, 220));
    draw_text(46, 116, global.relay_disabled < global.relay_total ? "DISABLE RELAYS TO EXPOSE THE CORE" : "SHIELD DOWN  //  DEFEAT THE CORE");
}
draw_set_color(make_color_rgb(255, 202, 125));
draw_text(46, 143, "SCORE  " + string(global.score));

// Health and survival status.
var p = instance_exists(Obj_player) ? instance_nearest(x, y, Obj_player) : noone;
if (p != noone) {
    var hx = gw - 286;
    draw_set_alpha(0.88);
    draw_set_color(make_color_rgb(8, 17, 27));
    draw_rectangle(hx - 18, 22, gw - 24, 86, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text(hx, 33, "VITALS   " + string(max(0, p.player_hp)) + " / " + string(p.player_hp_max));
    draw_set_color(make_color_rgb(52, 62, 72));
    draw_rectangle(hx, 59, gw - 48, 73, false);
    draw_set_color(p.player_hp <= 30 ? make_color_rgb(236, 76, 68) : make_color_rgb(82, 220, 164));
    draw_rectangle(hx, 59, hx + (gw - 48 - hx) * clamp(p.player_hp / p.player_hp_max, 0, 1), 73, false);
}

// Context prompt: tell the player what E will do before they press it.
var prompt = "";
if (p != noone) {
    if (instance_exists(Obj_rescue_survivor)) {
        var survivor = instance_nearest(p.x, p.y, Obj_rescue_survivor);
        if (survivor != noone && point_distance(p.x, p.y, survivor.x, survivor.y) <= 180) prompt = survivor.is_victo ? "E   RESCUE VICTO" : "E   RESCUE SURVIVOR";
    }
    if (stage_index == 3 && instance_exists(Obj_power_relay)) {
        var relay_near = instance_nearest(p.x, p.y, Obj_power_relay);
        if (relay_near != noone && relay_near.active && point_distance(p.x, p.y, relay_near.x, relay_near.y) < relay_near.use_radius) prompt = "E   DISABLE POWER RELAY";
    }
    var unlocked = (stage_index == 1 && global.stage_rescued && global.stage1_boss_defeated)
        || (stage_index == 2 && global.stage_rescued && global.stage2_boss_defeated)
        || (stage_index == 3 && global.relay_disabled >= global.relay_total && global.stage3_boss_defeated);
    if (unlocked && instance_exists(Obj_stage_exit)) {
        var gate = instance_nearest(p.x, p.y, Obj_stage_exit);
        if (gate != noone && point_distance(p.x, p.y, gate.x, gate.y) < 180) prompt = stage_index < 3 ? "E   EVACUATE  //  NEXT SECTOR" : "E   OPEN FINAL CHOICE";
    }
}
if (prompt != "") {
    draw_set_alpha(0.92);
    draw_set_color(make_color_rgb(8, 17, 27));
    draw_rectangle(gw * 0.5 - 190, gh - 112, gw * 0.5 + 190, gh - 68, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    draw_set_color(make_color_rgb(255, 206, 126));
    draw_text(gw * 0.5, gh - 100, prompt);
    draw_set_halign(fa_left);
}

// Persistent control strip reduces the need to remember keys.
draw_set_alpha(0.76);
draw_set_color(make_color_rgb(8, 17, 27));
draw_rectangle(24, gh - 48, gw - 24, gh - 18, false);
draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_color(make_color_rgb(199, 211, 219));
draw_text(gw * 0.5, gh - 42, "A/D MOVE     SPACE JUMP / REEL     SHIFT RUN / SWING     Z SPRAY     X AXE     E INTERACT     P PAUSE");
draw_set_halign(fa_left);

if (global.game_state == "paused" || global.game_state == "gameover" || global.game_state == "ending_choice" || global.game_state == "ending_victo" || global.game_state == "ending_human") {
    if (global.game_state == "ending_choice" || global.game_state == "ending_victo") {
        // Mother is online: use the active-core storyboard frame as the choice/outcome backdrop.
        draw_sprite_part_ext(global.mother_storyboard_sprites[0], 0, 900, 68, 888, 500, 0, 0, gw / 888, gh / 500, c_white, 1);
    } else if (global.game_state == "ending_human") {
        // Human-first ending: the matching storyboard frame shows Mother shut down.
        draw_sprite_part_ext(global.mother_storyboard_sprites[1], 0, 900, 1268, 888, 500, 0, 0, gw / 888, gh / 500, c_white, 1);
    } else {
        draw_set_alpha(0.82);
        draw_set_color(make_color_rgb(3, 8, 15));
        draw_rectangle(0, 0, gw, gh, false);
        draw_set_alpha(1);
    }
    draw_set_alpha((global.game_state == "paused" || global.game_state == "gameover") ? 0 : (global.game_state == "ending_choice" ? 0.60 : 0.40));
    draw_set_color(make_color_rgb(2, 7, 13));
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1);
    if (global.game_state == "ending_victo") {
        draw_sprite_ext(Spr_survivor, 0, gw * 0.18, gh * 0.79, 0.11, 0.11, 0, c_white, 0.88);
        draw_sprite_ext(Spr_survivor, 0, gw * 0.27, gh * 0.81, 0.11, 0.11, 0, c_white, 0.88);
    } else if (global.game_state == "ending_human") {
        for (var ko_survivor_i = 0; ko_survivor_i < 6; ko_survivor_i++) {
            draw_sprite_ext(Spr_survivor, 0, gw * (0.15 + ko_survivor_i * 0.12), gh * 0.82, 0.10, 0.10, 0, c_white, 0.95);
        }
    }
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    if (global.game_state == "paused") {
        draw_set_color(make_color_rgb(255, 185, 96));
        draw_text(gw * 0.5, gh * 0.38, "MISSION PAUSED");
        draw_set_color(c_white);
        draw_text(gw * 0.5, gh * 0.48, "P / ESC   RESUME");
        draw_text(gw * 0.5, gh * 0.55, "T   RETURN TO TITLE");
    } else if (global.game_state == "gameover") {
        draw_set_color(make_color_rgb(255, 103, 87));
        draw_text(gw * 0.5, gh * 0.38, "RESCUE FAILED");
        draw_set_color(c_white);
        draw_text(gw * 0.5, gh * 0.48, "R   RETRY THIS STAGE");
        draw_text(gw * 0.5, gh * 0.55, "T   RETURN TO TITLE");
    } else if (global.game_state == "ending_choice") {
        var ko_end_sprite = global.ko_ending_sprites[0];
        var ko_end_scale = min(1, (gw - 80) / sprite_get_width(ko_end_sprite));
        draw_sprite_ext(ko_end_sprite, 0, (gw - sprite_get_width(ko_end_sprite) * ko_end_scale) * 0.5, (gh - sprite_get_height(ko_end_sprite) * ko_end_scale) * 0.5, ko_end_scale, ko_end_scale, 0, c_white, 1);
    } else {
        var ko_end_index = global.game_state == "ending_victo" ? 1 : 2;
        var ko_end_sprite = global.ko_ending_sprites[ko_end_index];
        var ko_end_scale = min(1, (gw - 80) / sprite_get_width(ko_end_sprite));
        draw_sprite_ext(ko_end_sprite, 0, (gw - sprite_get_width(ko_end_sprite) * ko_end_scale) * 0.5, (gh - sprite_get_height(ko_end_sprite) * ko_end_scale) * 0.5, ko_end_scale, ko_end_scale, 0, c_white, 1);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);









