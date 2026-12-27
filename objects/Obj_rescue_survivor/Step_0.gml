if (rescued) {
    instance_destroy();
    exit;
}
if (global.game_state != "playing") exit;
