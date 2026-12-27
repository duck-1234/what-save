// Initialize room objective totals after all room instances exist.
if(!global.rescue_count_initialized){global.rescue_total=instance_number(Obj_rescue_survivor);global.rescued_count=0;global.rescue_count_initialized=true;}
if(!global.relay_count_initialized){global.relay_total=instance_number(Obj_power_relay);global.relay_disabled=0;global.relay_count_initialized=true;}
global.stage_rescued=(global.rescue_total==0)||(global.rescued_count>=global.rescue_total);
global.stage1_rescued=global.stage_rescued;

// Boss completion state per room.
if(stage_index==1)global.stage1_boss_defeated=(instance_number(Obj_brazier_golem)==0);
if(stage_index==2)global.stage2_boss_defeated=(instance_number(Obj_researcher_boss)==0);
if(stage_index==3)global.stage3_boss_defeated=(instance_number(Obj_system_core)==0);

if (global.game_state == "cutscene") {
    cutscene_timer += 1;
    if (keyboard_check_pressed(vk_escape)) {
        global.cutscene_seen[stage_index - 1] = true;
        global.game_state = "playing";
        exit;
    }
    if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("E")) || cutscene_timer >= (stage_index == 1 ? 420 : 600)) {
        cutscene_page += 1;
        cutscene_timer = 0;
        if (cutscene_page >= array_length(cutscene_pages)) {
            global.cutscene_seen[stage_index - 1] = true;
            global.game_state = "playing";
        }
    }
    exit;
}
if(global.game_state=="playing"&&keyboard_check_pressed(ord("P"))){global.game_state="paused";exit;}
if(global.game_state=="paused"){if(keyboard_check_pressed(ord("P"))||keyboard_check_pressed(vk_escape))global.game_state="playing";if(keyboard_check_pressed(ord("T")))room_goto(title);exit;}
if(global.game_state=="gameover"){if(keyboard_check_pressed(ord("R")))room_restart();if(keyboard_check_pressed(ord("T")))room_goto(title);exit;}
if(global.game_state=="ending_choice"){
    if(keyboard_check_pressed(ord("1"))){global.ending_choice=1;global.game_state="ending_victo";}
    else if(keyboard_check_pressed(ord("2"))){global.ending_choice=2;global.game_state="ending_human";}
    exit;
}
if(global.game_state=="ending_victo"||global.game_state=="ending_human"){
    if(keyboard_check_pressed(vk_enter)||keyboard_check_pressed(ord("T")))room_goto(title);
    if(keyboard_check_pressed(ord("R")))room_goto(Room1);exit;
}
if(global.game_state!="playing")exit;

// Rescue the nearest civilian with one E press when the player is close.
if (keyboard_check_pressed(ord("E")) && global.game_state == "playing"
    && instance_exists(Obj_player) && instance_exists(Obj_rescue_survivor)) {
    var rescue_player = instance_nearest(x, y, Obj_player);
    if (rescue_player != noone) {
        var rescue_target = instance_nearest(rescue_player.x, rescue_player.y, Obj_rescue_survivor);
        if (rescue_target != noone && !rescue_target.rescued
            && point_distance(rescue_player.x, rescue_player.y, rescue_target.x, rescue_target.y) <= 150) {
            rescue_target.rescued = true;
            global.rescued_count += 1;
            global.score += 150;
            global.stage_rescued = (global.rescued_count >= global.rescue_total);
            global.stage1_rescued = global.stage_rescued;
            // The person is safely evacuated from the map at the moment of rescue.
            with (rescue_target) instance_destroy();
        }
    }
}

// Stage 3 relay puzzle: approach each console and press E to shut it down.
if(stage_index==3&&keyboard_check_pressed(ord("E"))&&instance_exists(Obj_player)){
    var player_ref=instance_nearest(x,y,Obj_player);
    if(player_ref!=noone&&instance_exists(Obj_power_relay)){
        var relay=instance_nearest(player_ref.x,player_ref.y,Obj_power_relay);
        if(relay!=noone&&relay.active&&point_distance(player_ref.x,player_ref.y,relay.x,relay.y)<relay.use_radius){
            relay.active=false;global.relay_disabled+=1;global.score+=100;
        }
    }
}

// Evacuation/exit unlock conditions differ by stage.
var can_leave=false;
if(stage_index==1)can_leave=global.stage_rescued&&global.stage1_boss_defeated;
if(stage_index==2)can_leave=global.stage_rescued&&global.stage2_boss_defeated;
if(stage_index==3)can_leave=(global.relay_disabled>=global.relay_total)&&global.stage3_boss_defeated;
if(keyboard_check_pressed(ord("E"))&&can_leave&&instance_exists(Obj_player)&&instance_exists(Obj_stage_exit)){
    var p=instance_nearest(x,y,Obj_player);var gate=instance_nearest(p.x,p.y,Obj_stage_exit);
    if(gate!=noone&&point_distance(p.x,p.y,gate.x,gate.y)<155){
        if(stage_index==1)room_goto(Room2);
        else if(stage_index==2)room_goto(Room3);
        else{global.stage1_clear=true;global.game_state="ending_choice";}
    }
}


