extends Node3D

enum FurnitureType {
	BED,
	CHAIR,
	SOFA,
	FRIDGE,
	SHOWER,
	DOOR
}

@export var furniture_type: int = FurnitureType.BED
@export var interaction_distance: float = 2.4
@export var furniture_name: String = "Móvel"

var player_near: bool = false

func _process(delta: float):
	var player = get_node_or_null("/root/MainWorld/Player")
	if player:
		var dist = global_position.distance_to(player.global_position)
		player_near = dist < interaction_distance

func can_interact() -> bool:
	return player_near

func interact(needs: Node):
	match furniture_type:
		FurnitureType.BED:
			if needs:
				needs.sleep_rest(35.0)
				print("Dormiu um pouco! Energia recuperada!")
		FurnitureType.CHAIR:
			print("Sentou-se na cadeira!")
		FurnitureType.SOFA:
			if needs:
				needs.cheer(15.0)
				print("Descansou no sofá, humor melhorou!")
		FurnitureType.FRIDGE:
			if needs:
				needs.eat(20.0)
				needs.drink(15.0)
				print("Pegou comida e bebida no frigorífico!")
		FurnitureType.SHOWER:
			if needs:
				needs.bathe(40.0)
				print("Tomou banho! Higiene recuperada!")
		FurnitureType.DOOR:
			print("A porta foi aberta!")
