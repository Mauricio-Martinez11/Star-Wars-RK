

// Reducir el HP del enemigo al recibir daño
hp -= other.dmg; // Aplicar daño según el disparo

// Verificar si el HP del enemigo ha llegado a 0 o menos
if (hp <= 0) 
{
    // Destruir al enemigo
    instance_destroy(); 
    
    // Incrementar el contador de kills en o_player
    with (o_player) 
    {
        kills += 1; // Aumentar el contador de kills del jugador
    }
}
