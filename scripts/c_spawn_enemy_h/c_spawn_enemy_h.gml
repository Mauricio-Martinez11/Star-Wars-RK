
function c_spawn_enemy_h(argument0, argument1, argument2) // X, Height, enemy
{
	obj = instance_create_layer(argument0,yDefault,"instances",argument2);
	obj.targetHeight = argument1;
}
