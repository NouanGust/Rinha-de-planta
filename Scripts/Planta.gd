class_name Planta
extends Node

@export_category("Basic info")
@export var nome: String
@export var level: int
@export var type: String

@export_category("Combat Stats")
@export var attk: int
@export var speed: int
@export var defense: int


func _ready() -> void:
	print(nome)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
