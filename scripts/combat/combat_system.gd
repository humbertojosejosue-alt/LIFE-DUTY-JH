extends Node

@export var attack_damage: float = 18.0
@export var block_reduction: float = 0.65
@export var attack_cooldown: float = 0.7

var is_blocking: bool = false
var can_attack: bool = true

func perform_attack(target_injury):
	if can_attack:
		target_injury.receive_damage(0, attack_damage)
		can_attack = false
		await get_tree().create_timer(attack_cooldown).timeout
		can_attack = true

func receive_combat_damage(damage: float, injury_system):
	if is_blocking:
		damage = damage * (1.0 - block_reduction)
	injury_system.receive_damage(0, damage)
