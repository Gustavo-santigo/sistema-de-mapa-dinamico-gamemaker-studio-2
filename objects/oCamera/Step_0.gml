
if (keyboard_check_pressed(vk_tab)) {
    map = !map;
}

if (map) {
    zoom_target = max(
        room_width  / width,
        room_height / height
    );
} else {
    zoom_target = 1;
}
zoom = lerp(zoom, zoom_target, zoomSuave);

var viewW = width  * zoom;
var viewH = height * zoom;

camera_set_view_size(cam, viewW, viewH);

var irParaemX = target.x - viewW  * 0.5;
var irParaemY = target.y - viewH * 0.5;

var camx = camera_get_view_x(cam);
var camy = camera_get_view_y(cam);

camx = lerp(camx, irParaemX, seguir);
camy = lerp(camy, irParaemY, seguir);

camx = clamp(camx, 0, room_width  - viewW);
camy = clamp(camy, 0, room_height - viewH);

camera_set_view_pos(cam, floor(camx), floor(camy));
