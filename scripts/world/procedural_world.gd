extends Node3D
## Distrito inicial com chão natural, ruas, edifícios e vegetação procedural.
const VegetationScript = preload("res://scripts/world/vegetation_generator.gd")
var buildings: Array[Node3D] = []

func build_world() -> void:
    _make_ground()
    _make_road(Vector3(0, 0.015, 0), Vector3(10, 0.03, 90))
    _make_road(Vector3(0, 0.02, 0), Vector3(90, 0.03, 10))
    for i in range(6):
        var z := -24.0 + float(i) * 9.0
        _make_building(Vector3(-12, 0, z), Vector3(7, 5 + float(i % 3), 6), Color(0.62, 0.66, 0.72), "CASA")
        _make_building(Vector3(12, 0, z), Vector3(7, 7 + float((i + 1) % 3), 6), Color(0.72, 0.62, 0.49), "LOJA" if i % 2 == 0 else "CASA")
    _make_lamp(Vector3(-4, 0, -5))
    _make_lamp(Vector3(4, 0, 5))
    var vegetation = VegetationScript.new()
    vegetation.name = "NaturalVegetation"
    add_child(vegetation)
    vegetation.generate()

func _make_ground() -> void:
    var body := StaticBody3D.new()
    var mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(100, 100)
    mesh.mesh = plane
    mesh.material_override = _material(Color(0.34, 0.29, 0.20))
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(100, 0.2, 100)
    collision.shape = shape
    collision.position.y = -0.1
    body.add_child(collision)
    add_child(body)

func _make_road(pos: Vector3, size: Vector3) -> void:
    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = size
    mesh.mesh = box
    mesh.position = pos
    mesh.material_override = _material(Color(0.12, 0.13, 0.15))
    add_child(mesh)

func _make_building(pos: Vector3, size: Vector3, color: Color, label: String) -> void:
    var body := StaticBody3D.new()
    body.position = pos + Vector3(0, size.y * 0.5, 0)
    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = size
    mesh.mesh = box
    mesh.material_override = _material(color)
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = size
    collision.shape = shape
    body.add_child(collision)
    body.set_meta("building_type", label)
    add_child(body)
    buildings.append(body)

func _make_lamp(pos: Vector3) -> void:
    var pole := MeshInstance3D.new()
    var cylinder := CylinderMesh.new()
    cylinder.top_radius = 0.06
    cylinder.bottom_radius = 0.09
    cylinder.height = 4.0
    pole.mesh = cylinder
    pole.position = pos + Vector3(0, 2, 0)
    pole.material_override = _material(Color(0.18, 0.18, 0.2))
    add_child(pole)

func _material(color: Color) -> StandardMaterial3D:
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mat.roughness = 0.9
    return mat
