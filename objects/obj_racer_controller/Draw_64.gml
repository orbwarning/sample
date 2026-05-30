draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_black);
draw_set_alpha(0.45);
draw_rectangle(18, 18, 330, 126, false);
draw_set_alpha(1);
draw_set_color(cfg.hud_color);
draw_text(30, 28, "2.5D RACER TEMPLATE");
draw_text(30, 52, "Speed: " + string(floor(speed / cfg.max_speed * 320)) + " km/h");
draw_text(30, 76, "Lap: " + string(lap_count + 1) + "  Time: " + string_format(lap_timer, 1, 2));
draw_text(30, 100, "Arrows/WASD drive, Space brakes, R resets");

draw_set_halign(fa_right);
if (!is_undefined(best_lap)) {
    draw_text(cfg.screen_w - 30, 28, "Best: " + string_format(best_lap, 1, 2));
}
draw_set_halign(fa_left);
