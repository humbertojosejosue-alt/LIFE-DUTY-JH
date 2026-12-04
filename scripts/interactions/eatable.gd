extends Node3D

@export var food_value: float = 25.0
@export var drink_value: float = 0.0
@export var interaction_distance: float = 2.2

var player_near: bool = false

func _process(delta: float):
	var player = get_node_or_null("/root/MainWorld/Player")
	if player:
		var dist = global_position.distance_to(player.global_position)
		player_near = dist < interaction_distance

func can_interact() -> bool:
	return player_near

func consume(needs: Node):
	if needs:
		needs.eat(food_value)
		needs.drink(drink_value)
