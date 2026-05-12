class_name LevelComponent
extends Node

# --- Sinais ---
signal level_changed(new_level:int)


@export_category("XP")
@export var current_xp:float

@export var current_level:int
@export var max_level:int = 10
#@export var new_level:int


func _ready() -> void:
	pass



func _process(delta: float) -> void:
	pass
	


# --- Funções de Níveis ---

func level_up(amount:int) -> void:
	if current_level == max_level: return
	
	current_level += amount
	level_changed.emit(current_level)
