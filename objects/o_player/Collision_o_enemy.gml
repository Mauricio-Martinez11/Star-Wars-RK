if (!invi)
{
	invi = 1;
	alarm[1] = invi_time;
	hp -= other.dmg; // Reducir vida del jugador

    if (other == o_enemy_fast || other == o_enemy_slow) 
    {
        instance_destroy(other); // Destruir al enemigo
        kills += 1; // Incrementar el contador de kills del jugador
    }
}
