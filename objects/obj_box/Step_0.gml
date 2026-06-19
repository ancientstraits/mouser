if (col_result > 0) {
    image_alpha = 0.5;
}

image_alpha = clamp(image_alpha + (1 / fps), 0.0, 1.0);
