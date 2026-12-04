extends Node

@export var player: CharacterBody3D
@export var player_needs: Node
@export var economy: Node
@export var career: Node
@export var injury_system: Node
@export var inventory: Node
@export var world_clock: Node
@export var save_manager: Node
@export var social_relations: Node

func _ready():
	print("🎮 LIFE DUTY JH — Jogo iniciado com sucesso!")
	print("Todos os sistemas carregados!")

func save_all():
	if save_manager:
		save_manager.save_game(player, player_needs, economy, injury_system, world_clock)

func load_all():
	if save_manager:
		save_manager.load_game(player, player_needs, economy, world_clock)
