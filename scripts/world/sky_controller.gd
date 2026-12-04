extends Node3D

@export var world_clock: Node

func _process(delta: float):
	if world_clock:
		var env = get_world_3d().environment
		if env:
			env.clear_color = world_clock.get_time_of_day_color()
