
y += vSpeed;
// Movimiento del disparo
x += lengthdir_x(speed, direction); // Movimiento lento en la dirección establecida
y += lengthdir_y(speed, direction);

// Giro del disparo
angle += rotation_speed; // Incrementa el ángulo para girar el disparo

// Aplicar el giro al sprite
image_angle = angle; // Asigna el ángulo de rotación al sprite
