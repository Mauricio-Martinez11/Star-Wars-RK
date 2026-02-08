// Cambiar a Multi-Shot si el arma actual no es Multi
if (other.weapon != "multi")
{
    other.weapon = "multi";  // Cambia el arma a Multi-Shot
    other.powerLevel = 1;    // Reiniciar el nivel de poder al cambiar a Multi-Shot
}
else if (other.powerLevel < other.powerMax)
{
    // Si ya está usando Multi-Shot, incrementar el nivel de poder
    other.powerLevel += 1;
}


instance_destroy();
