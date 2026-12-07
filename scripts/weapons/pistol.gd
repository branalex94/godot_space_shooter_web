extends Weapon

#var bullet_scene: PackedScene = preload("res://prefabs/bullet.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot(final_position: Vector2):
	var dir = (final_position - global_position).normalized()
	spawn_bullet(global_position, dir)
