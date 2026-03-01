timer -= 1
if (timer <= 0)
{
    view_set_xport(view_current, 0)
    view_set_yport(view_current, 0)
    
	instance_destroy()
}

var _forcex = random_range(-strenght, strenght)
var _forcey = random_range(-strenght, strenght)

strenght = lerp(strenght, 0, strenght_scaler)
    
view_set_xport(view_current, _forcex)
view_set_yport(view_current, _forcey)


