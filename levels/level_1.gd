extends LevelManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalState.game_over_signal.connect(on_game_over)
	start_level()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_game_over():
	$EnemySpawner.stop_spawn()

func start_level():
	$EnemySpawner.set_target($Player)
	$EnemySpawner.start_spawn()
	$PowerUpSpawner.start_spawn()
