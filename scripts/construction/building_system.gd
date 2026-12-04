extends Node3D

enum BuildingType {
	WALL,
	FLOOR,
	ROOF,
	DOOR,
	WINDOW
}

@export var build_cost: Dictionary = {
	BuildingType.WALL: 75.0,
	BuildingType.FLOOR: 50.0,
	BuildingType.ROOF: 120.0,
	BuildingType.DOOR: 90.0,
	BuildingType.WINDOW: 65.0
}

@export var economy: Node

func build_structure(build_type: int, position: Vector3) -> bool:
	if economy:
		var cost = build_cost[build_type]
		if economy.spend(cost):
			print("Construiu com sucesso! Custo: ", cost)
			return true
		else:
			print("Dinheiro insuficiente para construir!")
			return false
	return false

func demolish_structure() -> float:
	var refund: float = 0.4
	if economy:
		economy.earn(refund)
		print("Demoliu a estrutura e recuperou: ", refund)
		return refund
	return 0.0
