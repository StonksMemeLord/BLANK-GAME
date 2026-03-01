var _dispw = display_get_gui_width()
var _disph = display_get_gui_height()

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)

var _scale = 3

if (init_menu)
{
    var _change = -keyboard_check_pressed(ord("W")) +keyboard_check_pressed(ord("S"))
    selected_button += _change
    
    if (_change != 0)
    {
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_button_change, 0, 0, 1, , _pitch)
    }
    
    if (selected_button > 1)
    {selected_button = 0}
    else if (selected_button < 0) 
    {selected_button = 1}
    
    if keyboard_check_pressed(vk_space)
    {
        buttons(selected_button)
        
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_button_select, 0, 0, 1, , _pitch)
    }
    
    for (var i = 0; i < array_length(menu_buttons); i++)
    {
        var _a = menu_buttons[i]
        
        var _anim_spd = sprite_get_speed(_a.sprite)
        
        _a.index += _anim_spd / 60
        
        var _xx = 32
        var _yy = _disph / 2 - 48 + (102 * i)
        
        if (selected_button == i)
        {
            _xx = 64
            
            draw_sprite_ext(_a.sprite, _a.index, _xx + 16, _yy + 12, 3, 3, 0, c_black, 0.75)
        }
        else
        {
            draw_sprite_ext(_a.sprite, _a.index, _xx + 8, _yy + 6, 3, 3, 0, c_black, 0.75)
        }
        
        draw_sprite_ext(_a.sprite, _a.index, _xx, _yy, 3, 3, 0, -1, 1)
    }
}

if (room == rm_maps)
{
    var _levels_q = array_length(global.levels.levels)
    
    if keyboard_check_pressed(ord("A"))
    {
        current_level -= 1
        
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_button_change, 0, 0, 1, , _pitch)
    }
    
    if keyboard_check_pressed(ord("D"))
    {
        if (current_level < _levels_q - 1 && global.levels.levels[current_level + 1].unlocked == true)
        {
            current_level += 1
            
            var _pitch = random_range(0.8, 1.2)
            audio_play_sound(snd_button_change, 0, 0, 1, , _pitch)
        }
    }
    
    if keyboard_check_pressed(vk_space)
    {
        trasition(0, global.levels.levels[current_level].room)
        
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_button_select, 0, 0, 1, , _pitch)
    }
    
    current_level = clamp(current_level, 0, _levels_q - 1)
    
    var _xq = 0
    var _yq = 0
    for (var i = 0; i < _levels_q; i++)
    {
        var _xx = 144 + ((32 * _scale) * _xq)
        var _yy = 128 + ((32 * _scale) * _yq)
        
        if (current_level == i)
        {
            _yy = (128 + ((32 * _scale) * _yq)) - 8
            
            _scale = 3.2
            
            shader_set(shd_white)
            draw_sprite_ext(spr_level, 0, _xx, _yy, _scale + 0.2, _scale + 0.2, 0, -1, 1)
            
            shader_reset()
        }
        
        var _index = (global.levels.levels[i].unlocked > 0) ? 0 : 1
        
        draw_sprite_ext(spr_level, _index, _xx, _yy, _scale, _scale, 0, -1, 1)
        
        _scale = 3
        
        draw_set_halign(fa_middle)
        draw_set_halign(fa_center)
        
        if (global.levels.levels[i].unlocked)
        {
            draw_text_colour(_xx, _yy - 16, i + 1, c_black, c_black, c_black, c_black, 1)
        }
        
        _xq++
        if (_xq > 10)
        {
            _yq++
            _xq = 0
        }
    }
}