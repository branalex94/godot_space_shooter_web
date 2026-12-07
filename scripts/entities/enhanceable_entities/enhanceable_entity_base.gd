class_name EnhanceableEntity
extends Node

var speed: int
var fire_rate: int
var max_health: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func  set_fire_rate(rate: int):
	fire_rate = rate
