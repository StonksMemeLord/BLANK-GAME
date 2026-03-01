if (type == 0)
{
    for (var i = 0; i < lins; i++)
    {
        for (var j = 0; j < cols; j++)
        {
            draw_sprite_ext(spr_transition_level, index, i * (size * 2), j * (size * 2), 2, 2, 0, c_black, 1)
        }
    }
    
    var _anim_spd = sprite_get_speed(spr_transition_level) / 60
    var _index_q = sprite_get_number(spr_transition_level)
    
    if (acondition == 0)
    {
        index += _anim_spd
        
        if (index > _index_q - 1)
        {
            acondition = 1
            
            ac_coll = ac_timer
            
            if (room_exists(destino))
            {
                room_goto(destino)
            }
        }
    }
    else if (acondition == 1)
    {
        ac_coll -= 1
        if (ac_coll <= 0)
        {
            index -= _anim_spd
            
            if (index <= 0)
            {
                instance_destroy()
            }
        }
    }
}

if (type == 1)
{
    var _dispw = display_get_gui_width()
    var _disph = display_get_gui_height()

    draw_sprite_ext(spr_transition_portal, 0, _dispw/2, _disph/2, scale, scale, angle, c_black, alpha)
    
    if (acondition == 0)
    {
        scale += 2
        angle += 15
        alpha += 0.2
        
        if (scale > 72)
        {
            acondition = 1
            
            ac_coll = ac_timer
            
            if (room_exists(destino))
            {
                room_goto(destino)
            }
        }
    }
    else if (acondition == 1)
    {
        ac_coll -= 1
        if (ac_coll <= 0)
        {
            scale -= 2
            angle -= 15
            alpha -= 0.2
            
            if (scale <= -0.1)
            {
                instance_destroy()
            }
        }
    }
}




