if (collided) {
    var after = instance_create_layer(x, y, layer, obj_boxafterimage);
    after.w = sprite_width;
    after.h = sprite_height;
    collided = false;
}
