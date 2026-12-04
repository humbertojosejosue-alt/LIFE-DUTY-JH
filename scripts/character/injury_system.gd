extends Node

enum BodyPart {
	HEAD,
	NECK,
	CHEST,
	ABDOMEN,
	BACK,
	LEFT_ARM,
	RIGHT_ARM,
	LEFT_LEG,
	RIGHT_LEG
}

var health: Dictionary = {
	BodyPart.HEAD: 100.0,
	BodyPart.NECK: 100.0,
	BodyPart.CHEST: 100.0,
	BodyPart.ABDOMEN: 100.0,
	BodyPart.BACK: 100.0,
	BodyPart.LEFT_ARM: 100.0,
	BodyPart.RIGHT_ARM: 100.0,
	BodyPart.LEFT_LEG: 100.0,
	BodyPart.RIGHT_LEG: 100.0
}

func receive_damage(part: int, damage: float):
	health[part] = max(0, health[part] - damage)
	print("Recebeu ", damage, " de dano na região ", part)

func heal(part: int, amount: float):
	health[part] = min(100, health[part] + amount)
	print("Recuperou ", amount, " na região ", part)

func get_overall_health() -> float:
	var total: float = 0.0
	for value in health.values():
		total += value
	return total / health.size()
