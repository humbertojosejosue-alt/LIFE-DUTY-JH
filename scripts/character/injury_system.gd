extends Node
signal injury_changed(region: String, severity: float)

const REGIONS := ["head", "chest", "abdomen", "left_arm", "right_arm", "left_hand", "right_hand", "left_leg", "right_leg", "left_foot", "right_foot"]
var injuries: Dictionary = {}

func _ready() -> void:
    for region in REGIONS:
        injuries[region] = 0.0

func apply_injury(region: String, severity: float) -> void:
    if not injuries.has(region):
        region = "chest"
    injuries[region] = clampf(float(injuries[region]) + severity, 0.0, 1.0)
    injury_changed.emit(region, float(injuries[region]))

func treat(region: String, amount: float = 0.2) -> void:
    if injuries.has(region):
        injuries[region] = maxf(0.0, float(injuries[region]) - amount)
        injury_changed.emit(region, float(injuries[region]))

func movement_multiplier() -> float:
    var legs := maxf(injuries["left_leg"], injuries["right_leg"])
    var feet := maxf(injuries["left_foot"], injuries["right_foot"])
    var chest := float(injuries["chest"])
    return clampf(1.0 - legs * 0.55 - feet * 0.25 - chest * 0.12, 0.2, 1.0)

func can_jump() -> bool:
    return injuries["left_leg"] < 0.8 and injuries["right_leg"] < 0.8

func can_use_arm(side: String) -> bool:
    var key := "left_arm" if side == "left" else "right_arm"
    return float(injuries[key]) < 0.85

func get_summary() -> String:
    var damaged: Array[String] = []
    for region in injuries:
        if float(injuries[region]) > 0.05:
            damaged.append("%s: %d%%" % [region, int(float(injuries[region]) * 100.0)])
    return "Sem ferimentos" if damaged.is_empty() else ", ".join(damaged)
