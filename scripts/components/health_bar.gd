extends Panel

var max_value := 100.0
var current_value := 100.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func update_current(new_current: float):
	current_value = new_current
	update_fill()

func update_maximum(max: float):
	max_value = max

func update_fill():
	$ColorRect.scale.x = current_value / max_value
