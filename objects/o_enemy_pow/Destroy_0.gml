// Crear la explosión al destruir el enemigo
instance_create_layer(x, y, "att", o_boom);


// Seleccionar un powerup aleatorio de entre varios (reemplaza con tus powerups reales)
var powerup = choose(o_pow_shield, o_pow_aliado, o_pow_level, o_pow_multi, o_pow_mini_aliado, o_pow_vida);
// Crear el powerup en la posición del enemigo destruido
instance_create_layer(x, y, "powerups", powerup);


