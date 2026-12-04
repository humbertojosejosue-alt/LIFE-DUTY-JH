extends Node3D
## Vegetação espalhada por pontos individuais. Não cria tapete verde uniforme.
@export var grass_count := 420
@export var tree_count := 24
@export var flower_count := 90
@export var area_radius := 42.0
var rng := RandomNumberGenerator.new()

func generate() -> void:
    rng.randomize()
    _scatter_grass()
    _scatter_trees()
    _scatter_flowers()

func _scatter_grass() -> void:
    for i in range(grass_count):
        var p := _random_point()
        if _reserved_area(p):
            continue
        var tuft := Node3D.new()
        tuft.position = p
        tuft.rotation.y = rng.randf_range(0.0, TAU)
        add_child(tuft)
        for b in range(rng.randi_range(4, 8)):
            var blade := MeshInstance3D.new()
            var prism := PrismMesh.new()
            prism.size = Vector3(rng.randf_range(0.025, 0.055), rng.randf_range(0.18, 0.42), 0.018)
            blade.mesh = prism
            blade.position = Vector3(rng.randf_range(-0.07, 0.07), prism.size.y * 0.5, rng.randf_range(-0.07, 0.07))
            blade.rotation.z = rng.randf_range(-0.22, 0.22)
            blade.material_override = _mat(Color(rng.randf_range(0.12, 0.24), rng.randf_range(0.30, 0.52), rng.randf_range(0.08, 0.17)))
            tuft.add_child(blade)

func _scatter_trees() -> void:
    var placed := 0
    var attempts := 0
    while placed < tree_count and attempts < tree_count * 10:
        attempts += 1
        var p := _random_point()
        if _reserved_area(p) or p.length() < 16.0:
            continue
        _make_tree(p, rng.randf_range(3.8, 6.8))
        placed += 1

func _make_tree(pos: Vector3, height: float) -> void:
    var tree := Node3D.new()
    tree.position = pos
    tree.rotation.y = rng.randf_range(0.0, TAU)
    add_child(tree)

    var trunk := MeshInstance3D.new()
    var trunk_mesh := CylinderMesh.new()
    trunk_mesh.top_radius = 0.12
    trunk_mesh.bottom_radius = 0.23
    trunk_mesh.height = height * 0.62
    trunk.mesh = trunk_mesh
    trunk.position.y = trunk_mesh.height * 0.5
    trunk.material_override = _mat(Color(0.25, 0.13, 0.065))
    tree.add_child(trunk)

    var branch_count := rng.randi_range(5, 8)
    for i in range(branch_count):
        var angle := TAU * float(i) / float(branch_count)
        var direction := Vector3(cos(angle), 0.55, sin(angle)).normalized()
        var branch := MeshInstance3D.new()
        var branch_mesh := CylinderMesh.new()
        branch_mesh.top_radius = 0.035
        branch_mesh.bottom_radius = 0.075
        branch_mesh.height = rng.randf_range(0.8, 1.45)
        branch.mesh = branch_mesh
        branch.position = Vector3(0, height * rng.randf_range(0.34, 0.62), 0) + direction * 0.38
        branch.look_at(branch.position + direction, Vector3.UP)
        branch.material_override = _mat(Color(0.28, 0.15, 0.075))
        tree.add_child(branch)

    var crown_color := Color(rng.randf_range(0.08, 0.16), rng.randf_range(0.28, 0.43), rng.randf_range(0.07, 0.15))
    for i in range(rng.randi_range(5, 8)):
        var leaves := MeshInstance3D.new()
        var sphere := SphereMesh.new()
        sphere.radius = rng.randf_range(0.65, 1.05)
        sphere.height = sphere.radius * 1.8
        leaves.mesh = sphere
        leaves.position = Vector3(rng.randf_range(-0.75, 0.75), height * 0.72 + rng.randf_range(-0.55, 0.65), rng.randf_range(-0.75, 0.75))
        leaves.scale = Vector3(1.0, rng.randf_range(0.8, 1.2), 1.0)
        leaves.material_override = _mat(crown_color.lightened(rng.randf_range(-0.08, 0.12)))
        tree.add_child(leaves)

func _scatter_flowers() -> void:
    for i in range(flower_count):
        var p := _random_point()
        if _reserved_area(p) or rng.randf() > 0.58:
            continue
        _make_flower(p)

func _make_flower(pos: Vector3) -> void:
    var flower := Node3D.new()
    flower.position = pos
    add_child(flower)
    var stem := MeshInstance3D.new()
    var stem_mesh := CylinderMesh.new()
    stem_mesh.top_radius = 0.008
    stem_mesh.bottom_radius = 0.012
    stem_mesh.height = rng.randf_range(0.16, 0.28)
    stem.mesh = stem_mesh
    stem.position.y = stem_mesh.height * 0.5
    stem.material_override = _mat(Color(0.12, 0.34, 0.10))
    flower.add_child(stem)
    var colors := [Color(0.95, 0.22, 0.32), Color(0.98, 0.72, 0.16), Color(0.92, 0.88, 0.82), Color(0.72, 0.38, 0.88), Color(0.95, 0.42, 0.68)]
    var petal_color: Color = colors[rng.randi_range(0, colors.size() - 1)]
    var flower_y := stem_mesh.height + 0.035
    for i in range(5):
        var petal := MeshInstance3D.new()
        var petal_mesh := SphereMesh.new()
        petal_mesh.radius = 0.035
        petal_mesh.height = 0.045
        petal.mesh = petal_mesh
        var angle := TAU * float(i) / 5.0
        petal.position = Vector3(cos(angle) * 0.045, flower_y, sin(angle) * 0.045)
        petal.scale = Vector3(1.0, 0.65, 1.35)
        petal.material_override = _mat(petal_color)
        flower.add_child(petal)
    var center := MeshInstance3D.new()
    var center_mesh := SphereMesh.new()
    center_mesh.radius = 0.022
    center.mesh = center_mesh
    center.position.y = flower_y
    center.material_override = _mat(Color(0.98, 0.78, 0.12))
    flower.add_child(center)

func _random_point() -> Vector3:
    return Vector3(rng.randf_range(-area_radius, area_radius), 0.0, rng.randf_range(-area_radius, area_radius))

func _reserved_area(p: Vector3) -> bool:
    if absf(p.x) < 6.0 or absf(p.z) < 6.0:
        return true
    if absf(absf(p.x) - 12.0) < 4.8 and absf(p.z) < 31.0:
        return true
    return false

func _mat(color: Color) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.95
    return material
