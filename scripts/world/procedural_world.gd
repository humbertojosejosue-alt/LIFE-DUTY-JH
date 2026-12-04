extends Node3D

@export var world_size: int = 100
@export var tree_count: int = 220
@export var grass_count: int = 800

func _ready():
	generate_world()

func generate_world():
	var rng = RandomNumberGenerator.new()
	rng.seed = 777
	
	for i in range(tree_count):
		var tree = preload("res://scenes/world/tree.tscn").instantiate()
		tree.global_position = Vector3(
			rng.range(-world_size, world_size),
			0,
			rng.range(-world_size, world_size)
		)
		add_child(tree)
