
switch(state) {
    case "enter":
        if (y < targetHeight) {
            y += vSpeed;
        } else {
            state = "escape";
            vSpeed = 0; // Establece velocidad inicial más baja en escape
            escape_duration = escape_timer; // Inicia el temporizador de escape
        }
    break;
 
    case "escape":
        if (escape_duration > 0) {
            escape_duration -= 1; // Disminuye el temporizador de escape
 
            if (shooting_timer <= 0) {
                // Disparo en ráfaga
                for (var i = 0; i < burst_count; i++) {
                    var bullet = instance_create_layer(x, y, "att", o_shoot_boom);
                    bullet.speed = 3; // Ajusta la velocidad del proyectil
                }
 
                // Reiniciar el temporizador
                shooting_timer = shoot_interval;
            } else {
                shooting_timer -= 1; // Disminuir el temporizador
            }
        } else {
            // Una vez terminado el tiempo de escape, el enemigo escapa
            if (vSpeed < speedMax) {
                vSpeed += accel;
            }
            y += vSpeed;
 
            if (y > room_height + 64) {
                instance_destroy(); // Eliminar el enemigo cuando salga de la pantalla
            }
        }
    break;
}