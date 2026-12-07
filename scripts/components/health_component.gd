class_name HealthComponent
extends Node

var current_health := 100
var max_health := 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func set_max_health(new_max_health: int):
	max_health = new_max_health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_dmg(dmg: int):
	if current_health <= 0:
		current_health = 0
		return
	current_health -= dmg

func heal(heal_value: int):
	current_health += heal_value
	if current_health > max_health:
		current_health = max_health

func die():
	if owner:
		owner.queue_free()
