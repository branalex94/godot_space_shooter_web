extends Node2D
class_name Weapon

var bullet_scene: PackedScene = preload("res://scenes/weapons/bullet.tscn")

@export var fire_rate := 0.2 # segundos entre disparos
var can_shoot := true
var ammo := 10

var bullet_dmg: int

var collision_layers = {
	"player": 1,
	"enemy": 2
}

var faction: GameEnums.FACTION

var current_layer = collision_layers.get("enemy")

@onready var cooldown: Timer = $CooldownTimer

func _ready():
	cooldown.one_shot = true
	cooldown.wait_time = fire_rate
	cooldown.timeout.connect(Callable(self, "_on_cooldown_finished"))

func set_current_layer(layer):
	current_layer = collision_layers.get(layer)

func update_fire_rate(new_fire_rate: float):
	cooldown.wait_time = new_fire_rate
	
func update_bullet_dmg(new_dmg: int):
	bullet_dmg = new_dmg

func try_shoot(direction):
	if not can_shoot:
		return
	#if ammo <= 0:
	#	return
	#ammo -= 1
	shoot(direction)
	can_shoot = false
	cooldown.start()

func shoot(mouse_position):
	# instancia bala
	pass

func spawn_bullet(origin: Vector2, direction: Vector2):
	var bullet_instance: Bullet = bullet_scene.instantiate()
	var bullet_spawn_node = get_tree().get_first_node_in_group("level")
	bullet_instance.faction = faction
	if bullet_dmg:
		bullet_instance.update_dmg(bullet_dmg)
	bullet_spawn_node.add_child(bullet_instance)
	set_bullet_path(bullet_instance, direction, origin)
	if(current_layer):
		bullet_instance.set_collision_mask_value(current_layer, true)

func set_bullet_path(bullet_instance, direction, origin):
	bullet_instance.direction = direction
	bullet_instance.global_position = origin

func _on_cooldown_finished() -> void:
	can_shoot = true
	pass # Replace with function body.
