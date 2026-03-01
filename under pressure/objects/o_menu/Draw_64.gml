draw_set_font(fnt_large)
draw_set_halign(fa_center)
draw_set_valign(fa_top)

draw_set_color( c_black )
draw_set_alpha( 0.3 )

draw_rectangle( 0, 0, display_get_gui_width(), display_get_gui_height(), false )

draw_set_colour( c_white )
draw_set_alpha( 1 )
draw_set_halign(fa_center)

draw_text(display_get_gui_width()/2, display_get_gui_height()/5, "Under Pressure")
draw_text(display_get_gui_width()/2, display_get_gui_height()/10*7, "Quit")
if room == rm_menu {
	if cooldown == 0 {
		draw_text(display_get_gui_width()/2, display_get_gui_height()/5*3, "Start")
	} else {
		draw_text(display_get_gui_width()/2, display_get_gui_height()/5*3, "Read Tutorial Below: (" + string( cooldown ) + ")" )
	}
	
	draw_set_font( fnt_small )
	draw_text(display_get_gui_width()/2, display_get_gui_height()/8*7, "Controls: W, S - Movement; A, D - Steering")
	draw_text(display_get_gui_width()/2, display_get_gui_height()/10*9, "The goal of the game is to raise enough money ($) before you run out of oxygen (O2) so that you can afford to attend a programming school.")
	draw_text(display_get_gui_width()/2, display_get_gui_height()/40*37, "Fishes give $, oxygen tanks give O2. There are chests that give treasure, though beware those who imitate greed's victim. Some fishes bite back.")
	draw_text(display_get_gui_width()/2, display_get_gui_height()/20*19, "Make sure to bring back at least 150$, rumors say that there's a sunken, cursed treasure chest at the bottom of the ravine.")
	draw_set_font( fnt_large )
} else {
	draw_text(display_get_gui_width()/2, display_get_gui_height()/10*3, "Your Score: " + string(global.coins))
	draw_text(display_get_gui_width()/2, display_get_gui_height()/5*3, "Play Again")
	if room == rm_end {
		draw_text(display_get_gui_width()/2, display_get_gui_height()/5*2, "You got into school!")
	} else {
		draw_text(display_get_gui_width()/2, display_get_gui_height()/5*2, "You didn't get into school...")
		draw_text(display_get_gui_width()/2, display_get_gui_height()/2, "You needed " + string(150 - global.coins) + " coins..." )
	}
}