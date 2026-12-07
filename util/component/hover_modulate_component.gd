@tool
extends Component
class_name HoverModulateComponent
## A [Component] that modulates a list of [MeshInstance3D]s when it's [member parent] is hovered, [br]
## using [signal CollisionObject.mouse_on] and [signal CollisionObject.mouse_off]. [member parent] must be a [CollisionObject3D]

# region Constant

const MODULATE_MATERIAL: Material = preload("uid://ctoq2cj4d0f2m")

# endregion

# region Member

## The color that is modulated with.
@export_color_no_alpha() var modulate_color: Color = Color.WHITE
## The intensity with which the [member modulate_color] is multiplied.
@export var modulate_intensity: float = 1.0

## Returns [member modulate_color] * [member modulate_intensity]
var _modulate: Vector3:
	get():
		if _is_hovered:
			return modulate_intensity * Vector3(modulate_color.r, modulate_color.g, modulate_color.b)
		return Vector3.ONE

## The list of [Nodes]s that will be recursively searched for [MeshInstance3D]s that will be modulated
@export var search_nodes: Array[Node]

## The list of [MeshInstance3D]s filled from searching [member search_nodes]
var _modulate_meshes: Array[MeshInstance3D]

## Whether [member parent] is currently hovered. On change calls [method _update_modulate()].
var _is_hovered: bool = false :
	set(new_is_hovered):
		_is_hovered = new_is_hovered
		_update_modulate()

## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "CollisionObject3D"

# endregion

# region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	if Engine.is_editor_hint():
		return
	_connect_signals()
	_populate_modulate_meshes()

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


# endregion

# region Connect Signals and Populate meshes

## Connect mouse down and up signals
func _connect_signals() -> void:
	(parent as CollisionObject3D).mouse_entered.connect(func() -> void: _is_hovered = true)
	(parent as CollisionObject3D).mouse_exited.connect(func() -> void: _is_hovered = false)


## Recursively searches all [member search_nodes] for [MeshInstance3D]s and puts them into [member _modulate_meshes]
func _populate_modulate_meshes() -> void:
	var stack: Array[Node] = search_nodes.duplicate()
	while not stack.is_empty():
		var current_node: Node = stack.pop_back()
		if current_node is MeshInstance3D:
			_modulate_meshes.append(current_node)
		
		stack.append_array(current_node.get_children())

# endregion

# region Modulate

## According to [member _is_hovered] sets the modulate material as overlay
func _update_modulate() -> void:
	for mesh_instance: MeshInstance3D in _modulate_meshes:
		if _is_hovered:
			mesh_instance.material_overlay = MODULATE_MATERIAL
			mesh_instance.set_instance_shader_parameter(&"self_modulate", _modulate)
		else:
			mesh_instance.material_overlay = null

# endregion