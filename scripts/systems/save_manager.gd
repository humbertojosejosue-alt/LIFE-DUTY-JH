extends Node
const SAVE_PATH := "user://life_duty_save.json"

func save_player(player: Node) -> bool:
    if not is_instance_valid(player):
        return false
    var data := {
        "position": [player.global_position.x, player.global_position.y, player.global_position.z],
        "health": player.health,
        "stamina": player.stamina,
        "first_person": player.first_person,
        "injuries": player.injuries.injuries
    }
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        return false
    file.store_string(JSON.stringify(data))
    return true

func load_player(player: Node) -> bool:
    if not FileAccess.file_exists(SAVE_PATH):
        return false
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        return false
    var parsed = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY:
        return false
    var data: Dictionary = parsed
    if data.has("position") and data.position.size() == 3:
        player.global_position = Vector3(data.position[0], data.position[1], data.position[2])
    player.health = float(data.get("health", 100.0))
    player.stamina = float(data.get("stamina", 100.0))
    if data.has("injuries"):
        for key in data.injuries:
            if player.injuries.injuries.has(key):
                player.injuries.injuries[key] = float(data.injuries[key])
    return true
