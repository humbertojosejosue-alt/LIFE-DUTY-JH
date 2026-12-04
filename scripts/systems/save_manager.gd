extends Node

const SAVE_FILE = "user://savegame.json"

func save_game(player, needs, economy, injury, world_clock):
	var save_data = {
		"player_position": [player.global_position.x, player.global_position.y, player.global_position.z],
		"needs": {
			"hunger": needs.hunger,
			"thirst": needs.thirst,
			"sleep": needs.sleep,
			"hygiene": needs.hygiene,
			"mood": needs.mood
		},
		"economy": {
			"money": economy.money,
			"current_job": economy.current_job
		},
		"world_time": {
			"game_hour": world_clock.game_hour,
			"game_day": world_clock.game_day
		}
	}
	
	var file = FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	if file:
		file.write_string(JSON.stringify(save_data, "\t"))
		file.close()
		print("✅ Jogo salvo com sucesso!")

func load_game(player, needs, economy, world_clock):
	if not FileAccess.file_exists(SAVE_FILE):
		print("❌ Não existe nenhum jogo salvo!")
		return
	
	var file = FileAccess.open(SAVE_FILE, FileAccess.READ)
	if file:
		var save_data = JSON.parse_string(file.get_as_text())
		file.close()
		
		player.global_position = Vector3(save_data.player_position[0], save_data.player_position[1], save_data.player_position[2])
		needs.hunger = save_data.needs.hunger
		needs.thirst = save_data.needs.thirst
		needs.sleep = save_data.needs.sleep
		needs.hygiene = save_data.needs.hygiene
		needs.mood = save_data.needs.mood
		economy.money = save_data.economy.money
		economy.current_job = save_data.economy.current_job
		world_clock.game_hour = save_data.world_time.game_hour
		world_clock.game_day = save_data.world_time.game_day
		
		print("✅ Jogo carregado com sucesso!")
