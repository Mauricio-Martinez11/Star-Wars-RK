// Llamar a c_points para definir las coordenadas
c_points();

// Control de la oleada
waveTime = 800;
nextWave = o_wave2;
alarm[0] = waveTime;

// Generar varios enemigos con poderes en posiciones aleatorias o con desplazamiento en Y
var number_of_enemies =	 irandom_range(2, 6);  // Número aleatorio de enemigos entre 3 y 6

for (var i = 0; i < number_of_enemies; i++) {
    // Posición en X aleatoria dentro de la pantalla
    var random_x = irandom_range(50, room_width - 50);
    
    // Posición en Y con un desplazamiento aleatorio o fijo (por ejemplo, yDefault - 64)
    var random_y = yDefault - irandom_range(0, 128);  // Ajustar para el desplazamiento en y

    // Crear el enemigo con poderes en una posición aleatoria
    instance_create_layer(random_x, random_y, "instances", o_enemy_pow);
}

// Configurar la alarma para la siguiente oleada o enemigos retrasados
alarm[1] = 180;
