var dt = delta_time / 1000000;
var left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var accel = keyboard_check(vk_up) || keyboard_check(ord("W"));
var brake = keyboard_check(vk_down) || keyboard_check(ord("S")) || keyboard_check(vk_space);

var player_segment = racer_find_segment(position, cfg.segment_length, track);
var speed_ratio = speed / cfg.max_speed;

if (left) {
    player_x -= cfg.steering * dt * 60 * (0.35 + speed_ratio);
}
if (right) {
    player_x += cfg.steering * dt * 60 * (0.35 + speed_ratio);
}

player_x -= speed_ratio * player_segment.curve * cfg.centrifugal * dt;
steer_amount = lerp(steer_amount, (right - left), 0.18);

if (accel) {
    speed += cfg.acceleration * dt * 60;
} else if (brake) {
    speed -= cfg.braking * dt * 60;
} else {
    speed -= cfg.deceleration * dt * 60;
}

if (abs(player_x) > 1) {
    speed -= cfg.offroad_deceleration * dt * 60;
    player_x = clamp(player_x, -1.45, 1.45);
}

speed = clamp(speed, 0, cfg.max_speed);
position += speed * dt;
position = position mod track_length;
lap_timer += dt;

if (position < last_lap_position) {
    lap_count += 1;
    best_lap = is_undefined(best_lap) ? lap_timer : min(best_lap, lap_timer);
    lap_timer = 0;
}
last_lap_position = position;

if (keyboard_check_pressed(ord("R"))) {
    position = 0;
    player_x = 0;
    speed = 0;
    lap_timer = 0;
    lap_count = 0;
    best_lap = undefined;
}
