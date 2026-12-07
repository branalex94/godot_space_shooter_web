class_name FireRateUp
extends PowerUpBase

var buff_value := 0.5
var initial_stat_value := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func apply_to_entity(entity: EnhanceableEntity):
	initial_stat_value = entity.fire_rate
	var total_buff_value = entity.fire_rate + (entity.fire_rate * buff_value)
	entity.set_fire_rate(total_buff_value)

func remove_power_up(entity: EnhanceableEntity):
	entity.set_fire_rate(initial_stat_value)
	initial_stat_value = 0
