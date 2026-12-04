extends CharacterBody3D
## NPC simples com rotina e estado; agentes distantes deverão ser simulados de forma leve.
@export var character_name := "Morador"
@export var walk_speed := 1.5
var home_position := Vector3.ZERO
var destination := Vector3.ZERO
var mood := "calmo"
var routine_timer := 0.0

func _ready() -> void:
    home_position = global_position
    destination = home_position + Vector3(randf_range(-5, 5), 0, randf_range(-5, 5))
    _build_visual()

func _physics_process(delta: float) -> void:
    routine_timer += delta
    var direction := destination - global_position
    direction.y = 0
    if direction.length() < 0.5 or routine_timer > 8.0:
        destination = home_position + Vector3(randf_range(-8, 8), 0, randf_range(-8, 8))
        routine_timer = 0.0
    else:
        velocity.x = direction.normalized().x * walk_speed
        velocity.z = direction.normalized().z * walk_speed
    if not is_on_floor():
        velocity.y -= 9.8 * delta
    move_and_slide()

func _build_visual() -> void:
    var body := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.28
    capsule.height = 1.7
    body.mesh = capsule
    body.position.y = 0.9
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.35, 0.48, 0.65)
    body.material_override = material
    add_child(body)
    var collision := CollisionShape3D.new()
    var shape := CapsuleShape3D.new()
    shape.radius = 0.28
    shape.height = 1.7
    collision.shape = shape
    collision.position.y = 0.85
    add_child(collision)
