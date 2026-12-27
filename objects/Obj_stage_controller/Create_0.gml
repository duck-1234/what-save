// Identify current room and initialize only room-local objectives.
if (room == Room1) { stage_index=1; mission_title="STAGE 1: FIRE SCENE"; global.score=0; }
else if (room == Room2) { stage_index=2; mission_title="STAGE 2: BURNED RUINS"; }
else { stage_index=3; mission_title="STAGE 3: RESEARCH COMPLEX"; }
global.current_stage=stage_index;
global.game_state="playing";
global.rescue_total=0;global.rescued_count=0;global.rescue_count_initialized=false;global.stage_rescued=false;
global.relay_total=0;global.relay_disabled=0;global.relay_count_initialized=false;
global.stage1_rescued=false;global.stage1_boss_defeated=false;global.stage2_boss_defeated=false;global.stage3_boss_defeated=false;global.stage1_clear=false;
if(!variable_global_exists("score"))global.score=0;
if(!variable_global_exists("ending_choice"))global.ending_choice=0;
if (!variable_global_exists("cutscene_seen")) global.cutscene_seen = [false, false, false];
if (!variable_global_exists("ko_cutscene_sprites")) {
    var ko_cutscene_files = [
        "ko_cutscene_01.png", "ko_cutscene_02.png", "ko_cutscene_03.png",
        "ko_cutscene_04.png", "ko_cutscene_05.png", "ko_cutscene_06.png",
        "ko_cutscene_07.png", "ko_cutscene_08.png", "ko_cutscene_09.png"
    ];
    global.ko_cutscene_sprites = array_create(9, -1);
    for (var ko_i = 0; ko_i < 9; ko_i++) {
        global.ko_cutscene_sprites[ko_i] = sprite_add(ko_cutscene_files[ko_i], 1, false, true, 0, 0);
    }
}
if (!variable_global_exists("ko_ending_sprites")) {
    global.ko_ending_sprites = [
        sprite_add("ko_ending_choice.png", 1, false, true, 0, 0),
        sprite_add("ko_ending_humanity.png", 1, false, true, 0, 0),
        sprite_add("ko_ending_living.png", 1, false, true, 0, 0)
    ];
}
if (!variable_global_exists("mother_storyboard_sprites")) {
    global.mother_storyboard_sprites = [
        sprite_add("mother_storyboard_early.png", 1, false, true, 0, 0),
        sprite_add("mother_storyboard_late.png", 1, false, true, 0, 0)
    ];
}
if (!variable_global_exists("ko_opening_sprites")) {
    global.ko_opening_sprites = array_create(7, -1);
    for (var ko_o = 0; ko_o < 7; ko_o++) {
        global.ko_opening_sprites[ko_o] = sprite_add("mother_opening_0" + string(ko_o + 1) + ".png", 1, false, true, 0, 0);
    }
}
cutscene_page = 0;
cutscene_timer = 0;
if (stage_index == 1) {
    cutscene_title = "오프닝 // 마더의 탄생";
    cutscene_speakers = ["내레이션", "내레이션", "내레이션", "내레이션", "내레이션", "마더", "무전기"];
    cutscene_pages = [
        "인류가 마지막 에너지 위기를 맞았을 때, 사람들은 더는 내일을 약속할 수 없었다.",
        "그때 인류는 도시를 관리하고, 무너진 사회를 다시 움직일 지성 마더를 만들었다.",
        "마더가 깨어난 뒤 도시에는 다시 불이 들어왔다. 사람들은 새로운 문명을 세웠다.",
        "하지만 번영은 더 많은 에너지를 요구했다. 도시는 멈추지 않고 팽창했다.",
        "새로운 발전소와 교통망이 늘어났지만, 남은 에너지는 빠르게 줄어들었다.",
        "에너지 부족. 공급 우선순위를 재조정합니다.",
        "마더가 멈춘 도시. 구조망은 침묵했다. 여기는 8구역… 들리나요? 아직 안에 사람이 있어요."
    ];
} else if (stage_index == 2) {
    cutscene_title = "구역 02 // 재의 도시";
    cutscene_speakers = ["구조대원", "구조 신호", "구조대원"];
    cutscene_pages = ["불길은 잦아들었지만 발전소 폭발이 남긴 재가 하늘을 덮었다. 금 간 고가도로와 불안정한 잔해가 길을 막고, 구조대의 통신도 점점 약해진다.", "누군가 구조 주파수에 가짜 좌표를 섞고 있다. 신호의 발신지는 전직 연구원 빅토가 남긴 장비다. 빅토는 생존자들 속에 숨어 있을지 모른다.", "생존자들 사이에서 빅토를 찾아내고, 그가 아는 정전의 진실을 들어라. 구조 신호를 교란하는 보안 장치를 멈춘 뒤 연구 단지로 향하라."];
} else {
    cutscene_title = "연구 단지 // 숨겨진 진실";
    cutscene_speakers = ["구조대원", "빅토", "미상의 기록"];
    cutscene_pages = ["연구 단지의 방화벽이 중앙 코어를 보호한다. 세 곳의 전력 릴레이를 끊어야 보안망이 풀리고, 마더와 직접 통신할 수 있다.", "나는 모두를 살리려고 마더와 도시를 멈췄다. 에너지가 돌아오면 문명은 다시 일어설 수 있다고 믿었다.", "정전은 사고가 아니었다. 빅토와 마더는 시민들의 에너지를 모으려고 도시를 멈췄다. 코어를 열고, 누구를 구할지 이제 네가 결정해야 한다."];
}
if (!global.cutscene_seen[stage_index - 1]) global.game_state = "cutscene";







