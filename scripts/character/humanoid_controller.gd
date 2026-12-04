extends CharacterBody3D
const Builder = preload("res://scripts/character/humanoid_builder.gd")
const Injury = preload("res://scripts/character/injury_system.gd")

@export var walk_speed := 3.2
@export var run_speed := 6.0
@export var jump_velocity := 4.5
var visual: Node3D
var pivot: Node3D
var camera: Camera3D
var injuries: Node
var health := 100.0
var stamina := 100.0
var crouched := false
var first_person := false
var move_clock := 0.0
var jump_requested := false
var impulse := Vector3.ZERO
var mobile_move := Vector2.ZERO
var ragdoll_requested := false
var is_unconscious := false
var interaction_target: Node3D

func _ready() -> void:
    _create_collision()
    visual = Builder.new()
    visual.name = "HumanoidVisual"
    add_child(visual)
    visual.build()
    pivot = Node3D.new()
    pivot.name = "CameraPivot"
    pivot.position.y = 1.62
    add_child(pivot)
    camera = Camera3D.new()
    camera.position = Vector3(0, 0.2, 4.1)
    camera.current = true
    pivot.add_child(camera)
    injuries = Injury.new()
    injuries.name = "InjurySystem"
    add_child(injuries)

func _create_collision() -> void:
    var shape_node := CollisionShape3D.new()
    var capsule := CapsuleShape3D.new()
    capsule.radius = 0.32
    capsule.height = 1.85
    shape_node.shape = capsule
    shape_node.position.y = 0.93
    add_child(shape_node)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.pressed:
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
    if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
        rotate_y(-event.relative.x * 0.0025)
        pivot.rotate_x(-event.relative.y * 0.0025)
        pivot.rotation.x = clampf(pivot.rotation.x, -1.1, 0.8)
    if event.is_action_pressed("camera_toggle"):
        toggle_camera()
    if event.is_action_pressed("jump"):
        request_jump()
    if event.is_action_pressed("crouch"):
        crouched = not crouched

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= 9.8 * delta
    if jump_requested and is_on_floor() and injuries.can_jump() and not is_unconscious:
        velocity.y = jump_velocity
    jump_requested = false

    var keyboard := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var input_vec := keyboard if keyboard.length() > 0.05 else mobile_move
    var direction := (transform.basis * Vector3(input_vec.x, 0, input_vec.y)).normalized()
    var running := Input.is_action_pressed("run") and stamina > 1.0
    var base_speed := 1.4 if crouched else (run_speed if running else walk_speed)
    var speed := base_speed * injuries.movement_multiplier()
    if is_unconscious:
        speed = 0.0
    if direction.length() > 0.01:
        velocity.x = move_toward(velocity.x, direction.x * speed, 18.0 * delta)
        velocity.z = move_toward(velocity.z, direction.z * speed, 18.0 * delta)
    else:
        velocity.x = move_toward(velocity.x, 0.0, 20.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, 20.0 * delta)

    if running and direction.length() > 0.1:
        stamina = maxf(0.0, stamina - 15.0 * delta)
    else:
        stamina = minf(100.0, stamina + 8.0 * delta)

    velocity += impulse
    impulse = impulse.move_toward(Vector3.ZERO, 8.0 * delta)
    move_and_slide()
    move_clock += delta
    visual.animate_locomotion(Vector2(velocity.x, velocity.z).length() / maxf(run_speed, 0.1), move_clock, crouched, running)
    pivot.position.y = lerpf(pivot.position.y, 1.25 if crouched else 1.62, 8.0 * delta)

func request_jump() -> void:
    jump_requested = true

func set_mobile_move(value: Vector2) -> void:
    mobile_move = value.limit_length(1.0)

func toggle_camera() -> void:
    first_person = not first_person
    camera.position = Vector3(0, 0.02, -0.06) if first_person else Vector3(0, 0.2, 4.1)
    visual.visible = not first_person

func apply_impact(region: String, force: float, direction: Vector3) -> void:
    var severity := clampf(force / 30.0, 0.0, 1.0)
    injuries.apply_injury(region, severity)
    health = maxf(0.0, health - force * 0.65)
    if direction.length() > 0.001:
        impulse += direction.normalized() * minf(force * 0.18, 8.0)
    visual.set_hit_reaction(direction, force)
    if health <= 0.0:
        is_unconscious = true

func treat(region: String) -> void:
    injuries.treat(region, 0.3)
    health = minf(100.0, health + 8.0)

func try_interact() -> void:
    var from := camera.global_position
    var to := from + (-camera.global_transform.basis.z * 3.0)
    var query := PhysicsRayQueryParameters3D.create(from, to)
    var hit := get_world_3d().direct_space_state.intersect_ray(query)
    if hit and hit.collider and hit.collider.has_method("interact"):
        hit.collider.interact(self)

func get_status() -> Dictionary:
    return {"health": health, "stamina": stamina, "injuries": injuries.get_summary()}
