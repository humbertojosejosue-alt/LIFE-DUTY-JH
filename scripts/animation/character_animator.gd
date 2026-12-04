extends AnimationPlayer

@export var player: CharacterBody3D

var current_animation: String = "idle"

func _process(delta: float):
	var speed = player.velocity.length()
	
	if not player.is_on_floor():
		play("jump")
		current_animation = "jump"
	elif speed > 7.0:
		play("sprint")
		current_animation = "sprint"
	elif speed > 4.0:
		play("run")
		current_animation = "run"
	elif speed > 0.3:
		play("walk")
		current_animation = "walk"
	else:
		play("idle")
		current_animation = "idle"
