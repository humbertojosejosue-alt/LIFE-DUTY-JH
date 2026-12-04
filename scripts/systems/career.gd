extends Node
enum Career { CIVILIAN, MILITARY }
var career := Career.CIVILIAN
var rank := "Civil"
var experience := 0
var completed_missions := 0

func enlist() -> void:
    career = Career.MILITARY
    rank = "Recruta"

func add_experience(amount: int) -> void:
    experience += maxi(0, amount)
    if career == Career.MILITARY:
        if experience >= 1000:
            rank = "Soldado"
        elif experience >= 300:
            rank = "Recruta avançado"
