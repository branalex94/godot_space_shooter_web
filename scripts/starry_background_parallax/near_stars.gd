extends ParallaxLayer

@export var speed := 50.0
@export var star_size := 2.0
@export var alpha := 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += speed * delta
	pass
