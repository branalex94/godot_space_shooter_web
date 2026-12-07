class_name HealPowerUp
extends PowerUp


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	type = GameEnums.PowerUpTypes.HealUp
	update_modifier(10.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
