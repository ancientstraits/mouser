x -= advance * DT;
y -= advance * DT;
w += 2 * advance * DT;
h += 2 * advance * DT;

alpha -= faderate * DT;
if (alpha <= 0.0)
    instance_destroy();
