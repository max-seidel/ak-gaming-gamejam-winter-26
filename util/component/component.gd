@tool
@abstract
extends Node
class_name Component
## A base class for all components. 
## Components are used to add functionality to their parent_path node.

# region Members

## Path to the objects parent node
@export_node_path("Node") var parent_path: NodePath:
    set(new_parent_path):
        parent_path = new_parent_path
        update_configuration_warnings()

## Reference to the objects parent node
var parent: Node:
    get():
        return get_node(parent_path)

## Returns the super type the [Component]'s parent must have as a [String]. Empty if no type is enforced.
## To be overridden.
func get_required_parent_class() -> String:
    return ""

# endregion

# region Node Notifications

func _enter_tree() -> void:
    pass


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

# endregion

# region Editor warnings

## Issues a warning for the Scene Tree if the [Component] has not [member parent_path] assigned
func _get_configuration_warnings() -> PackedStringArray:
    var warnings: PackedStringArray
    if not parent_path:
        warnings.append("parent_path is null")
    elif not TypeCheck.is_of_super_type(parent, get_required_parent_class()):
        warnings.append("parent_path is not {0}".format([get_required_parent_class()]))
    return warnings

# endregion