extends Node

var current_health := 100.0
var max_health := 100.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_dmg(dmg: int):
	current_health -= dmg
	if current_health <= 0:
		current_health = 0
		GlobalEventBus.emit_player_health_changed()
		die()
	else:
		GlobalEventBus.emit_player_health_changed()

func heal(heal_value: int):
	current_health += heal_value
	if current_health > max_health:
		current_health = max_health
	GlobalEventBus.emit_player_health_changed()

func die():
	GlobalState.set_game_over()
	pass
