class_name EnemyEntity
extends Area2D

enum State {
	SPAWN,
	MOVE_TO_TARGET,
	ORBIT,
	MOVEMENT_BEHAVIOR
}

var state = State.SPAWN

var hp := 3
var max_hp := 3
var damage_on_contact := 10
var weapon: Weapon

var weapon_scene: PackedScene

var score_on_defeat := 10

@export var move_speed := 200.0
@export var orbit_radius := 300.0
@export var orbit_speed := 1.0
@export var orbit_trigger_distance := 200.0

var orbit_center: Vector2
var angle := 0.0
var target: Node2D

enum MovementModes {
	Orbit
}

var faction: GameEnums.FACTION = GameEnums.FACTION.ENEMY

var current_movement_mode = MovementModes.Orbit

var bullet_dmg: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_health_bar_info()
	if weapon_scene:
		equip_weapon(weapon_scene)
	if target:
		state = State.MOVE_TO_TARGET

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalState.pause_state == true or GlobalState.game_over == true:
		return
	match state:
		State.MOVE_TO_TARGET:
			move_towards_target(delta)
		State.MOVEMENT_BEHAVIOR:
			shoot()
			#look_and_orbit_player(delta)
			handle_movement_behavior(delta)

func setup_health_bar_info():
	$HealthBar.max_value = max_hp
	$HealthBar.current_value = hp

func move_towards_target(delta):
	if target == null:
		return

	var dir: Vector2 = (target.global_position - global_position)
	var distance = dir.length()

	if distance <= orbit_trigger_distance:
		handle_transition()
	dir = dir.normalized()
	global_position += dir * move_speed * delta
	
func handle_transition():
	pass

func equip_weapon(scene):
	#if scene:
		#scene.queue_free()

	if scene == null:
		return

	weapon = scene.instantiate()
	weapon.update_bullet_dmg(bullet_dmg)
	weapon.faction = GameEnums.FACTION.ENEMY
	add_child(weapon)
	weapon.update_fire_rate(5.0)

func update_current_entity_bullet_dmg(dmg: int):
	bullet_dmg = dmg

func take_damage(dmg):
	hp -= dmg
	$HealthBar.update_current(hp)
	if hp <= 0:
		die()
	
func die():
	GlobalEventBus.emit_enemy_dead(self)
	queue_free()
	
func shoot():
	var player: Player = get_tree().get_first_node_in_group("player")
	if weapon and player:
		weapon.set_current_layer("player")
		weapon.try_shoot(player.get_global_position())

func handle_movement_behavior(delta: float):
	pass

func look_at_player():
	if target:
		look_at(target.global_position)

func _on_area_entered(area: Area2D) -> void:
	if area.has_method("take_damage"):
		area.take_damage(damage_on_contact)
		die()
