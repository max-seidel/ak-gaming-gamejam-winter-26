@tool
extends Sprite2D
class_name NinePatchRectSprite2D
## A [Sprite2D] that can stretch a sprite just like a [NinePatchRect].

# region Node Notifications

func _enter_tree() -> void:
	set_material(load("uid://6gqhv288euot"))
	set_notify_transform(true)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSFORM_CHANGED:
		get_material().set_shader_param("scale", scale)

# endregion
