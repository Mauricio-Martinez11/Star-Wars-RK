if(!invi)
{
	invi = 1;
	alarm[1] = invi_time;
	hp -= other.dmg;
	
	// Si el hp llega a 0, el aliado muere
	if(hp <= 0) {
	    instance_destroy();
	}
}
