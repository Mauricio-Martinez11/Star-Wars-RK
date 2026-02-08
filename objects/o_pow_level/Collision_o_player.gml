// Cambiar a Standard-Shot si el arma actual no es Standard
if (other.weapon != "standard")
{
    other.weapon = "standard";  // Cambia el arma a Standard-Shot
    other.powerLevel = 1;       // Reiniciar el nivel de poder al cambiar a Standard-Shot
}
else if (other.powerLevel < other.powerMax)
{
    // Si ya está usando Standard-Shot, incrementar el nivel de poder
    other.powerLevel += 1;
}


instance_destroy();
