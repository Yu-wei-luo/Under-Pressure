if !cooldown == 0 {
	timer --
	if timer == 0 {
		cooldown --
		timer = 60
	}
}