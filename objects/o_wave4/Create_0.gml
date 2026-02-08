/// @description Insert description here
// You can write your code in this editor

c_points();

// Create Event de o_wave3
waveTime = 800;
nextWave = o_wave5;
alarm[0] = waveTime;

// Acciones iniciales: Enemigos más rápidos y powerups

		c_spawn_enemy_h(x6,y1,o_enemy_slow);
		c_spawn_enemy_h(x5,y3,o_enemy_slow);
		c_spawn_enemy_h(x3,y2,o_enemy_slow);
		c_spawn_enemy_h(x1,y4,o_enemy_slow);
	
instance_create_layer(x4, yDefault, "instances", o_enemy_pow);
instance_create_layer(x2, yDefault, "instances", o_enemy_pow);
instance_create_layer(x1, yDefault, "instances", o_enemy_pow);
instance_create_layer(x6, yDefault, "instances", o_enemy_pow);

