/// @function racer_build_track(config)
/// @description Creates an OutRun-style track made of straights, curves, hills and roadside props.
function racer_build_track(_cfg) {
    var segments = [];
    var z = 0;

    function add_section(_count, _curve, _hill, _palette) {
        var start = array_length(segments);
        repeat (_count) {
            var i = array_length(segments);
            var t = (i - start) / max(1, _count - 1);
            var ease = racer_ease_in_out(0, 1, t);
            var y = _hill * sin(t * pi);
            var sign_kind = ((i mod 37) == 0) ? choose("palm", "sign", "lamp") : "";
            array_push(segments, {
                index: i,
                p1: { world: { x: 0, y: y, z: z }, camera: {}, screen: {} },
                p2: { world: { x: 0, y: y, z: z + _cfg.segment_length }, camera: {}, screen: {} },
                curve: _curve * ease,
                color: _palette,
                sprite: sign_kind,
                side: choose(-1, 1),
            });
            z += _cfg.segment_length;
        }
    }

    var light = 0;
    var dark = 1;
    add_section(35, 0, 0, light);
    add_section(60, 0.85, 320, dark);
    add_section(45, -1.15, -250, light);
    add_section(55, 0.35, 520, dark);
    add_section(50, -0.70, 0, light);
    add_section(40, 0, -420, dark);
    add_section(65, 1.25, 260, light);
    add_section(70, -0.95, 160, dark);

    return segments;
}

/// @function racer_find_segment(position, segment_length, segments)
function racer_find_segment(_position, _segment_length, _segments) {
    var index = floor(_position / _segment_length) mod array_length(_segments);
    return _segments[index];
}

/// @function racer_ease_in_out(a, b, percent)
function racer_ease_in_out(_a, _b, _percent) {
    return _a + (_b - _a) * ((-cos(_percent * pi) / 2) + 0.5);
}

/// @function racer_percent_remaining(n, total)
function racer_percent_remaining(_n, _total) {
    return (_n mod _total) / _total;
}

/// @function racer_project(point, camera_x, camera_y, camera_z, camera_depth, width, height, road_width)
function racer_project(_point, _camera_x, _camera_y, _camera_z, _camera_depth, _width, _height, _road_width) {
    _point.camera.x = _point.world.x - _camera_x;
    _point.camera.y = _point.world.y - _camera_y;
    _point.camera.z = _point.world.z - _camera_z;

    if (_point.camera.z <= 0) {
        _point.camera.z += 0.0001;
    }

    _point.screen.scale = _camera_depth / _point.camera.z;
    _point.screen.x = round((_width / 2) + (_point.screen.scale * _point.camera.x * _width / 2));
    _point.screen.y = round((_height / 2) - (_point.screen.scale * _point.camera.y * _height / 2));
    _point.screen.w = round(_point.screen.scale * _road_width * _width / 2);
}
