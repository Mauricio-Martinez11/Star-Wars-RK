 // Crear al aliado si aún no existe
    if(!instance_exists(o_aliado)) {
        instance_create_layer(o_player.x + 50, o_player.y, "att", o_aliado_mini); // Crear el aliado a la izquierda del jugador
    }

    instance_destroy(); // Destruir el poder después de ser recogido
