extends Area3D
class_name GameScreen

#region Constants

const GRAYSCALE_MATERIAL: Material = preload("uid://ck5813lcnh2en")

#endregion

#region Members

@export var screen: MeshInstance3D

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
	JumpGameDifficulty.reloaded_mods.connect(_update_screen_color)

#endregion

#region Update Screen color

func _update_screen_color() -> void:
	screen.set_material_overlay(null if JumpGameDifficulty.is_color_screen else GRAYSCALE_MATERIAL)
	
#endregion
