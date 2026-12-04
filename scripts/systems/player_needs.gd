extends Node
signal needs_changed
var hunger := 100.0
var thirst := 100.0
var energy := 100.0
var hygiene := 100.0
var mood := 100.0

func _process(delta: float) -> void:
    hunger = maxf(0.0, hunger - 0.12 * delta)
    thirst = maxf(0.0, thirst - 0.18 * delta)
    energy = maxf(0.0, energy - 0.04 * delta)
    hygiene = maxf(0.0, hygiene - 0.025 * delta)
    if hunger < 20.0 or thirst < 20.0 or energy < 15.0:
        mood = maxf(0.0, mood - 0.1 * delta)
    needs_changed.emit()

func eat(amount: float = 25.0) -> void:
    hunger = minf(100.0, hunger + amount)

func drink(amount: float = 30.0) -> void:
    thirst = minf(100.0, thirst + amount)

func sleep(amount: float = 30.0) -> void:
    energy = minf(100.0, energy + amount)
