extends Node3D

const PlayerScript = preload("res://scripts/character/humanoid_controller.gd")
const WorldScript = preload("res://scripts/world/procedural_world.gd")
const HUDScript = preload("res://scripts/ui/mobile_hud.gd")
const ClockScript = preload("res://scripts/systems/world_clock.gd")
const SaveScript = preload("res://scripts/systems/save_manager.gd")

var player: CharacterBody3D
var world: Node3D
var hud: CanvasLayer
var clock: Node
var save_manager: Node

func _ready() -> void:
    _build_environment()
    world = WorldScript.new()
    world.name = "ProceduralWorld"
    add_child(world)
    world.build_world()

    player = PlayerScript.new()
    player.name = "Player"
    player.position = Vector3(0, 0.1, 5)
    add_child(player)

    clock = ClockScript.new()
    add_child(clock)
    save_manager = SaveScript.new()
    add_child(save_manager)

    hud = HUDScript.new()
    add_child(hud)
    hud.setup(player, clock)

func _build_environment() -> void:
    var env_node := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.72, 0.78, 0.88)
    env.ambient_light_energy = 0.8
    env_node.environment = env
    add_child(env_node)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -30, 0)
    sun.light_energy = 1.1
    add_child(sun)

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("interact"):
        player.try_interact()
    if event.is_action_pressed("ui_cancel"):
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
