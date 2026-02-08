// Si el jugador tiene menos vida que su máximo, restaurar su vida completa
if (other.hp < other.hpMax)
{
    other.hp = other.hpMax;  // Restaurar la vida del jugador al máximo
}

// Destruir el power-up una vez recogido
instance_destroy();
