// Acts on obj_player
function col_handle() {
    var aabb = col_make_aabb();
    
    with (obj_box) {
        col_result = rectangle_in_rectangle(
            aabb.x1, aabb.y1, aabb.x2, aabb.y2,
            x, y, x + sprite_width, x + sprite_height
        )
    }
    
    x += vx;
    y += vy;
}
// Acts on obj_player
function col_make_aabb() {
    var aabb = {};
    aabb.x1 = min(x, vx) - radius;
    aabb.y1 = min(y, vy) - radius;
    aabb.x2 = max(x, vx) + 2 * radius;
    aabb.y2 = max(y, vy) + 2 * radius;
    return aabb;
}


function aabb_test() {
    
}

