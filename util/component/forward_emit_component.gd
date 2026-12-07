@tool
extends Component
class_name ForwardEmitComponent
## A [Component] that listens for a signal emitted by its [member parent], and forwards it to a signal provided by an autoload.

#region Member

## The name of the Autoload that holds the signal that is being connected to, to listen for anchor updates.
@export var autoload_name: StringName :
	set(new_autoload_name):
		autoload_name = new_autoload_name
		update_configuration_warnings()

## Shortcut for getting Autoload that holds the signal.
var _autoload: Node :
	get():
		if autoload_name == &"":
			return null
		return get_node_or_null("/root/" + String(autoload_name))

## The name of the Signal held by the [member _signal_autoload]
@export var autoload_signal_name: StringName :
	set(new_autoload_signal_name):
		autoload_signal_name = new_autoload_signal_name
		update_configuration_warnings()

## The name of the Signal held by the [member _signal_autoload]
@export var parent_signal_name: StringName :
	set(new_parent_signal_name):
		parent_signal_name = new_parent_signal_name
		update_configuration_warnings()


## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "Node3D"

## The parameter forwarded through the signal
@export var param: Variant

#endregion

#region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	if Engine.is_editor_hint():
		return
	_connect_signals()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Connect Signals

## Connects the Autoloads signal to [method ]
func _connect_signals() -> void:
	if not _autoload.has_signal(autoload_signal_name):
		printerr("Failed to locate signal %s on autoload %s" % [autoload_signal_name, _autoload])
		return
	if not parent.has_signal(parent_signal_name):
		printerr("Failed to locate signal %s on parent %s" % [parent_signal_name, parent])
		return

	var parsed_param: Variant = param if not param is NodePath else get_node(param)
	if parsed_param == null:
		parent.connect(parent_signal_name, Signal(_autoload, autoload_signal_name).emit)
	else:
		parent.connect(parent_signal_name, Signal(_autoload, autoload_signal_name).emit.bind(parsed_param))
#endregion

#region Editor warnings

## Issues a warning for the Scene Tree if the [Component] has not [member parent_path] assigned
func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray
	if autoload_name == &"":
		warnings.append("autoload_name is not set")
	if autoload_signal_name == &"":
		warnings.append("autoload_signal_name is not set")
	if parent_signal_name == &"":
		warnings.append("parent_signal_name is not set")
	return warnings

#endregion
