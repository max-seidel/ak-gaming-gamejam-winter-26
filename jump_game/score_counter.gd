extends Node2D
class_name ScoreCounter
## Counts up [member Game.score] based on how it moves and offer additional methods for modifying the score


## Saves the last height, at which one score has been attributed.
@onready var _last_height: float = global_position.y

## The height difference that warrants one score point
@export var score_height: float = 5.0

# region Node Notifications

func _enter_tree() -> void:
	pass


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	increase_score()

# endregion

# region Score

## Called every physics frame to check if the change in height warrants a score increase
func increase_score() -> void:
	var height_difference: float = global_position.y - _last_height
	if height_difference >= 0.0:
		return
	_last_height = global_position.y
	
	Game.score += height_difference / score_height
	

# endregion