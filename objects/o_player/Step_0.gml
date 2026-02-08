// Evento Step - Manejo de muertes y respawn
if (hp <= 0 && alive)
{
    visible = 0;
    alive = 0;
    contador += 1; // Incrementar el contador en lugar de las muertes
    
    // Si el contador llega a 3, cambiar al cuarto de "Game Over"
    if (contador >= 6)
    {
        room_goto(r_gameover); // Cambiar al cuarto de Game Over

    }
    else
    {
        // Si no ha alcanzado 3, hacer respawn
        alarm[2] = respawnTime;
        
        var obj = instance_create_layer(x, y, "att", o_boom);
        obj.image_xscale = 3;
        obj.image_yscale = 3;
        
        y += 400;
    }
}

if (alive)
{
    //Input ----------------------------

    // Movimiento horizontal
    if (keyboard_check(vk_right))
    {
        hSpeed += accel;
        if (hSpeed > speedMax) hSpeed = speedMax;
    }

    if (keyboard_check(vk_left))
    {
        hSpeed -= accel;
        if (hSpeed < -speedMax) hSpeed = -speedMax;
    }

    // Detener el movimiento horizontal si no se presiona ninguna tecla
    if (!keyboard_check(vk_right) && !keyboard_check(vk_left)) hSpeed = 0;
    if (keyboard_check(vk_right) && keyboard_check(vk_left)) hSpeed = 0;

    // Movimiento vertical
    if (keyboard_check(vk_down))
    {
        vSpeed += accel;
        if (vSpeed > speedMax) vSpeed = speedMax;
    }

    if (keyboard_check(vk_up))
    {
        vSpeed -= accel;
        if (vSpeed < -speedMax) vSpeed = -speedMax;
    }

    // Detener el movimiento vertical si no se presiona ninguna tecla
    if (!keyboard_check(vk_down) && !keyboard_check(vk_up)) vSpeed = 0;
    if (keyboard_check(vk_down) && keyboard_check(vk_up)) vSpeed = 0;

    // Aplicar el movimiento
    x += hSpeed;
    y += vSpeed;

    // Mantener al jugador dentro de los límites del cuarto
    if (x > room_width) x = room_width;
    if (x < 0) x = 0;

    if (y < room_height / 2) y = room_height / 2;
    if (y > room_height) y = room_height;

    // Weapons ----------------------------
    if (keyboard_check(vk_control) && canShoot)
    {
        switch (weapon)
        {
            case "standard":
                c_weapon_standard(powerLevel);
                break;
        
            case "multi":
                c_weapon_multi(powerLevel);
                break;
        }

        // El aliado dispara también
        if (instance_exists(o_aliado))
        {
            with (o_aliado)
            {
                c_weapon_standard(powerLevel);
            }
        }
		
		// El aliado mini también dispara
        if (instance_exists(o_aliado_mini))
        {
            with (o_aliado_mini)
            {
                c_weapon_standard(powerLevel);
            }
        }
		
        // Sonido del disparo (piu)
        if (!audio_is_playing(disparo1))
        {
            audio_play_sound(disparo1, 10, false);
        }

        // Desactivar disparo hasta que se recargue
        canShoot = false;
        alarm[0] = reloadSpeed;
    }
    
    // Lógica del segundo sonido si se mantiene presionado (piu2)
    if (keyboard_check(vk_control))
    {
        shooting_timer += 1;
        if (shooting_timer > 30 && !audio_is_playing(piu2))
        {
            audio_play_sound(piu2, 10, true); // Reproduce el segundo audio (piu2)
        }
    }
    else
    {
        shooting_timer = 0; // Restablecer el temporizador
        audio_stop_sound(piu2); // Detener el segundo sonido cuando se suelta
    }

    // Invocar aliados si hay suficientes kills
    if (kills >= 15 && keyboard_check_pressed(vk_space))
    {
        var NUM_ALIADOS = 3; // Número de naves aliadas 
        var PATH_VELOCIDAD = 3; // Velocidad del path
        var TIEMPO_DISPARO = 120; // Tiempo entre disparos 

        // Invocar las naves aliadas de la oleada
        for (var i = 0; i < NUM_ALIADOS; i++)
        {
            var ally = instance_create_layer(x + i * 50, room_height + 64, "att", o_aliado_oleada);
            
            if (ally != noone)
            {
                with (ally)
                {
                    path_start(p_oleada, PATH_VELOCIDAD, path_action_stop, false);
                    alarm[0] = TIEMPO_DISPARO; 
                }    
            }
        }
        kills = 0;
    }
}