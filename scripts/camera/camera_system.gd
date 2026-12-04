extends Node3D

@export var player: Node3D
@export var distance: float = 6.0
@export var height: float = 2.2
@export var rotation_speed: float = 0.003

var is_first_person: bool = false
var horizontal_rotation: float = 0.0
var vertical_rotation: float = 0.3

func _process(delta):
	if Input.is_action_just_pressed("toggle_camera"):
		is_first_person = !is_first_person
	
	if player:
		if is_first_person:
			global_position = player.global_position + Vector3(0, 1.7, 0)
		else:
			var offset = Vector3(0, height, distance).rotated(Vector3.RIGHT, vertical_rotation).rotated(Vector3.UP, horizontal_rotation)
			global_position = player.global_position + offset
			look_at(player.global_position + Vector3(0, 1.4, 0), Vector3.UP)
