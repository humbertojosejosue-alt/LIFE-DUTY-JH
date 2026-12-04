extends Node
signal time_changed(hour: int, minute: int)
@export var minutes_per_real_second := 2.0
var total_minutes := 8 * 60

func _process(delta: float) -> void:
    total_minutes += int(delta * minutes_per_real_second)
    total_minutes %= 24 * 60
    time_changed.emit(get_hour(), get_minute())

func get_hour() -> int:
    return int(total_minutes / 60)

func get_minute() -> int:
    return total_minutes % 60

func formatted_time() -> String:
    return "%02d:%02d" % [get_hour(), get_minute()]
