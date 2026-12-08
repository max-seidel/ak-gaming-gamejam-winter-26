extends Node2D
class_name JumpGame

#region constants

const JUMP_GAME_SCENE: PackedScene = preload("uid://ylgugm5a2tac")

#endregion


#region Node Notifications

func _enter_tree() -> void:
	global_position = Vector2.ZERO
	GlobalEventBus.reload_jump_game.connect(reload_jump_game)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region

func reload_jump_game() -> void:
	GlobalEventBus.reload_jump_game.disconnect(reload_jump_game)
	var new_jump_game: JumpGame = JUMP_GAME_SCENE.instantiate()
	Game.reload_jump_game()
	add_sibling(new_jump_game)
	Game.trigger_game_loaded()
	queue_free()

#endregion
