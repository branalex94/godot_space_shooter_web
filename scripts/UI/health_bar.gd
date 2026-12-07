extends Panel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalEventBus.player_health_changed.connect(on_player_health_changed)
	update_health_text()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_health_bar():
	$AvailableHealth.scale.x = PlayerGlobalState.current_health / PlayerGlobalState.max_health
	update_health_text()

func update_health_text():
	var health_text = "{current}/{max}"
	$HealthNumber.text = health_text.format({ 
		"current": int(PlayerGlobalState.current_health), "max": int(PlayerGlobalState.max_health) 
	})

func on_player_health_changed():
	update_health_bar()
