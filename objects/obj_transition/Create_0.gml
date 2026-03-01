type = 0

condition = 0
acondition = 0

ac_timer = 15
ac_coll = ac_timer

size = 0
lins = 0
cols = 0

index = 0

destino = 0

scale = 0
angle = 0
alpha = 0


switch (type)
{
	case 0:
        size = sprite_get_width(spr_transition_level)
        
        lins = ceil(room_width / size * 2)
        cols = ceil(room_height / size * 2)
    break
}