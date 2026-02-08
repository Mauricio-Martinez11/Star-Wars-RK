
//Weapon Standard B-----------------------------------

function c_weapon_multi(argument0)
{
	
	// Weapon level ---------------
	
	canShoot = 0;
	alarm[0] = reloadSpeed * 1.15;
	
	switch(argument0)
	{
		case 1:
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 85;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 95;
		break;
		
		case 2:
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 55;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 90;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 125;
		break;
		
		case 3:
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 15;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 55;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 90;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 125;
			obj = instance_create_layer(x,y,"att",o_shot_multi);
			obj.direction = 165;
		break;
	}
}
