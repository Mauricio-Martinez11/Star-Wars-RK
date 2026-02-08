// Mover la bala en la dirección establecida
x += lengthdir_x(vSpeed, direction);
y += lengthdir_y(vSpeed, direction);

// Destruir la bala si sale de la pantalla
if (x < 0 || x > room_width || y < 0 || y > room_height) {
    instance_destroy();
}
