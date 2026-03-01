function add_collision()
{
    if (place_meeting(x + hveloc, y, obj_colisao))
    {
        while !place_meeting(x + sign(hveloc), y, obj_colisao)
        {
            x += sign(hveloc)
        }
        hveloc = 0
    }
    
    x += hveloc
    
    if (place_meeting(x, y + vveloc, obj_colisao))
    {
        while !place_meeting(x, y + sign(vveloc), obj_colisao)
        {
            y += sign(vveloc)
        }
        vveloc = 0
    }
    
    round(y)
    
    y += vveloc
}

function add_gravity()
{
    if !place_meeting(x, y + 1, obj_colisao)
    {
        vveloc += GRAVITY
    }
}

function animation_end()
{
    var _sprite = sprite_index
    var _image = image_index

    if (argument_count > 0) _sprite = argument[0]
    if (argument_count > 1) _image = argument[1]

    var _type = sprite_get_speed_type(sprite_index)
    var _spd = sprite_get_speed(sprite_index) * image_speed

    if (_type == spritespeed_framespersecond)
    _spd = _spd/room_speed

    if (argument_count > 2) _spd = argument[2]
    return _image + _spd >= sprite_get_number(_sprite)
}

function change_sprite(_sprite = sprite_index)
{
    if (sprite_index != _sprite)
    {
        sprite_index = _sprite
        image_index = 0
    }
}

function buttons(_id)
{
    switch (_id)
    {
    	case 0:
            trasition(0, rm_maps)
        break
        case 1:
            game_end()
        break
    }
}

function create_part(_x = x, _y = y, _xscale = 1, _yscale = 1, _angle = 0, _sprite = -1, _depth = depth)
{
    var _part = instance_create_layer(_x, _y, "Instances", obj_part)
    _part.image_xscale = _xscale
    _part.image_yscale = _yscale
    _part.image_angle  = _angle
    _part.sprite_index = _sprite
    _part.depth        = _depth
}

function trasition(_type = 0, _destino = rm_maps)
{
    if (!instance_exists(obj_transition))
    {
        var _transition = instance_create_depth(0, 0, -9, obj_transition)
        _transition.type = _type
        _transition.destino = _destino
    }
}

