extends CharacterBody3D

@export var walk_speed: float = 4.0
@export var run_speed: float = 7.0
@export var sprint_speed: float = 10.0
@export var jump_velocity: float = 4.8
@export var crouch_speed: float = 2.0

var forward: bool = false
var backward: bool = false
var left: bool = false
var right: bool = false
var jump: bool = false
var sprint: bool = false
var crouch: bool = false

func _process(delta):
	forward = Input.is_action_pressed("move_forward")
	backward = Input.is_action_pressed("move_backward")
	left = Input.is_action_pressed("move_left")
	right = Input.is_action_pressed("move_right")
	jump = Input.is_action_just_pressed("jump")
	sprint = Input.is_action_pressed("sprint")
	crouch = Input.is_action_pressed("crouch")

func _physics_process(delta):
	var dir = get_movement_direction()
	var current_speed: float
	
	if crouch:
		current_speed = crouch_speed
	elif sprint:
		current_speed = sprint_speed
	else:
		current_speed = walk_speed
	
	if dir != Vector3.ZERO:
		velocity.x = dir.x * current_speed
		velocity.z = dir.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
	
	if jump and is_on_floor() and !crouch:
		velocity.y = jump_velocity
	
	velocity.y -= 9.8 * delta
	move_and_slide()

func get_movement_direction() -> Vector3:
	var x = (1.0 if right else 0.0) - (1.0 if left else 0.0)
	var z = (1.0 if backward else 0.0) - (1.0 if forward else 0.0)
	var dir = Vector3(x, 0.0, z).normalized()
	return dir
