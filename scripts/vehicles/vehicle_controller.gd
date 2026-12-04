extends RigidBody3D

@export var max_speed: float = 65.0
@export var acceleration: float = 12.0
@export var braking: float = 25.0
@export var turn_speed: float = 1.6

var driver_inside: bool = false
var forward_input: float = 0.0
var turn_input: float = 0.0

func _process(delta: float):
	if driver_inside:
		forward_input = Input.get_axis("move_backward", "move_forward")
		turn_input = Input.get_axis("move_left", "move_right")

func _physics_process(delta: float):
	if driver_inside:
		apply_central_force(transform.basis.z * forward_input * acceleration)
		apply_torque(Vector3.UP * turn_input * turn_speed)

func enter_vehicle():
	driver_inside = true
	print("Entrou no veículo!")

func exit_vehicle():
	driver_inside = false
	print("Saiu do veículo!")
