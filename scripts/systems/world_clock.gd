extends Node

@export var real_seconds_per_game_hour: float = 45.0

var game_hour: float = 7.0
var game_minute: float = 0.0
var game_day: int = 1
var game_month: int = 1
var game_year: int = 2026

enum Weather {
	SUNNY,
	CLOUDY,
	RAINY
}

@export var current_weather: int = Weather.SUNNY

func _process(delta: float):
	var game_seconds = delta * (3600.0 / real_seconds_per_game_hour)
	game_minute += game_seconds / 60.0
	
	if game_minute >= 60.0:
		game_minute = 0.0
		game_hour += 1.0
		
		if game_hour >= 24.0:
			game_hour = 0.0
			game_day += 1

func get_time_of_day_color() -> Color:
	if game_hour >= 6.0 and game_hour < 8.0:
		return Color(0.95, 0.82, 0.65)
	elif game_hour >= 8.0 and game_hour < 17.0:
		return Color(0.48, 0.68, 0.92)
	elif game_hour >= 17.0 and game_hour < 20.0:
		return Color(0.75, 0.55, 0.45)
	else:
		return Color(0.08, 0.10, 0.18)
