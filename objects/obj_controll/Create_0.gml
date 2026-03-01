randomize()

camw = 640
camh = 360

cam_target = -1

camx = cam_target.x - camw / 2
camy = cam_target.y - camh / 2

menu_buttons = [
    {sprite: spr_button_play, index:0},
    {sprite: spr_button_quit, index:1}
]

init_menu = 1
selected_button = 0

current_level = 0

music = audio_play_sound(snd_game, 1, true, 0.5)