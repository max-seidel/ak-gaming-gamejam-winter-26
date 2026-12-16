@tool
extends HoverComponent
class_name ForwardActionComponent
## A [Component] that, child to a [CollisionObject3D], calls a provided function on its [member parent] when a action is
## performed while the [CollisionObject3D] is hovered.


#region Member

## Name of the function to be called.
@export var function_name: StringName

## Name action to listen to
@export var action_name: StringName

## If true, calls the function when the action is pressed down
@export var forward_on_pressed: bool = true

## If true, calls the function when the action is released
@export var forward_on_released: bool = false


## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "CollisionObject3D"

#endregion

#region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	if Engine.is_editor_hint():
		return

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if not is_hovered:
		return
	
	if event.is_action(action_name):
		if forward_on_pressed and event.is_pressed():
			_forward_click()
		if forward_on_released and event.is_released():
			_forward_click()


#endregion

#region forward click

func _forward_click() -> void:
	parent.call(function_name)

#endregion
