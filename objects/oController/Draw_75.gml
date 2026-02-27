var baseWidth = 160;
var baseHeight = 144;

var screenWidth = display_get_gui_width();
var screenHeight = display_get_gui_height();

var scale = floor(min(screenWidth / baseWidth, screenHeight / baseHeight));
if (scale < 1) scale = 1;

var finalWidth = baseWidth * scale;
var finalHeight = baseHeight * scale;

var offsetX = (screenWidth - finalWidth) * 0.5;
var offsetY = (screenHeight - finalHeight) * 0.5;

draw_clear(c_black);

shader_set(shd);

draw_surface_ext(
    application_surface,
    offsetX,
    offsetY,
    scale,
    scale,
    0,
    c_white,
    1
);

shader_reset();
