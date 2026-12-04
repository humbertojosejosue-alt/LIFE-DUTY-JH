extends Node
var money := 500.0
var inventory: Dictionary = {}

func earn(amount: float) -> void:
    money += maxf(0.0, amount)

func spend(amount: float) -> bool:
    if amount < 0.0 or money < amount:
        return false
    money -= amount
    return true

func add_item(item_id: String, quantity: int = 1) -> void:
    inventory[item_id] = int(inventory.get(item_id, 0)) + maxi(0, quantity)
