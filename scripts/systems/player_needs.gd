extends Node

@export var hunger: float = 100.0
@export var thirst: float = 100.0
@export var sleep: float = 100.0
@export var hygiene: float = 100.0
@export var mood: float = 100.0

@export var hunger_decay: float = 0.012
@export var thirst_decay: float = 0.018
@export var sleep_decay: float = 0.008
@export var hygiene_decay: float = 0.005
@export var mood_decay: float = 0.003

func _process(delta: float):
	hunger = max(0, hunger - hunger_decay * delta)
	thirst = max(0, thirst - thirst_decay * delta)
	sleep = max(0, sleep - sleep_decay * delta)
	hygiene = max(0, hygiene - hygiene_decay * delta)
	mood = max(0, mood - mood_decay * delta)

func eat(amount: float):
	hunger = min(100, hunger + amount)

func drink(amount: float):
	thirst = min(100, thirst + amount)

func sleep_rest(amount: float):
	sleep = min(100, sleep + amount)

func bathe(amount: float):
	hygiene = min(100, hygiene + amount)

func cheer(amount: float):
	mood = min(100, mood + amount)
