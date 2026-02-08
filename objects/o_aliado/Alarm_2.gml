hp = hpMax;

x = o_player.x - 60; // Reaparece a la izquierda del jugador
y = o_player.y - 20;

visible = 1;
alive = 1;
powerLevel = 1;

invi = 1;
alarm[1] = invi_time * 3;

instance_create_layer(x, y, "att", o_respawn);
