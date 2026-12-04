extends CanvasLayer
var player: CharacterBody3D
var clock: Node
var status_label: Label
var joystick_origin := Vector2.ZERO
var joystick_active := false
var knob: ColorRect

func setup(p: CharacterBody3D, world_clock: Node) -> void:
    player = p
    clock = world_clock
    var root := Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)

    status_label = Label.new()
    status_label.position = Vector2(18, 14)
    status_label.add_theme_font_size_override("font_size", 19)
    root.add_child(status_label)

    var base := ColorRect.new()
    base.color = Color(0.05, 0.05, 0.05, 0.28)
    base.size = Vector2(150, 150)
    base.position = Vector2(35, -185)
    base.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    root.add_child(base)
    base.gui_input.connect(_on_joystick_input)

    knob = ColorRect.new()
    knob.color = Color(0.8, 0.85, 0.9, 0.7)
    knob.size = Vector2(58, 58)
    knob.position = Vector2(46, -139)
    knob.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    root.add_child(knob)

    _add_button(root, "SALTAR", Vector2(-130, -190), Vector2(110, 48), func(): player.request_jump())
    _add_button(root, "CÂMARA", Vector2(-130, -132), Vector2(110, 48), func(): player.toggle_camera())
    _add_button(root, "AGACHAR", Vector2(-250, -132), Vector2(110, 48), func(): player.crouched = not player.crouched)
    _add_button(root, "CORRER", Vector2(-250, -190), Vector2(110, 48), func(): Input.action_press("run"))
    _add_button(root, "INTERAGIR", Vector2(18, -75), Vector2(120, 48), func(): player.try_interact())

func _on_joystick_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        joystick_active = event.pressed
        if not joystick_active:
            player.set_mobile_move(Vector2.ZERO)
            knob.position = Vector2(46, -139)
    elif event is InputEventScreenDrag and joystick_active:
        var center := Vector2(75, 75)
        var delta := (event.position - Vector2(110, get_viewport().get_visible_rect().size.y - 110) - center).limit_length(48)
        player.set_mobile_move(Vector2(delta.x / 48.0, delta.y / 48.0))
        knob.position = Vector2(46, -139) + delta

func _process(_delta: float) -> void:
    if is_instance_valid(player) and status_label:
        status_label.text = "LIFE DUTY JH  |  Saúde: %d%%  |  Energia: %d%%" % [int(player.health), int(player.stamina)]

func _add_button(parent: Control, caption: String, pos: Vector2, size: Vector2, callback: Callable) -> void:
    var button := Button.new()
    button.text = caption
    button.size = size
    button.anchor_left = 1.0 if pos.x < 0 else 0.0
    button.anchor_right = button.anchor_left
    button.anchor_top = 1.0
    button.anchor_bottom = 1.0
    button.position = pos
    button.pressed.connect(callback)
    parent.add_child(button)
