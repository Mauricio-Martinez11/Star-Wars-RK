/// @description Insert description here
// You can write your code in this editor

c_points();

// Create Event de o_wave3
waveTime = 800;
nextWave = o_wave7;
alarm[0] = waveTime;

// Acciones iniciales: Enemigos más rápidos y powerups
	c_spawn_spawner(x2,o_enemy_fast,10,p_path_1,15)
	c_spawn_enemy_h(x1,y1,o_enemy_bom);
	c_spawn_enemy_h(x4,y2,o_enemy_bom);
	c_spawn_enemy_h(x7,y1,o_enemy_bom);
	c_spawn_spawner(x6,o_enemy_fast,10,p_path_2,15)

	
instance_create_layer(x4, yDefault, "instances", o_enemy_pow);
instance_create_layer(x2, yDefault, "instances", o_enemy_pow);
instance_create_layer(x1, yDefault, "instances", o_enemy_pow);
instance_create_layer(x6, yDefault, "instances", o_enemy_pow);

