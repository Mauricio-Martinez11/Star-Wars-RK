// Evento Create - Inicialización de variables del jugador
shooting_timer = 0;

//stats ----------------------------

hpMax = 30;
contador = 0;  // Inicializar el contador
hp = hpMax;
invi_time = 30;

respawnTime = 150;

//control --------------------------

invi = 0;
alive = 1;

deaths = 0;
kills = 0;

//movimiento -----------------------

hSpeed = 0;
vSpeed = 0;
speedMax = 6;

accel = 1;

//weapons ---------------------------

canShoot = 1;
reloadSpeed = 15;

weapon = "standard"; // standard, multi
powerLevel = 1;
powerMax = 3;