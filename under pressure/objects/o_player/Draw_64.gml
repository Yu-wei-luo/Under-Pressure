
draw_set_halign(fa_left)
draw_set_valign(fa_top)

draw_set_font(fnt_large)

var margin = 8
var text = "$: " + string(global.coins)

var textWidth = string_width(text)
var textHeight = string_height(text)

var xPos = 16
var yPos = 16

draw_set_alpha(0.5)
draw_set_color(c_black)
draw_rectangle( 
	round(xPos - margin), 
	round(yPos - margin), 
	round(xPos + textWidth + margin), 
	round(yPos + textHeight + margin), 
	false)

draw_set_alpha(1)
draw_set_color(c_white)
draw_text(xPos, yPos, text)


text = "O2: " + string(oxygen) + "%"

yPos = 16 + textHeight + 2*margin

textWidth = string_width(text)
textHeight = string_height(text)

draw_set_alpha(0.5)
draw_set_color(c_black)
draw_rectangle( 
	round(xPos - margin), 
	round(yPos - margin), 
	round(xPos + textWidth + margin), 
	round(yPos + textHeight + margin), 
	false)

draw_set_alpha(1)
if oxygen <= 25 || invincibility > 0 {
	if oxygen % 2 == 1 && invincibility <= 0 {
		draw_set_color(c_white)
	} else {
		draw_set_color(c_red)
	}
} else {
	draw_set_color(c_white)
}
draw_text(xPos, yPos, text)

text = "!LOW OXYGEN!"

textWidth = string_width(text)
textHeight = string_height(text)

if oxygen <= 25 && !oxygen <= 0 {
	draw_set_alpha(0.4)
	draw_set_colour( c_red )
	draw_text(display_get_gui_width()/2-textWidth/2, display_get_gui_height()/2-textHeight/2, text)
	if oxygen % 2 == 1 && !audio_is_playing( snd_warning ) {
		audio_play_sound( snd_warning, 0, false, 0.4 )
	}
}
draw_set_alpha(1)

if invincibility > 0 {
	if invincibility % 2 == 1 {
		image_alpha = 0.2
	} else {
		image_alpha = 1
	}
} else {
	image_alpha = 1
}

if oxygen == 0 {
	if fade == 0 && !audio_is_playing( snd_dead ) {
		audio_play_sound( snd_dead, 0, false )
	}
	fade ++
	
	draw_set_alpha( fade / 100 )
	draw_set_colour( c_black )
	
	draw_rectangle( 0, 0, 1280, 960, false )
	
	if fade > 150 {
		room_restart()
	}
}