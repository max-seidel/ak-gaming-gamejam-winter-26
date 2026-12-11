extends Area3D
class_name GameScreen

#region Constants

const GRAYSCALE_MATERIAL: Material = preload("uid://ck5813lcnh2en")

#endregion

#region Members

@export var screen: MeshInstance3D

@export var viewport: Viewport

#endregion

#region Node Notifications

func _enter_tree() -> void:
	_connect_signals()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Connect Signals

func _connect_signals() -> void:
	_update_screen_color()
	JumpGameDifficulty.reloaded_mods.connect(_update_screen_color)

#endregion

#region Update Screen color

func _update_screen_color() -> void:
	screen.set_instance_shader_parameter("color_enabled", JumpGameDifficulty.is_color_screen)
	
#endregion
