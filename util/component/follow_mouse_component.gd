@tool
extends Component
class_name FollowMouseComponent
## A [Component] that makes [member parent] follows the position where a ray from camera through cursor intersects.

# region Member

## Which objects the ray collides with to guide the z-depth while following
@export_flags_3d_physics() var ray_collision_mask: int = 1


## Whether the [memer parent] is currently following the cursor
@export var is_following: bool = false

## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "Node3D"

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
	follow()

# endregion

# region follow cursor

## Called every physics frame to set the position of [member parent] the cursor position
func follow() -> void:
	if not is_following:
		return
	
	(parent as Node3D).global_position = _get_follow_position()
	
	
## Returns the position to follow, by doing a raycast
func _get_follow_position() -> Vector3:
	var space_state: PhysicsDirectSpaceState3D = (parent as Node3D).get_world_3d().direct_space_state
	var camera: Camera3D = get_viewport().get_camera_3d()
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()

	var origin: Vector3 = camera.project_ray_origin(mouse_pos)
	var end: Vector3 = origin + camera.project_ray_normal(mouse_pos) * 10.0
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(origin, end)
	query.collision_mask = ray_collision_mask
	query.exclude = [(parent as CollisionObject3D).get_rid()]

	var result: Dictionary = space_state.intersect_ray(query)
	if result:
		return result["position"] - 0.2*(end - origin).normalized()
	return end - 0.2*(end - origin).normalized()

# endregion
