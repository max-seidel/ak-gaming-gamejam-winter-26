extends CenterContainer
class_name GameOverScreen
## Screen that shows up on GameOver

#region Members

## The Label to write the score into
@export var score_label: Label

#endregion

#region Node Notifications

func _enter_tree() -> void:
	visible = Game.is_game_over
	Game.game_over.connect(_on_game_over)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Game Over

func _on_game_over() -> void:
	visible = true

	score_label.text = str(int(Game.score))

#endregion
