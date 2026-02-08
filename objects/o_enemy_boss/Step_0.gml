// Llama a la función heredada del evento
event_inherited();
 
switch (state) {
    case "enter":
        // Movimiento de entrada del jefe hasta su altura objetivo
        if (y < targetHeight) {
            y += vSpeed;
        } else {
            state = "fight";
        }
        break;
 
    case "fight":
        // Movimiento horizontal del jefe
        if (moveLeft) {
            x -= hSpeed;
            if (x < 64) moveLeft = 0; // Cambia de dirección al alcanzar el borde izquierdo
        } else {
            x += hSpeed;
            if (x > 416) moveLeft = 1; // Cambia de dirección al alcanzar el borde derecho
        }
 
        // Lógica de disparo del jefe
        if (canShoot) {
            switch (attack) {
                case "homming":
                    canShoot = 0;
                    alarm[0] = reloadSpeed; // Tiempo de recarga antes de poder disparar de nuevo
 
                    // Disparo homming en tres direcciones
                    instance_create_layer(x, y, "att", o_enemy_shot_hom);
 
                    obj = instance_create_layer(x, y, "att", o_enemy_shot_hom);
                    obj.direction += 15;
 
                    obj = instance_create_layer(x, y, "att", o_enemy_shot_hom);
                    obj.direction -= 15;
 
                    attack = "triple"; // Cambia al siguiente ataque
                    break;
 
                case "triple":
                    canShoot = 0;
                    alarm[0] = reloadSpeed;
 
                    // Disparo triple desde el jefe
                    instance_create_layer(x, y, "att", o_boss);
                    instance_create_layer(x + 50, y, "att", o_boss);
                    instance_create_layer(x - 50, y, "att", o_boss);
 
                    attack = "expand_ring"; // Cambia al ataque del anillo expansivo
                    break;
 
                case "expand_ring":
                    canShoot = 0;
                    alarm[0] = reloadSpeed; // Tiempo de recarga ajustado
 
                    // Crear el anillo expansivo
                    instance_create_layer(x, y, "att", o_boss_laser);
 
                    attack = "homming"; // Cambia al siguiente ataque
                    break;
            }
        }
        break;
}