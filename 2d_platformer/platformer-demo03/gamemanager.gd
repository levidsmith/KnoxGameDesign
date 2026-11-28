extends Node2D

var prefab_player = preload("res://player.tscn")
var prefab_block = preload("res://block.tscn")
var GLOBAL_SCALE = 4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#create player
	var player = prefab_player.instantiate()
	player.position = Vector2(128 * GLOBAL_SCALE, (192 - 32) * GLOBAL_SCALE)
	add_child(player)
	
	#create row of blocks
	for i in range(0, 16):
		var block = prefab_block.instantiate()
		block.position = Vector2(i * 16 * GLOBAL_SCALE, 192 * GLOBAL_SCALE)
		add_child(block)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
