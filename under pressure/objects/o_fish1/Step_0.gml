
sleepTimer --
if sleepTimer < 240 && ( ceil( random_range( 0, 50 ) ) == 2 ) {
	sleepTimer = ceil( random_range( 0, 60 ) )
}

if sleepTimer <= 0 {
	if rotSpeed == 0 {
		rotSpeed = random_range( 0.25, 0.75 )
	}
	dir += rotSpeed * 0.2
	if dir < 0 {
		dir += 360
	}
	if dir > 360 {
		dir -= 360
	}

	xSpeed += cos( dir ) * acceleration
	ySpeed += sin( dir ) * acceleration
}

if !place_meeting( x + xSpeed, y, o_wall ) {
    x += xSpeed
} else {
    xSpeed = 0
}
if !place_meeting( x, y + ySpeed, o_wall ) {
    y += ySpeed
} else {
    ySpeed = 0
}

if xSpeed == 0 && ySpeed == 0 {
	var xDir = 0
	var yDir = 0
	
	if place_meeting( x, y + 6, o_wall ) {
		yDir -= 1
	}
	if place_meeting( x, y - 6, o_wall ) {
		yDir += 1	
	}
	if place_meeting( x + 6, y, o_wall ) {
		xDir -= 1
	}
	if place_meeting( x - 6, y, o_wall ) {
		xDir += 1
	}
	
	x += xDir * acceleration
	y += yDir * acceleration
}


if ( abs( xSpeed ) > 0.01 || abs( ySpeed ) > 0.01 ) {
	image_angle = point_direction( 0, 0, xSpeed, ySpeed )
}

xSpeed *= fric
ySpeed *= fric
rotSpeed *= 0.89

if xSpeed > maxSpeed {
	xSpeed = maxSpeed
}
if ySpeed > maxSpeed {
	ySpeed = maxSpeed
}
if rotSpeed < 0.01 {
	rotSpeed = 0
}