draw_self();

// Verificar si o_player existe antes de acceder a sus variables
if (instance_exists(o_player)) 
{
    // Dibujar la barra de vida del jugador
    if (o_player.hp > 0) 
    {
        draw_set_color(make_color_rgb(255, 64, 64));  // Color rojo para la vida
        draw_rectangle(x + 37, y + 12, x + 37 + (o_player.hp * 140 / o_player.hpMax), y + 21, false);
    }

    // Mostrar el valor del contador en lugar del número de vidas
    draw_set_color(c_yellow);
    draw_text(x + 388, y + 8, "" + string(o_player.contador));

    // Mostrar el número de kills del jugador
    draw_set_color(c_white);
    draw_text(x + 450, y + 8, string(o_player.kills));

    // Mostrar el contador de kills con texto adicional si lo deseas
    draw_set_color(c_green);
    draw_text(x + 500, y + 8, "Kills: " + string(o_player.kills));
}
