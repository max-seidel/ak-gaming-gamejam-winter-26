extends StaticBody2D
class_name SidesBlocker


#region Node Notifications

func _enter_tree() -> void:
	JumpGameDifficulty.reloaded_mods.connect(func() -> void: if not JumpGameDifficulty.get_sides_blocked(): queue_free())


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion
