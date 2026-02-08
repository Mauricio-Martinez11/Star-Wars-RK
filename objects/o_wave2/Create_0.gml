
	c_points();

	//control ----------------------

	waveTime = 900;
	nextWave = o_wave3;

	alarm[0] = waveTime;

	//ACTIONS c----------------------


	//oleada inicial de powerups

	c_spawn_spawner(x2,o_enemy_fast,15,p_path_1,25)
	c_spawn_enemy_h(x1,y3,o_enemy_slow);
	c_spawn_enemy_h(x4,y1,o_enemy_bom);
	c_spawn_spawner(x6,o_enemy_fast,20,p_path_2,20)
	
	
	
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




