
if room == rm_end2 {
	audio_play_sound( snd_lose, 0, false )
}
if room == rm_end {
	audio_play_sound( snd_win, 0, false )
}
if room == rm_menu {
	audio_stop_all()
}

timer = 60
cooldown = 5