if (instance_exists(obj_player))
{
    cam_target = instance_find(obj_player, 0)
}

if (cam_target != noone && instance_exists(cam_target))
{
    camx = lerp(camx, cam_target.x - camw / 2, 0.2)
    camy = lerp(camy, cam_target.y - camh / 2, 0.2)
    
    camx = clamp(camx, 0, room_width - camw)
    camy = clamp(camy, 0, room_height - camh)

    camera_set_view_pos(view_camera[0], camx, camy)
}

if (room != rm_menu && room != rm_maps)
{
    if keyboard_check_pressed(ord("R"))
    {
        trasition(0, room)
    }
    
    if keyboard_check_pressed(vk_escape)
    {
        trasition(0, rm_maps)
    }
}

if (room == rm_maps)
{
    if keyboard_check_pressed(vk_escape)
    {
        trasition(0, rm_menu)
    }
}

if (room == rm_menu)
{init_menu = 1}
else {init_menu = 0}
