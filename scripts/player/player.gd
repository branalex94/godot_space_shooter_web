extends Area2D
class_name Player

enum PlayerState {
	Moving,
	Idle,
}

enum MovementDirection {
	Up,
	Down,
	Left,
	Right
}

@export var weapon_scene: PackedScene

@export var SPEED := 200

@export var rotation_speed := 10.0;

var weapon: Weapon

var current_movement_direction: MovementDirection = MovementDirection.Up
var current_player_state: PlayerState = PlayerState.Idle

var default_position = position;

var faction: GameEnums.FACTION = GameEnums.FACTION.PLAYER

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	equip_weapon(weapon_scene)
	pass
func apply_powerup(modifier: float, duration, type: GameEnums.PowerUpTypes):
	match type:
		GameEnums.PowerUpTypes.IncShootingSpeed:
			apply_shoot_speedup_multiplier(modifier, duration)
		GameEnums.PowerUpTypes.HealUp:
			apply_heal_up(modifier)

func apply_shoot_speedup_multiplier(modifier, duration):
	if weapon:
		weapon.update_fire_rate(weapon.fire_rate / modifier)
		await get_tree().create_timer(duration).timeout
		weapon.update_fire_rate(weapon.fire_rate * modifier)

func equip_weapon(scene):
	#if scene:
		#scene.queue_free()

	if scene == null:
		return

	weapon = scene.instantiate()
	weapon.faction = faction
	add_child(weapon)

	#weapon.setup(self) # opcional pero recomendado


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalState.pause_state or GlobalState.game_over:
		return
	handle_movement(delta)
	handle_shoot()
	
	var dir = global_position.direction_to(get_global_mouse_position())
	rotation = dir.angle() + PI / 2

func handle_shoot():
	var is_shooting = Input.is_action_pressed("shoot")
	if is_shooting:
		shoot()

func handle_movement(delta):
	var is_moving_up = Input.is_action_pressed("move_up")
	var is_moving_down = Input.is_action_pressed("move_down")
	var is_moving_left = Input.is_action_pressed("move_left")
	var is_moving_right = Input.is_action_pressed("move_right")
	
	var reset_key = Input.is_key_pressed(KEY_BACKSPACE)
	if reset_key:
		#position = default_position
		var bullets = get_tree().get_nodes_in_group("bullets")
		for bullet in bullets:
			bullet.queue_free()
	if is_moving_up:
		move_up(delta)
	if is_moving_down:
		move_down(delta)
	if is_moving_left:
		move_left(delta)
	if is_moving_right:
		move_right(delta)
	else:
		idle_state()

func move_up(delta):
	current_movement_direction = MovementDirection.Up
	current_player_state = PlayerState.Moving
	position.y = position.y - SPEED * delta

func move_down(delta):
	current_movement_direction = MovementDirection.Down
	current_player_state = PlayerState.Moving
	position.y = position.y + SPEED * delta
	
func move_left(delta):
	current_movement_direction = MovementDirection.Left
	current_player_state = PlayerState.Moving
	position.x = position.x - SPEED * delta

func move_right(delta):
	current_movement_direction = MovementDirection.Right
	current_player_state = PlayerState.Moving
	position.x = position.x + SPEED * delta

func idle_state():
	current_player_state = PlayerState.Idle

func shoot():
	if weapon:
		weapon.try_shoot(get_global_mouse_position())

func apply_heal_up(heal_value: float):
	$HealthComponent.heal(int(heal_value))
	PlayerGlobalState.heal(int(heal_value))

func take_damage(dmg: int):
	$HealthComponent.take_dmg(dmg)
	PlayerGlobalState.take_dmg(dmg)
