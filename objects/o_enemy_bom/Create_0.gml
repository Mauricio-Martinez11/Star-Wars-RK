hp = 50;
dmg = 15;
reloadSpeed = 120;  // Recarga cada 2 segundos
vSpeed = 4;
speedMax = 8;
accel = 0.1;
 
canShoot = 1;  // Permitir disparar al inicio
state = "enter";  // Estado inicial
targetHeight = 300 + ystart;
fightTime = 360;  // Inicializar fightTime con un valor
 
// En el Create Event del enemigo
shooting_timer = 0; // Temporizador para controlar el disparo
shoot_interval = 10; // Intervalo de tiempo entre ráfagas
burst_count = 3; // Número de disparos en la ráfaga
 
 
escape_timer = 60; // Tiempo en frames que el enemigo permanecerá en "escape"
escape_duration = 0; // Contador para la duración del estado "escape"