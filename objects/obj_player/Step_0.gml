if (mouse_check_button(mb_right)) {
    vx = vx * 0.9;
    vy = vy * 0.9;
} else {
    vx = window_mouse_get_delta_x();
    vy = window_mouse_get_delta_y();
}


col_handle();


xcam = lerp(xcam, 2 * vx, 0.1);
ycam = lerp(ycam, 2 * vy, 0.1);

camera_set_view_pos(view_camera[0], x - (view_wport[0] / 2) + xcam, y - (view_hport[0] / 2) + ycam);
