class_name HealthComponent
extends Node

# --- Sinais ---
signal health_changed(current_health:int, max_health:int)
signal died

@export_category("Vida")
@export var max_health:int 
var current_health:int 


func _ready() -> void:
	current_health = max_health

# --- Funções da vida ---

func take_damage(amount:int) -> void:
	
	if current_health <= 0: return
	
	current_health -= amount
	health_changed.emit(current_health, max_health)

	if current_health <= 0:
		died.emit()


func heal(amount:int) -> void:
	if current_health <= 0 : return
	
	if amount >= max_health:
		current_health = max_health
		health_changed.emit(current_health, max_health)
	else:
		current_health += amount
		health_changed.emit(current_health, max_health)
		

func change_max_health(amount:int) -> void:
	max_health += amount
	health_changed.emit(current_health, max_health)
