function c_weapon_standard(powerLevel)
{
    switch(powerLevel) 
    {
        case 1:
            // Crear bala de nivel 1
            instance_create_layer(x, y, "att", o_shot_standard);
        break;
        
        case 2:
            // Crear bala de nivel 2
            instance_create_layer(x, y, "att", o_shot_standard_2);
        break;
        
        case 3:
            // Crear bala de nivel 3
            instance_create_layer(x, y, "att", o_shot_standard_3);
        break;
        
        default:
            // Nivel de arma no definido, por seguridad
            instance_create_layer(x, y, "att", o_shot_standard);
        break;
    }
}
