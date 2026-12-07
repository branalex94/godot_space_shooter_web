extends Label

var current_score := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalEventBus.enemy_died.connect(on_enemy_dead)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func update_score(score: int):
	current_score = score

func update_score_text():
	var score_text = "Score: {player_score}"
	var formatted_text = score_text.format({"player_score": current_score})
	text = formatted_text

func on_enemy_dead(enemy: EnemyEntity):
	current_score += enemy.score_on_defeat
	update_score_text()
