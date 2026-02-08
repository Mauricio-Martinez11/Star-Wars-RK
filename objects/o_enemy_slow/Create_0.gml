// Variables del enemigo
hp = 40;
dmg = 15;
reloadSpeed = 180;  // Recarga de 3 segundos (180 frames)

vSpeed = 3; 
speedMax = 8;
accel = 0.1;


// Configuración inicial del comportamiento del enemigo
canShoot = 1;
alarm[0] = irandom(reloadSpeed);  // Cada enemigo disparará en un tiempo aleatorio al principio
state = "enter";  // Estado inicial
targetHeight = 300 + ystart;
fightTime = 360;
