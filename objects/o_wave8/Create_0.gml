/// @description Insert description here
// You can write your code in this editor

c_points();

// Create Event de o_wave3
waveTime = 200;
nextWave = o_wave9;
alarm[0] = waveTime;

// Acciones iniciales: Enemigos más rápidos y powerups
		c_spawn_spawner(x4,o_enemy_fast,10,p_path_2,20)
	

	
instance_create_layer(x4, yDefault, "instances", o_enemy_pow);
instance_create_layer(x2, yDefault, "instances", o_enemy_pow);
instance_create_layer(x1, yDefault, "instances", o_enemy_pow);
instance_create_layer(x6, yDefault, "instances", o_enemy_pow);

