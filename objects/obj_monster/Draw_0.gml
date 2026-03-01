draw_sprite_ext(sprite_index, image_index, x, y, xscale * xscale_dir, yscale, angle, image_blend, image_alpha)

xscale = lerp(xscale, 1, scale_diff)
yscale = lerp(yscale, 1, scale_diff)

var _xx = x + lengthdir_x(8, dir)
var _yy = y + lengthdir_y(8, dir)

draw_sprite_ext(spr_monster_eye, eye_index, _xx, _yy, 1, 1, 0, -1, 1)