var w = cfg.screen_w;
var h = cfg.screen_h;
var horizon = h * cfg.horizon_ratio;

racer_draw_gradient(0, 0, w, horizon, cfg.sky_top, cfg.sky_bottom);
draw_set_color(make_color_rgb(238, 174, 80));
draw_circle(w * 0.80, horizon * 0.45, 34, false);
draw_set_color(make_color_rgb(76, 88, 126));
draw_triangle(0, horizon, w * 0.28, horizon - 90, w * 0.55, horizon, false);
draw_triangle(w * 0.40, horizon, w * 0.70, horizon - 120, w, horizon, false);

var base_index = floor(position / cfg.segment_length) mod array_length(track);
var base_percent = racer_percent_remaining(position, cfg.segment_length);
var player_segment = track[base_index];
var player_y = player_segment.p1.world.y;
var max_y = h;
var x = 0;
var dx = -player_segment.curve * base_percent;

for (var n = 0; n < cfg.draw_distance; n++) {
    var seg = track[(base_index + n) mod array_length(track)];
    var looped = seg.index < base_index;
    var camera_z = position - (looped ? track_length : 0);

    racer_project(seg.p1, (player_x * cfg.road_width) - x, cfg.camera_height + player_y, camera_z, camera_depth, w, h, cfg.road_width);
    racer_project(seg.p2, (player_x * cfg.road_width) - x - dx, cfg.camera_height + player_y, camera_z, camera_depth, w, h, cfg.road_width);

    x += dx;
    dx += seg.curve;

    if (seg.p1.camera.z <= camera_depth || seg.p2.screen.y >= max_y || seg.p2.screen.y >= seg.p1.screen.y) {
        continue;
    }

    racer_draw_segment(w, cfg.lanes, seg.p1.screen.x, seg.p1.screen.y, seg.p1.screen.w, seg.p2.screen.x, seg.p2.screen.y, seg.p2.screen.w, ((floor(seg.index / cfg.rumble_length) mod 2)), cfg);
    max_y = seg.p2.screen.y;
}

for (var p = cfg.draw_distance - 1; p > 0; p--) {
    var prop_seg = track[(base_index + p) mod array_length(track)];
    if (prop_seg.sprite == "") {
        continue;
    }
    var sx = prop_seg.p1.screen.x + prop_seg.side * prop_seg.p1.screen.w * 1.55;
    var sy = prop_seg.p1.screen.y;
    racer_draw_prop(prop_seg.sprite, sx, sy, prop_seg.p1.screen.scale * 6.5, prop_seg.side);
}

racer_draw_car(w, h, steer_amount, speed / cfg.max_speed);
