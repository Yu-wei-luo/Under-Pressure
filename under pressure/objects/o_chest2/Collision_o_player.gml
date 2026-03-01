
instance_create_layer( 0, 5120, "foreground", o_lava )

audio_play_sound( snd_chest, 0, false, 1, 0, 0.5 )

global.coins += 100
instance_destroy()