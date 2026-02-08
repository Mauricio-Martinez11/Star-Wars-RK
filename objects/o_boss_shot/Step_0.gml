// Código en el evento Step del jefe
if (can_shoot) {
    var shot = instance_create_layer(x, y, "Instances", obj_boss_shot);
    shot.direction = 270; // Dirección hacia abajo
    shot.speed = 6; // Velocidad del disparo
    can_shoot = false; // Desactiva el disparo temporalmente
    alarm[0] = 60; // Tiempo de recarga (60 frames)
}
