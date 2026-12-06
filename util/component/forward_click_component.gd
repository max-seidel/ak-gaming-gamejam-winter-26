@tool
extends Component
class_name ForwardClickComponent
## A [Component] that, child to a [CollisionObject3D], calls a provided function on its [member parent] when the mouse is clicked, if the [CollisionObject3D] is hovered at the time.


# region Member

## Function call receiver
@export var call_receiver: Node

## Name of the function to be called.
@export var function_name: StringName

## Whether [member parent] is currently hovered.
var _is_hovered: bool = false :
	set(new_is_hovered):
		_is_hovered = new_is_hovered


## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "CollisionObject3D"

# endregion

# region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	connect_signals()

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if not _is_hovered:
		return
	
	if not event is InputEventMouseButton:
		return
	if (event as InputEventMouseButton).is_action("click"):
		_forward_click()


# endregion

# region Connect Signals

## Connect mouse entered exited signals
func connect_signals() -> void:
	(parent as CollisionObject3D).mouse_entered.connect(func() -> void: _is_hovered = true)
	(parent as CollisionObject3D).mouse_exited.connect(func() -> void: _is_hovered = false)

# endregion

# region forward click

func _forward_click() -> void:
	call_receiver.call(function_name)

# endregion
