extends Node

@export var money: float = 1500.0

enum Job {
	UNEMPLOYED,
	SHOP_WORKER,
	DRIVER,
	MECHANIC,
	NURSE,
	DOCTOR,
	POLICE,
	MILITARY
}

@export var current_job: int = Job.UNEMPLOYED
@export var salary: float = 0.0

func apply_for_job(job_type: int, starting_salary: float):
	current_job = job_type
	salary = starting_salary
	print("Conseguiu um novo emprego! Salário: ", salary)

func receive_salary():
	money += salary
	print("Recebeu o salário! Dinheiro atual: ", money)

func spend(amount: float) -> bool:
	if money >= amount:
		money -= amount
		print("Gastou: ", amount, " | Dinheiro restante: ", money)
		return true
	else:
		print("Dinheiro insuficiente!")
		return false

func earn(amount: float):
	money += amount
