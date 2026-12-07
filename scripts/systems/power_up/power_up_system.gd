class_name PowerUpSystem
extends Node

var power_up_map = {
	"fire_rate_up": FireRateUp.new()
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func apply_power_up(entity, power_up_name):
	var match_power_up: PowerUpBase = power_up_map[power_up_name]
	if not match_power_up:
		return
	match_power_up.apply_to_entity(entity)
	
	var expire_power_up_timer = Timer.new()
	expire_power_up_timer.wait_time = match_power_up.expire_time
	expire_power_up_timer.one_shot = false
	expire_power_up_timer.start()
	
	await expire_power_up_timer.timeout
	
	match_power_up.remove_power_up(entity)
