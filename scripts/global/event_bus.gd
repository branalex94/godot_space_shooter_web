class_name EventBus
extends Node

signal enemy_died
signal player_health_changed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_died.connect(on_enemy_died)
	player_health_changed.connect(on_player_health_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_player_health_changed():
	pass

func on_enemy_died():
	pass

func emit_enemy_dead(enemy):
	enemy_died.emit(enemy)

func emit_player_health_changed():
	player_health_changed.emit()
