extends Node

var items: Array = []
@export var max_slots: int = 24

class Item:
	var name: String
	var weight: float
	var description: String
	
	func _init(n: String, w: float, d: String):
		name = n
		weight = w
		description = d

func add_item(name: String, weight: float, description: String) -> bool:
	if items.size() < max_slots:
		var new_item = Item.new(name, weight, description)
		items.append(new_item)
		print("Adicionou: ", name, " ao inventário!")
		return true
	else:
		print("Inventário cheio!")
		return false

func remove_item(name: String) -> bool:
	for i in range(items.size()):
		if items[i].name == name:
			items.remove_at(i)
			print("Removeu: ", name, " do inventário!")
			return true
	print("Objeto não encontrado!")
	return false

func list_items():
	print("=== INVENTÁRIO ===")
	for item in items:
		print("- ", item.name, " | Peso: ", item.weight)
