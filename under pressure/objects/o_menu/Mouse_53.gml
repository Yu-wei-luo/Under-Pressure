var mx = device_mouse_x_to_gui(0)
var my = device_mouse_y_to_gui(0)

var textHeight = string_height("ABC")

if cooldown == 0 && point_in_rectangle( mx, my, display_get_gui_width()/2 - 100, display_get_gui_height()/5*3-textHeight, display_get_gui_width()/2 + 100, display_get_gui_height()/5*3+textHeight ) { 
	audio_play_sound( snd_select, 0, false )
	room_goto( rm_main )
}

if point_in_rectangle( mx, my, display_get_gui_width()/2 - 100, display_get_gui_height()/10*7-textHeight, display_get_gui_width()/2 + 100, display_get_gui_height()/10*7+textHeight ) { 
	game_end()
}
