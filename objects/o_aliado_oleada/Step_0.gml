// Verificar si está vivo
if (hp <= 0 && alive)
{
    visible = 0;
    alive = 0;
    deaths += 1;

    alarm[2] = respawnTime;

    var obj = instance_create_layer(x, y, "att", o_boom); // Crear explosión
    obj.image_xscale = 3;
    obj.image_yscale = 3;

    y += 400;
}

// Si está vivo, sigue su path y dispara
if (alive)
{
    // Solo si el objeto es o_aliado_oleada, sigue el path
    if (object_index == o_aliado_oleada) 
    {
        // Si no tiene un path asignado, lo asignamos
        if (path_index == -1) 
        {
            path_start(p_oleada, 4, path_action_stop, false); // Iniciar el path p_oleada
        }

        // Disparo cada 2 segundos
        if (canShoot)
        {
            c_weapon_standard(1); // Dispara con el arma estándar
            canShoot = 0;
            alarm[0] = reloadSpeed; // Configurar el tiempo de recarga (2 segundos)
        }
    }
}
