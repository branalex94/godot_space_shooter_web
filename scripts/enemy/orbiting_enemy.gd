class_name OrbitingEnemy
extends EnemyEntity


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_current_entity_bullet_dmg(5)
	super._ready()


func handle_transition():
	enter_orbit()
	return

func enter_orbit():
	state = State.MOVEMENT_BEHAVIOR
	orbit_center = target.global_position
	var offset = global_position - orbit_center
	angle = offset.angle()
	orbit_radius = offset.length()  # ← sincroniza el radio real

func handle_movement_behavior(delta):
	orbit_center = orbit_center.lerp(target.global_position, 6 * delta)
	angle += orbit_speed * delta
	var offset := Vector2(
		cos(angle),
		sin(angle)
	) * orbit_radius
	var target_pos = orbit_center + offset
	global_position = global_position.lerp(target_pos, 8 * delta)
