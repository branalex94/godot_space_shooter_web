extends Node

@export var enemy_scene: PackedScene

var enemy_weapon_scene = preload("res://scenes/weapons/pistol.tscn")

var enemies: Array = []

var enemy_limit := 5

var target: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalEventBus.enemy_died.connect(on_enemy_died)
	$EnemySpawnTimer.timeout.connect(_on_enemy_spawn_timer_timeout)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_spawn():
	$EnemySpawnTimer.start()
	
func stop_spawn():
	$EnemySpawnTimer.stop()

func on_enemy_died(enemy):
	enemies.erase(enemy)

func _on_enemy_spawn_timer_timeout() -> void:
	spawn_enemy()

func set_target(current_target: Node2D):
	target = current_target

func spawn_enemy():
	if target:
		if enemies.size() >= enemy_limit:
			return
		var enemy_instance: EnemyEntity = enemy_scene.instantiate()
		enemy_instance.weapon_scene = enemy_weapon_scene
		enemy_instance.target = target
		var spawn_point = $EnemiesSpawnPoints.get_children().pick_random()
		if spawn_point:
			spawn_point.add_child(enemy_instance)
			enemies.append(enemy_instance)
