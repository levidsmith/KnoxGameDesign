extends Node2D

var x
var y
var vel_x
var vel_y
var accel_x
var accel_y
var vel_x_max
var GLOBAL_SCALE = 4.0

enum JumpState {GROUNDED, JUMPING, FALLING}
var jumpstate: JumpState = JumpState.FALLING

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	x = position.x
	y = (0-32) * GLOBAL_SCALE
	vel_x = 0
	vel_y = 0
	accel_x = 4 * GLOBAL_SCALE
	vel_x_max = 4 * 8 * GLOBAL_SCALE
	
	accel_y = 4 * GLOBAL_SCALE
	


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

	if jumpstate == JumpState.FALLING:
		vel_y += accel_y
		y += vel_y * delta
		
		if (y > (192  - 32) * GLOBAL_SCALE):
			vel_y = 0
			y = (192 - 32) * GLOBAL_SCALE
			
			jumpstate = JumpState.GROUNDED
	
	
	position = Vector2(x, y)
