// Acts on obj_player
function col_handle() {
    var aabb = col_make_aabb();
    var col_boxes = [];
    
    with (obj_box) {
        var col_result = rectangle_in_rectangle(
            aabb.x1, aabb.y1, aabb.x2, aabb.y2,
            x, y, x + sprite_width, y + sprite_height
        );
        if (col_result > 0) {
            array_push(col_boxes, self);
        }
    }
    
    
    for (var i = 0; i < array_length(col_boxes); i++) {
        var b = col_boxes[i];
        b.collided = col_resolve(b.x, b.y, b.x + b.sprite_width, b.y + b.sprite_height);
    }
    
    x += vx;
    y += vy;
}
// Acts on obj_player
function col_make_aabb() {
    var aabb = {};
    aabb.x1 = min(x, x + vx) - radius;
    aabb.y1 = min(y, y + vy) - radius;
    aabb.x2 = max(x, x + vx) + radius;
    aabb.y2 = max(y, y + vy) + radius;
    return aabb;
}

function col_resolve(rx1, ry1, rx2, ry2) {
    var nx = x + vx, ny = y + vy;
    var bx = col_between(x + vx, rx1 - radius, rx2 + radius);
    var by = col_between(y + vy, ry1 - radius, ry2 + radius);
    var collided = false;
    
    if (by && (x + radius) <= rx1 && (x + vx + radius) > rx1) {
        nx = rx1 - radius;
        collided = true;
    }
    if (by && (x - radius) >= rx2 && (x + vx - radius) < rx2) {
        nx = rx2 + radius;
        collided = true;
    }
    if (bx && (y + radius) <= ry1 && (y + vy + radius) > ry1) {
        ny = ry1 - radius;
        collided = true;
    }
    if (bx && (y - radius) >= ry2 && (y + vy - radius) < ry2) {
        ny = ry2 + radius;
        collided = true;
    }
    
    vx = nx - x;
    vy = ny - y;
    return collided;
}

function col_between(val, a, b) {
    return val > a && val < b;
}

