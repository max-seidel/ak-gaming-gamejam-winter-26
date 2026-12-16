extends MarginContainer
class_name JumpGameHud
## Shows both current score and coins during the game

#region Members

## Reference to [Label] containing score
@export var score_label: Label

## Reference to [Label] containing coin count
@export var coin_label: Label

#endregion

#region Node Notifications

func _enter_tree() -> void:
	_connect_signals()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Update labels

## Connects score and coin changed signals to functions for updating labels
func _connect_signals() -> void:
	coin_label.text = str(Game.get_coin_count())
	Game.score_changed.connect(_update_score_label)
	Game.coin_count_changed.connect(_update_coin_label)
	

## Updates the score labels text
func _update_score_label(new_score: int) -> void:
	score_label.text = str(new_score)


## Updates the coin labels text
func _update_coin_label(new_coin_count: int) -> void:
	coin_label.text = str(new_coin_count)

#endregion
