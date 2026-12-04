extends Node3D
const NPCScript = preload("res://scripts/npc/npc_agent.gd")

func spawn_residents(parent: Node3D, count: int = 5) -> void:
    for i in range(count):
        var npc = NPCScript.new()
        npc.character_name = "Morador %02d" % (i + 1)
        npc.position = Vector3(randf_range(-10, 10), 0.1, randf_range(-15, 15))
        parent.add_child(npc)
