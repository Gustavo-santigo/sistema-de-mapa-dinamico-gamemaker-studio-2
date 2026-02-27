var base_w = width;
var base_h = height;

var screen_w = display_get_gui_width();
var screen_h = display_get_gui_height();

var scale = floor(min(screen_w / base_w, screen_h / base_h));
if (scale < 1) scale = 1;

var final_w = base_w * scale;
var final_h = base_h * scale;

var offset_x = (screen_w - final_w) * 0.5;
var offset_y = (screen_h - final_h) * 0.5;

draw_clear(c_black);

shader_set(shd);

draw_surface_ext(
    application_surface,
    offset_x,
    offset_y,
    scale,
    scale,
    0,
    c_white,
    1
);

shader_reset();
