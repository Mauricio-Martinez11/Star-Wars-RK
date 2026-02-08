//status---------------------------

if(hp <= 0 and alive)
{
	visible = 0;
	alive = 0;
	deaths += 1;
	
	alarm[2] = respawnTime;
	
	obj = instance_create_layer(x, y, "att", o_boom);
	obj.image_xscale = 3;
	obj.image_yscale = 3;
	
	y += 400;
}

if(alive)
{

    if (instance_exists(o_player)) {
        x = o_player.x - 50; 
        y = o_player.y + 5;
    }
    

}

