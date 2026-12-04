extends CanvasLayer

@export var needs: Node
@export var economy: Node
@export var world_clock: Node

@export var hunger_bar: ProgressBar
@export var thirst_bar: ProgressBar
@export var sleep_bar: ProgressBar
@export var hygiene_bar: ProgressBar
@export var mood_bar: ProgressBar
@export var money_label: Label
@export var time_label: Label

func _process(delta: float):
	if needs:
		hunger_bar.value = needs.hunger
		thirst_bar.value = needs.thirst
		sleep_bar.value = needs.sleep
		hygiene_bar.value = needs.hygiene
		mood_bar.value = needs.mood
	
	if economy:
		money_label.text = "Dinheiro: $%.2f" % economy.money
	
	if world_clock:
		time_label.text = "Dia %d | %.1f h" % [world_clock.game_day, world_clock.game_hour]
