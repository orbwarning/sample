/// @function racer_draw_gradient(x1, y1, x2, y2, top_color, bottom_color)
function racer_draw_gradient(_x1, _y1, _x2, _y2, _top, _bottom) {
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_color(_x1, _y1, _top, 1);
    draw_vertex_color(_x2, _y1, _top, 1);
    draw_vertex_color(_x1, _y2, _bottom, 1);
    draw_vertex_color(_x2, _y2, _bottom, 1);
    draw_primitive_end();
}

/// @function racer_draw_quad(x1, y1, w1, x2, y2, w2, color)
function racer_draw_quad(_x1, _y1, _w1, _x2, _y2, _w2, _color) {
    draw_set_color(_color);
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex(_x1 - _w1, _y1);
    draw_vertex(_x1 + _w1, _y1);
    draw_vertex(_x2 - _w2, _y2);
    draw_vertex(_x2 + _w2, _y2);
    draw_primitive_end();
}

/// @function racer_draw_segment(width, lanes, x1, y1, w1, x2, y2, w2, palette_index, config)
function racer_draw_segment(_screen_w, _lanes, _x1, _y1, _w1, _x2, _y2, _w2, _palette, _cfg) {
    var light = (_palette == 0);
    var grass = light ? _cfg.grass_light : _cfg.grass_dark;
    var rumble = light ? _cfg.rumble_light : _cfg.rumble_dark;
    var road = light ? _cfg.road_light : _cfg.road_dark;
    var lane = light ? _cfg.lane_light : _cfg.lane_dark;

    racer_draw_quad(_screen_w / 2, _y1, _screen_w, _screen_w / 2, _y2, _screen_w, grass);
    racer_draw_quad(_x1, _y1, _w1 * 1.22, _x2, _y2, _w2 * 1.22, rumble);
    racer_draw_quad(_x1, _y1, _w1, _x2, _y2, _w2, road);

    if (light) {
        var lane_w1 = (_w1 * 2) / _lanes;
        var lane_w2 = (_w2 * 2) / _lanes;
        for (var lane_index = 1; lane_index < _lanes; lane_index++) {
            var lane_x1 = _x1 - _w1 + (lane_w1 * lane_index);
            var lane_x2 = _x2 - _w2 + (lane_w2 * lane_index);
            racer_draw_quad(lane_x1, _y1, max(1, _w1 * 0.018), lane_x2, _y2, max(1, _w2 * 0.018), lane);
        }
    }
}

/// @function racer_draw_prop(kind, screen_x, screen_y, scale, side)
function racer_draw_prop(_kind, _x, _y, _scale, _side) {
    var s = clamp(_scale, 0.15, 2.5);
    if (_kind == "palm") {
        draw_set_color(make_color_rgb(116, 70, 28));
        draw_rectangle(_x - 4 * s, _y - 55 * s, _x + 4 * s, _y, false);
        draw_set_color(make_color_rgb(20, 112, 43));
        for (var i = 0; i < 6; i++) {
            var ang = degtorad(i * 60 + 10);
            draw_triangle(_x, _y - 58 * s, _x + cos(ang) * 55 * s, _y - 58 * s + sin(ang) * 22 * s, _x + cos(ang + 0.35) * 24 * s, _y - 58 * s + sin(ang + 0.35) * 12 * s, false);
        }
    } else if (_kind == "lamp") {
        draw_set_color(c_black);
        draw_rectangle(_x - 2 * s, _y - 70 * s, _x + 2 * s, _y, false);
        draw_line_width(_x, _y - 70 * s, _x + _side * 25 * s, _y - 78 * s, max(1, 2 * s));
        draw_set_color(c_yellow);
        draw_circle(_x + _side * 29 * s, _y - 78 * s, 7 * s, false);
    } else if (_kind == "sign") {
        draw_set_color(c_black);
        draw_rectangle(_x - 2 * s, _y - 50 * s, _x + 2 * s, _y, false);
        draw_set_color(make_color_rgb(220, 45, 54));
        draw_rectangle(_x - 30 * s, _y - 90 * s, _x + 30 * s, _y - 50 * s, false);
        draw_set_color(c_white);
        draw_text_transformed(_x - 22 * s, _y - 82 * s, "GO!", s, s, 0);
    }
}

/// @function racer_draw_car(screen_w, screen_h, steer, speed_ratio)
function racer_draw_car(_w, _h, _steer, _speed_ratio) {
    var cx = _w * 0.5 + _steer * 24;
    var cy = _h - 78 + sin(current_time / 55) * _speed_ratio * 2;
    draw_set_color(make_color_rgb(235, 32, 48));
    draw_triangle(cx - 86, cy + 38, cx + 86, cy + 38, cx + 58, cy - 38, false);
    draw_triangle(cx - 86, cy + 38, cx - 58, cy - 38, cx + 58, cy - 38, false);
    draw_set_color(make_color_rgb(40, 48, 70));
    draw_triangle(cx - 35, cy - 12, cx + 35, cy - 12, cx + 22, cy - 46, false);
    draw_set_color(c_black);
    draw_rectangle(cx - 74, cy + 24, cx - 36, cy + 48, false);
    draw_rectangle(cx + 36, cy + 24, cx + 74, cy + 48, false);
    draw_set_color(c_white);
    draw_rectangle(cx - 20, cy + 20, cx + 20, cy + 32, false);
}
