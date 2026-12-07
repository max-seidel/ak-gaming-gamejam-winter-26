@tool
extends Component
class_name WrapPositionComponent
## A [Component] that wraps its parent transform to be within the provided bounds.

# region Member

@export var limit: Rect2:
	set(new_limit):
		limit = new_limit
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
	wrap_inside_limit()

# endregion

# region Bump up

func wrap_inside_limit() -> void:
	if (parent as Node2D).global_position.x < limit.position.x:
		(parent as Node2D).global_position.x += limit.size.x
		(parent as Node2D).reset_physics_interpolation()
	if (parent as Node2D).global_position.x > limit.end.x:
		(parent as Node2D).global_position.x -= limit.size.x
		(parent as Node2D).reset_physics_interpolation()

	if (parent as Node2D).global_position.y < limit.position.y:
		(parent as Node2D).global_position.y += limit.size.y
		(parent as Node2D).reset_physics_interpolation()
	if (parent as Node2D).global_position.y > limit.end.y:
		(parent as Node2D).global_position.y -= limit.size.y
		(parent as Node2D).reset_physics_interpolation()
		
	

# endregion
