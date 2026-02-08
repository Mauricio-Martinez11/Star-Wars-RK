/// @description Respawn

hp = hpMax;

x = 240;
y = 560;

visible = 1;
alive = 1;
powerLevel = 1;

invi = 1;
alarm[1] = invi_time * 3;

instance_create_layer(x,y,"att",o_respawn);