
if !oxygen == 0 {
	if invincibility > 0 {
		invincibility --
	}

	if keyboard_check(ord("W")) {
		if y > 520 {
			ySpeed += lengthdir_y( acceleration, dir )
			xSpeed += lengthdir_x( acceleration, dir )
		} else {
			if y <= 520 && y >= 480 && keyboard_check_pressed(ord("W")) {
				dir = 90
				ySpeed -= acceleration * 60
				
			}
		}
	}
	if keyboard_check(ord("S")) && y >= 512 {
		ySpeed -= lengthdir_y( acceleration, dir ) * 0.5
		xSpeed -= lengthdir_x( acceleration, dir ) * 0.5
	}
	if keyboard_check(ord("A")) {
		if y > 520 {
			dir += acceleration * 10
		} else {
			if y <= 520 && keyboard_check(ord("A")) {
				dir = 90
				xSpeed -= acceleration
			}
		}
	}
	if keyboard_check(ord("D")) {
		if y > 520 {
			dir -= acceleration * 10
		} else {
			if y <= 520 && keyboard_check(ord("D")) {
				dir = 90
				xSpeed += acceleration
			}
		}
	}

	animationCooldown ++
	if animationCooldown == 5 {
		sprite ++
		animationCooldown = 0
		if sprite = 4 {
			sprite = 1
		}
		if sprite = 6 {
			sprite = 5
		}
	}
	if !(keyboard_check(ord("W")) || keyboard_check(ord("S")) || keyboard_check(ord("A")) || keyboard_check(ord("D"))) && y < 520 {
		sprite = 1 
	}
	if (keyboard_check(ord("W")) || keyboard_check(ord("S")) || keyboard_check(ord("A")) || keyboard_check(ord("D"))) && y > 520 {
		sprite = 5 
	}
	image_index = sprite-1


	if y < 520 {
		if xSpeed != 0 {
			image_yscale = sign(xSpeed);
		}
		object_set_sprite( o_player, sprite )
	}

	if place_meeting( x + xSpeed, y, o_wall)
	{
		xSpeed = 0
	} else {
		x += xSpeed
	}
	if place_meeting( x, y + ySpeed, o_wall)
	{
		ySpeed = 0
	} else {
		y += ySpeed
	}

	xSpeed *= fric
	ySpeed *= fric

	if y < 512 {
		ySpeed -= grav * 8
	} else {
		ySpeed += grav
	}
}
if y < 512 {
	oxygen ++
	oxygenTimer = 0
} else {
	oxygenTimer ++
}
if oxygenTimer == oxygenLimit {
	oxygen --
	oxygenTimer = 0
}
oxygen = clamp( oxygen, 0, 100 )


var prev_dir = image_angle
image_angle = dir
if place_meeting(x, y, o_wall) {
	image_angle = prev_dir
	dir = prev_dir
}
