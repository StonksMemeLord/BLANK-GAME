switch (type)
{
	case 0:
        change_sprite(spr_dimension_portal)
        
    break 
    case 1:
        change_sprite(spr_dimension_portal_1)
        
    break
}

if (instance_exists(obj_player))
{
    if (place_meeting(x, y, obj_player))
    {
        if (!audio_is_playing(snd_portal))
        {
            audio_play_sound(snd_portal, 0, false, 0.5, , 1)
        }
        
        trasition(1, room_next(room))
    }
}