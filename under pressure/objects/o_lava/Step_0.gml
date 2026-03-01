audio_stop_sound( snd_bgm )

if room == rm_main && !audio_is_playing( snd_bgm2 ) {
	audio_play_sound( snd_bgm2, 1, true )
}

if y > 504 {
	y -= ySpeed 
} else {
	audio_stop_sound( snd_bgm2 )
	if !o_player.oxygen == 0 {
		if global.coins >= 150 {
			room_goto( rm_end )
		} else {
			room_goto( rm_end2 )
		}
	}
}