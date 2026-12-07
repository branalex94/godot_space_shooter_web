extends Node

signal game_over_signal

var pause_state := false;
var game_over := false;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func change_pause_state():
	pause_state = !pause_state

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_game_over():
	pause_state = true
	game_over = true
	game_over_signal.emit()
