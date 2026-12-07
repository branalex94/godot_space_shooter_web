extends Node

var power_up_options: Array[PackedScene] = [
	preload("res://scenes/power_ups/shooting_speedup.tscn"),
	preload("res://scenes/power_ups/heal.tscn")
]

var active_powerups: Array = []
var power_up_limit := 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PowerUpSpawnTimer.wait_time = 5.0
	$PowerUpSpawnTimer.timeout.connect(_on_power_up_spawn_timer_timeout)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_spawn():
	$PowerUpSpawnTimer.start()

func _on_power_up_spawn_timer_timeout() -> void:
	spawn_power_up()

func spawn_power_up():
	if active_powerups.size() >= power_up_limit:
		return
	var spawn_point: Node = $PowerUpSpawnPoints.get_children().pick_random()
	if spawn_point:
		if spawn_point.get_children().size() > 0:
			return
		var pick_power_up_from_options_array = power_up_options.pick_random()
		if not pick_power_up_from_options_array:
			return
		var power_up_instance: PowerUp = pick_power_up_from_options_array.instantiate()
		spawn_point.add_child(power_up_instance)
		power_up_instance.start_dissapear_timer()
