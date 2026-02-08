/// @description Insert description here
// You can write your code in this editor

// Expansión del anillo
image_xscale += expand_speed * (1 / room_speed);
image_yscale += expand_speed * (1 / room_speed);
// Movimiento hacia abajo
 
 
// Limitar el tamaño del anillo
if (image_xscale >= max_scale) {
    instance_destroy(); // Destruye el anillo al alcanzar el tamaño máximo
}
 
 
// Movimiento hacia abajo
y += 2; // Cambia '2' a la velocidad deseada
 
 
if (y > room_height + sprite_height) {
    instance_destroy();
}
 
 
