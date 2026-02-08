/// @description Insert description here
// You can write your code in this editor

c_points();

// Create Event de o_wave3
waveTime = 900;
nextWave = o_wave4;
alarm[0] = waveTime;

// Acciones iniciales: Enemigos más rápidos y powerups
	c_spawn_spawner(x2,o_enemy_fast,15,p_path_1,15)

	c_spawn_spawner(x6,o_enemy_fast,15,p_path_2,15)
	
	c_spawn_enemy_h(x6,y1,o_enemy_slow);
	c_spawn_enemy_h(x2,y2,o_enemy_slow);
	
	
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

