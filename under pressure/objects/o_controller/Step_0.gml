if keyboard_check_pressed(vk_f11) {
    window_set_fullscreen( !window_get_fullscreen() );
}
if keyboard_check_pressed(vk_escape) && room == rm_main {
	room_goto( rm_menu )
}

if room == rm_main && !audio_is_playing( snd_bgm ) {
	audio_play_sound( snd_bgm, 0, false )
}