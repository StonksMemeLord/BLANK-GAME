hveloc = 0
vveloc = 0
veloc  = 1.2

dir = 0

target = obj_player

attack_timer = 60
attack_cooldown = attack_timer

dash_cooldown = 30

check_radius = 256
chasing = 0

xscale     = 1
xscale_dir = 1

yscale     = 1
angle      = 0

scale_diff = 0.4

eye_index = 0

change_sprite(spr_monster_appearing)

monster_appear = function()
{
    if (sprite_index == spr_monster_appearing)
    {
        if (animation_end())
        {
            change_sprite(spr_monster)
            
            state = monster_chase
        }
    }
}

monster_chase = function()
{
    eye_index = 0
    
    if (distance_to_object(target) <= check_radius)
    {
        chasing = 1
    }
    
    if (instance_exists(target) && chasing)
    {
        dir = point_direction(x, y, target.x, target.y)
        
        xscale_dir = (target.x > x) ? 1 : -1
        
        hveloc = lengthdir_x(veloc, dir)
        vveloc = lengthdir_y(veloc, dir)
        
        x += hveloc
        y += vveloc
        
        attack_cooldown -= 1
        if (attack_cooldown <= 0)
        {
            state = monster_charge
            
            attack_cooldown = 30
        }
    }
}

monster_charge = function()
{
    if (instance_exists(target))
    {
        eye_index = 1
        
        dir = point_direction(x, y, target.x, target.y)
        
        xscale_dir = (target.x > x) ? 1 : -1
        
        attack_cooldown -= 1
        if (attack_cooldown <= 0)
        {
            state = monster_dash
            
            attack_cooldown = 30
            dash_cooldown   = 30
        }
    }
}

monster_dash = function()
{
    eye_index = 2
    
    hveloc = lengthdir_x(veloc*4, dir)
    vveloc = lengthdir_y(veloc*4, dir)
    
    x += hveloc
    y += vveloc
    
    dash_cooldown -= 1
    if (dash_cooldown <= 0)
    {
        state = monster_chase
    }
}

state = monster_appear