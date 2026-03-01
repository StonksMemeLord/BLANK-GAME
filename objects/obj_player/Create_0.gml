randomize()

hveloc = 0
vveloc = 0

veloc     = 0
max_veloc = 4

acceleration = 0.3

movex = 0

jump_veloc = 8
coyote_cooldown = 10

xscale     = 1
xscale_dir = 1

yscale = 1
angle  = 0

scale_diff = 0.4

shadow_alpha = 0.75

run_part_timer  = 0
wall_part_timer = 0

anim_list = [spr_player_idle]
current_anim = 0

ground = 1

inputs = function()
{
    right = keyboard_check(ord("D"))
    left  = keyboard_check(ord("A"))
    jump  = keyboard_check_pressed(vk_space)
    jumpr = !keyboard_check(vk_space)
    run   = keyboard_check(vk_shift)
    runr   = keyboard_check_pressed(vk_shift)
}

animations = function()
{
    if (movex != 0)
    {
        xscale_dir = (movex > 0) ? 1 : -1
    }
    
    if (ground)
    {
        if (round(hveloc) != 0)
        {
            if (run)
            {
                anim_list = [spr_player_run]
            
                change_sprite(anim_list[current_anim])
            }
            else
            {
                anim_list = [spr_player_walk]
            
                change_sprite(anim_list[current_anim])
            }
        }
        
        if (movex == 0)
        {
       	    anim_list = [spr_player_idle]
                   
            change_sprite(anim_list[current_anim])
        }
    }
    else if (!ground)
    {
        if (vveloc < 0)
        {
            anim_list = [spr_player_up]
                    
            change_sprite(anim_list[current_anim])
        }
        else if (vveloc > 0)
        {
            anim_list = [spr_player_down]
                    
            change_sprite(anim_list[current_anim])
        }
        
        var _wallr = place_meeting(x + 1, y, obj_colisao)
        var _walll = place_meeting(x - 1, y, obj_colisao)
        
        if (_wallr || _walll)
        {
            anim_list = [spr_player_wall]
                    
            change_sprite(anim_list[current_anim])
            
            xscale_dir = (_walll - _wallr)
        }
    }
}

player_move = function()
{
    if (instance_exists(obj_transition))
    {
        image_speed = 0
        
        exit
    }
    
    inputs()
    
    movex = -left +right
    
    if (run)
    {
        image_speed = 1.2
        
        max_veloc = 6
    }
    else
    {
        image_speed = 1
        
        max_veloc = 3
    }
    
    if (runr && ground && round(hveloc) != 0)
    {
        var _pitch = random_range(1, 1.4)
        audio_play_sound(snd_run, 0, false, 1, , _pitch)
        
        create_part(x, y, xscale_dir, 1, 0, spr_run_part)
    }
    
    if (run && ground && round(hveloc) != 0 && run_part_timer <= 0)
    {
        run_part_timer = 10
        
        create_part(x, y, xscale_dir, 1, 0, spr_run_constant_part)
    }
    
    if (movex != 0)
    {
        veloc = lerp(veloc, max_veloc * movex, acceleration)
    }
    else
    {
    	veloc = lerp(veloc, 0, 0.2)
    }
    
    hveloc = veloc
    
    if place_meeting(x, y + 1, obj_colisao)
    {
        shadow_alpha = lerp(shadow_alpha, 0.75, 0.2)
        
        coyote_cooldown = 10
        
        if (!ground)
        {
            var _pitch = random_range(1, 1.4)
            audio_play_sound(snd_fall, 0, false, 0.5, , _pitch)
            
            xscale += 0.4
            yscale -= 0.4
            
            create_part(x, y, 1, 1, 0, spr_fall_part, depth - 1)
        }
        
        ground = 1
    }
    else
    {
        shadow_alpha = lerp(shadow_alpha, 0, 0.4)
        
    	coyote_cooldown -= 1
        
        ground = 0
        
        var _wallr = place_meeting(x + 1, y, obj_colisao)
        var _walll = place_meeting(x - 1, y, obj_colisao)
        
        if ((_wallr || _walll) && !ground)
        {
            if (vveloc > 1 && wall_part_timer <= 0)
            {
                wall_part_timer = 8
                
                create_part(x - (8 * xscale_dir), y - 32, xscale_dir, 1, 0, spr_wall_part, depth - 1)
            }
                
            shadow_alpha = lerp(shadow_alpha, 0.75, 0.2)
            
            vveloc = clamp(vveloc, -jump_veloc, 3)
            
            if (jump)
            {
                var _pitch = random_range(0.8, 1.2)
                audio_play_sound(snd_jump, 0, false, 0.25, , _pitch)
                
                create_part(x, y - 8, xscale_dir, 1, 0, spr_walljump_part, depth - 1)
                
                veloc = 0
                
                veloc = (_walll - _wallr) * 8
                
                vveloc = -jump_veloc
                hveloc = veloc + (veloc * 0.2)
                
                coyote_cooldown = 0
                
                xscale -= 0.4
                yscale += 0.2
            }
        }
    }
    
    if (jump && coyote_cooldown > 0)
    {
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_jump, 0, false, 0.25, , _pitch)
        
        create_part(x, y, 1, 1, 0, spr_jump_part, depth - 1)
        
        vveloc = -jump_veloc
        
        coyote_cooldown = 0
        
        xscale -= 0.4
        yscale += 0.2
    }
    
    if (jumpr && vveloc < 0)
    {
        vveloc = max(vveloc, -jump_veloc / jump_veloc)
    }
    
    run_part_timer -= 1
    wall_part_timer -= 1
    
    var _hazards = [obj_spike, obj_ball_spike, obj_ball_spike2, obj_monster, obj_big_saw, obj_small_saw, obj_deadzone]
    var _coll_hazard = instance_place(x, y, _hazards)
    if (_coll_hazard)
    {
        var _shake = instance_create_depth(0, 0, depth, obj_shake)
        
        var _pitch = random_range(0.8, 1.2)
        audio_play_sound(snd_death, 0, false, 1, , _pitch)
        
        var _ox = _coll_hazard.x
        var _oy = _coll_hazard.y
        
        var _dir = point_direction(x, y, _ox, _oy)
        
        var _forca = 4
        
        hveloc = lengthdir_x(-_forca, _dir)
        vveloc = lengthdir_y(-_forca, _dir)
            
        change_sprite(spr_player_dead)
        shadow_alpha = 0
        
        state = player_dead
    }
    
    add_gravity()
    add_collision()
    
    animations()
}

player_dead = function()
{
    change_sprite(spr_player_dead)
    
    trasition(0, room)
    
    x += hveloc
    y += vveloc
    
    vveloc += GRAVITY
}

depth = -1

state = player_move