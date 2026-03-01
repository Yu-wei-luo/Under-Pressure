
o_player.oxygen = 0

if !audio_is_playing( snd_hurt ) {
	audio_play_sound( snd_hurt, 0, false )
}

audio_stop_sound( snd_bgm2 )