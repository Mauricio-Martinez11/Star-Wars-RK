
function c_spawn_spawner(argument0, argument1, argument2, argument3, argument4) // X, enemy, number, path, time
{
	obj = instance_create_layer(argument0,yDefault,"instances",o_spawner_path);
	obj.enemy = argument1;
	obj.number = argument2;
	obj.path = argument3;
	obj.spawnTime = argument4;
}
