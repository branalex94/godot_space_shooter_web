extends PowerUp
class_name ShootingIncPowerUp


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	type = GameEnums.PowerUpTypes.IncShootingSpeed
	update_powerup_duration(1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func apply(target):
	pass

func activate():
	pass
	#var player: Player = get_tree().get_first_node_in_group("player")
	#player.weapon.update_fire_rate(0.01)

func deactivate():
	pass
	#var player: Player = get_tree().get_first_node_in_group("player")
	#player.weapon.update_fire_rate(player.weapon.default_fire_rate)
