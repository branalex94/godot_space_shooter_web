class_name PowerUpBase
extends Node

var expire_time := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func apply_to_entity(entity: EnhanceableEntity):
	pass

func remove_power_up(entity: EnhanceableEntity):
	pass
