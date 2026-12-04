extends Node

@export var experience: float = 0.0
@export var level: int = 1

func gain_experience(amount: float):
	experience += amount
	
	if experience >= level * 120.0:
		level += 1
		experience = 0
		print("Subiu de nível na carreira! Nível: ", level)
