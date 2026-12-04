extends Node3D

@export var player: Node3D
@export var sway_speed: float = 2.8
@export var player_influence_radius: float = 4.5

var original_rotation: Vector3

func _ready():
	original_rotation = rotation

func _process(delta: float):
	if player:
		var dist = global_position.distance_to(player.global_position)
		
		if dist < player_influence_radius:
			var sway = sin(OS.get_ticks_msec() * 0.001 * sway_speed) * (1.0 - dist / player_influence_radius)
			rotation = Vector3(sway * 0.18, rotation.y, rotation.z)
		else:
			rotation = lerp(rotation, original_rotation, delta * 3.0)
