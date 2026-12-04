extends CharacterBody3D

enum NpcState {
	SLEEPING,
	EATING,
	WALKING,
	WORKING,
	IDLE
}

@export var npc_name: String = "Cidadão"
@export var home_position: Vector3 = Vector3.ZERO
@export var work_position: Vector3 = Vector3(30, 0, 30)
@export var walk_speed: float = 2.2

var current_state: int = NpcState.SLEEPING
var target_position: Vector3 = Vector3.ZERO

func _process(delta: float):
	var world_clock = get_node_or_null("/root/MainWorld/WorldClock")
	if world_clock:
		update_routine(world_clock.game_hour)

func update_routine(hour: float):
	if hour >= 22.0 or hour < 6.0:
		current_state = NpcState.SLEEPING
		target_position = home_position
	elif hour >= 6.0 and hour < 7.5:
		current_state = NpcState.EATING
		target_position = home_position
	elif hour >= 8.0 and hour < 17.0:
		current_state = NpcState.WORKING
		target_position = work_position
	else:
		current_state = NpcState.WALKING

func _physics_process(delta: float):
	if current_state == NpcState.WALKING:
		var dir = (target_position - global_position).normalized()
		velocity.x = dir.x * walk_speed
		velocity.z = dir.z * walk_speed
		move_and_slide()
