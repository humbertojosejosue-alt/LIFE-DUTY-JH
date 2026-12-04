extends RigidBody3D

@export var mass: float = 1.0
@export var friction: float = 0.7
@export var restitution: float = 0.2

func _on_body_entered(body):
	print("Colisão com: ", body.name)
