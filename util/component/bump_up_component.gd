@tool
extends Component
class_name BumpUpComponent
## A [Component] that follows a [Node2D] ([member follow]) vertically, but only upwards, not following downwards.

# region Member

## The [Node2D] that bumps up this [BumpUpComponent]s parent.
@export var follow: Node2D : 
	set(new_follow):
		follow = new_follow
		update_configuration_warnings()

## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "Node2D"

# endregion

# region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	bump_up_spawner()

# endregion

# region Bump up

func bump_up_spawner() -> void:
	if parent.global_position.y <= follow.global_position.y:
		return

	parent.global_position.y = follow.global_position.y

# endregion

# region Editor warnings

## Issues a warning for the Scene Tree if the [Component] has not [member parent_path] assigned
func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray
	if not follow:
		warnings.append("follow is null")
	elif not TypeCheck.is_of_super_type(parent, "Node2D"):
		warnings.append("follow is not {0}".format(["Node2D"]))
	return warnings

# endregion
