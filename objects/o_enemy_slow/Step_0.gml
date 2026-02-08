// Estado del comportamiento del enemigo
switch(state)
{
    case "enter":
        // Mover hacia abajo hasta llegar a la posición objetivo
        if (y < targetHeight) {
            y += vSpeed;  // Usar vSpeed para el movimiento vertical
        } else {
            // Una vez que alcanzan la posición, cambian al estado "fight"
            state = "fight";
            alarm[1] = fightTime;
            hSpeed = 3;  // Usar hSpeed para la velocidad horizontal en el estado "fight"
        }
    break;

    case "fight":
        // Movimiento de izquierda a derecha con mayor velocidad
        x += hSpeed;  // Mover horizontalmente usando hSpeed

        // Cambiar de dirección si llega al borde de la pantalla
        if (x > room_width - sprite_width || x < 0) {
            hSpeed = -hSpeed;  // Invertir la dirección de hSpeed
        }

        // Comportamiento de disparo
        if (canShoot) {  // Solo disparar si se puede
            canShoot = 0;
            alarm[0] = reloadSpeed;  // Establecer tiempo de recarga

            // Disparar 3 balas en diferentes ángulos
            var bala1 = instance_create_layer(x, y, "att", o_shot_bom);  // Usar el objeto de disparo
            bala1.direction = 270;  // Disparo hacia abajo
            bala1.vSpeed = 7;  // Velocidad de la bala
            bala1.dmg = 10;  // Daño de la bala

            var bala2 = instance_create_layer(x, y, "att", o_shot_bom);  // Usar el objeto de disparo
            bala2.direction = 250;  // Disparo en ángulo izquierdo
            bala2.vSpeed = 7;  // Velocidad
            bala2.dmg = 10;  // Daño

            var bala3 = instance_create_layer(x, y, "att", o_shot_bom);  // Usar el objeto de disparo
            bala3.direction = 290;  // Disparo en ángulo derecho
            bala3.vSpeed = 7;
            bala3.dmg = 10;
        }
    break;

    case "escape":
        // Movimiento de escape hacia abajo usando vSpeed
        if (vSpeed < speedMax) {
            vSpeed += accel;
        }
        y += vSpeed;

        // Destruir si sale de la pantalla
        if (y > room_height + 64) {
            instance_destroy();
        }
    break;
}
