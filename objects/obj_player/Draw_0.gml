var _wallr = place_meeting(x + 1, y, obj_colisao)
var _walll = place_meeting(x - 1, y, obj_colisao)

if ((_wallr || _walll) && !ground)
{
    shadow_alpha = 0.75
    
    draw_sprite_ext(sprite_index, image_index, x - (2 * xscale_dir), y + 2, xscale * xscale_dir, yscale, angle, c_black, shadow_alpha)
}
else
{
	draw_sprite_ext(sprite_index, image_index, x, y, xscale * xscale_dir, -yscale * 0.2, angle, c_black, shadow_alpha)
}

draw_sprite_ext(sprite_index, image_index, x, y, xscale * xscale_dir, yscale, angle, image_blend, image_alpha)

xscale = lerp(xscale, 1, scale_diff)
yscale = lerp(yscale, 1, scale_diff)