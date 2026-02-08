/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 2ABA6010
/// @DnDArgument : "code" "$(13_10)if (instance_exists(o_player)) $(13_10){$(13_10)    if (o_player.contador >= 6)$(13_10)    {$(13_10)        room_goto(r_gameover); // Cambiar al cuarto de "Game Over"$(13_10)    }$(13_10)}$(13_10)$(13_10)// Lógica para cuando el jugador gana$(13_10)if (keyboard_check_pressed(vk_escape) && room == r_end)$(13_10){$(13_10)    game_end(); // Finalizar el juego cuando se gana$(13_10)}$(13_10)$(13_10)// Cambiar a la siguiente sala si no es la sala final$(13_10)if (keyboard_check_pressed(vk_anykey) && room != r_end and keyboard_check_pressed(vk_anykey) && room != r_gameover )$(13_10){$(13_10)    room_goto_next(); // Ir al siguiente cuarto$(13_10)}$(13_10)"

if (instance_exists(o_player)) 
{
    if (o_player.contador >= 6)
    {
        room_goto(r_gameover); // Cambiar al cuarto de "Game Over"
    }
}

// Lógica para cuando el jugador gana
if (keyboard_check_pressed(vk_escape) && room == r_end)
{
    game_end(); // Finalizar el juego cuando se gana
}

// Cambiar a la siguiente sala si no es la sala final
if (keyboard_check_pressed(vk_anykey) && room != r_end and keyboard_check_pressed(vk_anykey) && room != r_gameover )
{
    room_goto_next(); // Ir al siguiente cuarto
}