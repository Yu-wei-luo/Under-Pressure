if y > 4900 {
	global.run = true
}
audio_play_sound( snd_chest, 0, false )
global.coins += 10
instance_destroy()