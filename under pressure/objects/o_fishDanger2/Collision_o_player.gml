if !o_player.invincibility > 0 {
	o_player.oxygen -= 25
	o_player.invincibility += 240
	audio_play_sound( snd_hurt, 0, false )
}