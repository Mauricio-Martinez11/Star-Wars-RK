// Evento Step del láser

// Mantener el láser en la posición del enemigo
if (instance_exists(mi_enemigo)) {
    x = mi_enemigo.x;  // Mantener el láser en la misma posición x que el enemigo
    y = mi_enemigo.y;  // Mantener el láser en la misma posición y

    // Verificar si el láser está impactando al jugador
    if (place_meeting(x, y + sprite_height, o_player)) {
        with (o_player) {
            hp -= dmg;  // Hacer daño al jugador
        }
    }
} else {
    // Si el enemigo desaparece, destruir el láser
    instance_destroy();
}
