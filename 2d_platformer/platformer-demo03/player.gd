extends Node2D

var x
var y
var vel_x
var accel_x
var vel_x_max
var GLOBAL_SCALE = 4.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	x = position.x
	y = (192-32) * GLOBAL_SCALE
	vel_x = 0
	accel_x = 4 * GLOBAL_SCALE
	vel_x_max = 4 * 8 * GLOBAL_SCALE
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if (Input.is_action_pressed("left")):
		vel_x -= accel_x
	elif (Input.is_action_pressed("right")):
		vel_x += accel_x
	else:
		if (vel_x > 0):
			vel_x -= accel_x
			if (vel_x < 0):
				vel_x = 0
		elif (vel_x < 0):
			vel_x += accel_x
			if (vel_x > 0):
				vel_x = 0
		
	x += vel_x * delta
	position = Vector2(x, y)
