extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_text()
	$TutorialFadeOutTimer.wait_time = 3.0
	$TutorialFadeOutTimer.one_shot = true
	$TutorialFadeOutTimer.timeout.connect(on_tutorial_timer_timeout)
	$TutorialFadeOutTimer.start()

func on_tutorial_timer_timeout():
	$AnimationPlayer.play("FadeOut")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_animation_finished():
	print("animation finished")

func setup_text():
	setup_attack_controls_text()
	setup_movement_controls_text()

func setup_attack_controls_text():
	#var shoot_keys = InputMap.action_get_events("shoot")
	var shoot_keys = get_action_bindings_string("shoot")
	$AttackText.text = "Disparar: %s" % [shoot_keys]
func setup_movement_controls_text():
	var move_up_key = get_action_bindings_string("move_up")
	var move_down_key = get_action_bindings_string("move_down")
	var move_left_key = get_action_bindings_string("move_right")
	var move_right_key = get_action_bindings_string("move_left")
	$MoveText.text = "Mover Arriba: %s \n Mover Abajo: %s \n Mover Izquierda: %s \n Mover Derecha: %s \n" % [move_up_key, move_down_key, move_left_key, move_right_key]

func get_action_bindings_string(action_name: String) -> String:
	var events = InputMap.action_get_events(action_name)
	var formatted_inputs: Array[String] = []

	for event in events:
		if event is InputEventKey:
			formatted_inputs.append(event.as_text())
		elif event is InputEventMouseButton:
			formatted_inputs.append(
				_get_mouse_button_name(event.button_index)
			)
		elif event is InputEventJoypadButton:
			formatted_inputs.append(
				"Gamepad %d" % event.button_index
			)
	return " / ".join(formatted_inputs)

func _get_mouse_button_name(button_index: int) -> String:
	match button_index:
		MOUSE_BUTTON_LEFT:
			return "Mouse Left"
		MOUSE_BUTTON_RIGHT:
			return "Mouse Right"
		MOUSE_BUTTON_MIDDLE:
			return "Mouse Middle"
		_:
			return "Mouse %d" % button_index
