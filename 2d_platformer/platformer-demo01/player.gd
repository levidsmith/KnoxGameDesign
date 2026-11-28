extends Node2D

var x
var vel_x
var GLOBAL_SCALE = 4.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	x = 0
	vel_x = 32 * GLOBAL_SCALE

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	x += vel_x
	position = Vector2(x, 0) * delta
