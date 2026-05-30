/// OutRun-style 2.5D racing template controller.
cfg = racer_config();
display_set_gui_size(cfg.screen_w, cfg.screen_h);

track = racer_build_track(cfg);
track_length = array_length(track) * cfg.segment_length;
position = 0;
player_x = 0;
speed = 0;
steer_amount = 0;
lap_timer = 0;
best_lap = undefined;
lap_count = 0;

camera_depth = 1 / tan(degtorad(cfg.field_of_view / 2));
base_segment = track[0];
last_lap_position = 0;
