extends Node3D
## Modelo humanoide estilizado gerado integralmente por geometria procedural.
## É um primeiro rig visual articulado; não é um modelo anatómico fotorealista.
const SKIN := Color(0.62, 0.39, 0.27)
const SHIRT := Color(0.12, 0.22, 0.34)
const PANTS := Color(0.12, 0.13, 0.16)
const SHOES := Color(0.035, 0.035, 0.04)
const HAIR := Color(0.045, 0.03, 0.025)
var joints: Dictionary = {}
var meshes: Dictionary = {}

func build() -> void:
    _sphere_part("pelvis", Vector3(0, 0.99, 0), Vector3(0.22, 0.16, 0.14), PANTS)
    _sphere_part("abdomen", Vector3(0, 1.27, 0), Vector3(0.18, 0.20, 0.115), SHIRT)
    _sphere_part("chest", Vector3(0, 1.57, 0), Vector3(0.255, 0.25, 0.145), SHIRT)
    _sphere_part("neck", Vector3(0, 1.86, 0), Vector3(0.07, 0.105, 0.07), SKIN)
    _sphere_part("head", Vector3(0, 2.09, 0), Vector3(0.145, 0.18, 0.13), SKIN)
    _sphere_part("hair", Vector3(0, 2.22, -0.012), Vector3(0.15, 0.075, 0.135), HAIR)
    _sphere_part("nose", Vector3(0, 2.08, 0.125), Vector3(0.025, 0.045, 0.025), SKIN)
    _sphere_part("eye_l", Vector3(-0.05, 2.13, 0.112), Vector3(0.014, 0.014, 0.009), Color.BLACK)
    _sphere_part("eye_r", Vector3(0.05, 2.13, 0.112), Vector3(0.014, 0.014, 0.009), Color.BLACK)

    _limb("upper_arm_l", Vector3(-0.27, 1.68, 0), Vector3(-0.16, -0.24, 0), 0.085, SHIRT)
    _limb("forearm_l", Vector3(-0.43, 1.44, 0), Vector3(-0.04, -0.25, 0), 0.065, SKIN)
    _limb("hand_l", Vector3(-0.47, 1.19, 0), Vector3(0, -0.09, 0.015), 0.055, SKIN)
    _limb("upper_arm_r", Vector3(0.27, 1.68, 0), Vector3(0.16, -0.24, 0), 0.085, SHIRT)
    _limb("forearm_r", Vector3(0.43, 1.44, 0), Vector3(0.04, -0.25, 0), 0.065, SKIN)
    _limb("hand_r", Vector3(0.47, 1.19, 0), Vector3(0, -0.09, 0.015), 0.055, SKIN)

    _limb("thigh_l", Vector3(-0.12, 0.91, 0), Vector3(0, -0.39, 0), 0.105, PANTS)
    _limb("shin_l", Vector3(-0.12, 0.52, 0), Vector3(0, -0.39, 0), 0.075, PANTS)
    _limb("foot_l", Vector3(-0.12, 0.13, 0), Vector3(0, -0.035, 0.14), 0.075, SHOES)
    _limb("thigh_r", Vector3(0.12, 0.91, 0), Vector3(0, -0.39, 0), 0.105, PANTS)
    _limb("shin_r", Vector3(0.12, 0.52, 0), Vector3(0, -0.39, 0), 0.075, PANTS)
    _limb("foot_r", Vector3(0.12, 0.13, 0), Vector3(0, -0.035, 0.14), 0.075, SHOES)
    _add_fingers("l")
    _add_fingers("r")

func _mat(color: Color) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.82
    return material

func _sphere_part(key: String, pos: Vector3, size: Vector3, color: Color) -> void:
    var joint := Node3D.new()
    joint.name = key
    joint.position = pos
    add_child(joint)
    var mesh := MeshInstance3D.new()
    var sphere := SphereMesh.new()
    sphere.radius = 1.0
    sphere.height = 2.0
    mesh.mesh = sphere
    mesh.scale = size
    mesh.material_override = _mat(color)
    joint.add_child(mesh)
    joints[key] = joint
    meshes[key] = mesh

func _limb(key: String, start: Vector3, offset: Vector3, radius: float, color: Color) -> void:
    var joint := Node3D.new()
    joint.name = key
    joint.position = start
    add_child(joint)
    var mesh := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = radius
    capsule.height = start.distance_to(start + offset) + radius * 2.0
    mesh.mesh = capsule
    mesh.position = offset * 0.5
    mesh.look_at_from_position(mesh.position, mesh.position + offset, Vector3.UP)
    mesh.material_override = _mat(color)
    joint.add_child(mesh)
    joints[key] = joint
    meshes[key] = mesh

func _add_fingers(side: String) -> void:
    var hand: Node3D = joints["hand_" + side]
    for i in range(4):
        var finger := MeshInstance3D.new()
        var capsule := CapsuleMesh.new()
        capsule.radius = 0.012
        capsule.height = 0.075
        finger.mesh = capsule
        finger.position = Vector3((float(i) - 1.5) * 0.025, -0.075, 0.025)
        finger.material_override = _mat(SKIN)
        hand.add_child(finger)
    var thumb := MeshInstance3D.new()
    var thumb_mesh := CapsuleMesh.new()
    thumb_mesh.radius = 0.016
    thumb_mesh.height = 0.07
    thumb.mesh = thumb_mesh
    thumb.position = Vector3(-0.045 if side == "l" else 0.045, -0.035, 0.02)
    thumb.rotation_degrees.z = 40 if side == "l" else -40
    thumb.material_override = _mat(SKIN)
    hand.add_child(thumb)

func animate_locomotion(amount: float, time: float, crouched: bool, running: bool) -> void:
    var rate := 11.0 if running else 8.0
    var swing := sin(time * rate) * amount
    joints["thigh_l"].rotation.x = swing
    joints["thigh_r"].rotation.x = -swing
    joints["shin_l"].rotation.x = maxf(0.0, -swing) * 0.8
    joints["shin_r"].rotation.x = maxf(0.0, swing) * 0.8
    joints["upper_arm_l"].rotation.x = -swing * 0.65
    joints["upper_arm_r"].rotation.x = swing * 0.65
    joints["forearm_l"].rotation.x = -0.12 if crouched else 0.0
    joints["forearm_r"].rotation.x = -0.12 if crouched else 0.0
    joints["abdomen"].rotation.x = 0.12 if crouched else 0.0
    joints["chest"].rotation.x = 0.05 if crouched else 0.0

func set_hit_reaction(direction: Vector3, strength: float) -> void:
    joints["chest"].rotation.x = clampf(direction.z * strength * 0.025, -0.5, 0.5)
    joints["head"].rotation.z = clampf(-direction.x * strength * 0.02, -0.35, 0.35)

func reset_pose() -> void:
    for key in ["chest", "head", "abdomen"]:
        joints[key].rotation = Vector3.ZERO
