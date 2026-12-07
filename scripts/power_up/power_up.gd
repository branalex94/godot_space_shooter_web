extends Area2D
class_name PowerUp

#signal activated
#signal deactivated

@export var duration: float = 5.0
@export var dissapear_time := 3.0
var is_powerup_active := false
@export var modifier := 1.5
@onready var deactivate_timer: Timer = $DeactivationTimer
@onready var dissapear_timer: Timer = $DissapearTimer

var type: GameEnums.PowerUpTypes = GameEnums.PowerUpTypes.IncShootingSpeed

func _ready():
	deactivate_timer.one_shot = true
	deactivate_timer.wait_time = duration
	deactivate_timer.timeout.connect(_on_deactivate_timeout)
	dissapear_timer.one_shot = true
	dissapear_timer.wait_time = dissapear_time
	dissapear_timer.timeout.connect(on_dissapear_timer_timeout)

func _process(delta):
	pass
func apply(target):
	pass
func update_powerup_duration(new_duration: float):
	deactivate_timer.wait_time = new_duration

func update_modifier(new_modifier: float):
	modifier = new_modifier

func pickup():
	if is_powerup_active:
		return

	is_powerup_active = true
	hide()
	activate()
	deactivate_timer.start()
	#activated.emit()

func activate():
	# Se sobreescribe en los hijos
	pass

func deactivate():
	# Se sobreescribe en los hijos
	pass

func _on_deactivate_timeout():
	deactivate()
	is_powerup_active = false
	#deactivated.emit()


func _on_area_entered(area: Area2D) -> void:
	if area.has_method("apply_powerup"):
		apply_powerup(area)
	#if area.has_method("pick_powerup"):
	#if area.is_in_group("player"):
	#	pickup()

func apply_powerup(node):
	node.apply_powerup(modifier, duration, type)
	set_collision_mask_value(1, 0)
	hide()
	deactivate_timer.start()
	await deactivate_timer.timeout
	queue_free()

func on_dissapear_timer_timeout():
	queue_free()

func start_dissapear_timer():
	dissapear_timer.start()
