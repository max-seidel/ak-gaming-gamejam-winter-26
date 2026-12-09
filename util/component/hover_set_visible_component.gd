@tool
extends HoverComponent
class_name HoverSetVisibleComponent
## A [HoverComponent] that sets a list of [Node3D]s visible when it's [member parent] is hovered.
## using [signal CollisionObject.mouse_on] and [signal CollisionObject.mouse_off]. [member parent] must be a [CollisionObject3D]

#region Members

## The list of [MeshInstance3D]s filled from searching [member search_nodes]
@export var affected_nodes: Array[Node3D]

## If false, will not be set visible, even if hovered.
@export var is_enabled: bool = true:
	set(new_is_enabled):
		if is_enabled == new_is_enabled:
			return
		is_enabled = new_is_enabled
		_update_node_visibility()

#endregion

#region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	if Engine.is_editor_hint():
		return
	_connect_signals()
	_update_node_visibility()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Connect Signals

## Connect mouse down and up signals
func _connect_signals() -> void:
	is_hovered_changed.connect(_update_node_visibility)
	
#endregion

#region Visibility

func _update_node_visibility() -> void:
	for node: Node3D in affected_nodes:
		node.visible = is_hovered and is_enabled

#endregion