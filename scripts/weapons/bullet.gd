extends Area2D
class_name Bullet
var speed = 400
var direction: Vector2

var dmg := 1

var faction: GameEnums.FACTION

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if owner:
		faction = owner.faction
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalState.pause_state or GlobalState.game_over:
		return
	position += direction * speed * delta
	pass

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
func update_dmg(new_dmg: int):
	dmg = new_dmg

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage") and body.faction != faction:
		body.take_damage(dmg)


func _on_area_entered(area: Area2D) -> void:
	if area.has_method("take_damage") and area.faction != faction:
		area.take_damage(dmg)
		queue_free()
	pass # Replace with function body.
