if (instance_exists(obj_transition))
{
    image_speed = 0
}
else
{
	image_speed = 1
}

if (sprite_index == spr_ball_spike_appear2 && animation_end())
{
    var _pitch = random_range(2, 3)
    audio_play_sound(snd_spike, 0, false, 1, , _pitch)
    
    change_sprite(spr_ball_spike2)
}