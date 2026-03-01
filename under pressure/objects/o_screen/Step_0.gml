xSpeed += abs( point_distance( x, y, o_player.x, y ) ) / 100
ySpeed += abs( point_distance( x, y, x, o_player.y ) ) / 100

if x > o_player.x {
	x -= xSpeed	
} else {
	x += xSpeed
}
if y > o_player.y {
	y -= ySpeed
} else {
	y += ySpeed
}

xSpeed *= fric
ySpeed *= fric