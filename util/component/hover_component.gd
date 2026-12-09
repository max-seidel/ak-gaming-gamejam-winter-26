@tool
extends Component
class_name HoverComponent
## A [Component] that detects when it's [member parent] is hovered,
## using [signal CollisionObject.mouse_on] and [signal CollisionObject.mouse_off]. [br]
## [member parent] must be a [CollisionObject3D]


#region Member

signal is_hovered_changed()

## Whether [member parent] is currently hovered. On change calls [method _update_modulate()].
var is_hovered: bool = false :
	set(new_is_hovered):
		if is_hovered == new_is_hovered:
			return
		is_hovered = new_is_hovered
		is_hovered_changed.emit()

## The instances currently in tree, used to make raycast every frame only once.
static var instances: Array[HoverComponent]

## This frames collisions with the raycast
static var hovered_bodies: Array[CollisionObject3D]

## The position at which the hovering was detected
static var hovered_bodies_positions: Dictionary[CollisionObject3D, Vector3]

## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "CollisionObject3D"

#endregion

#region Node Notifications

func _enter_tree() -> void:
	super._enter_tree()
	if Engine.is_editor_hint():
		return
	instances.append(self)


func _exit_tree() -> void:
	if Engine.is_editor_hint():
		return
	instances.erase(self)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	_set_is_hovered()


#endregion

#region Set Hovered


## Updates hovered objects and assigns [member is_hovered]
func _set_is_hovered() -> void:
	if self == instances[0]:
		update_hovered_bodies()
	if parent is MeshInstance3D:
		print(name, " ", parent.name)
	is_hovered = hovered_bodies.has(parent)
	
	
## Casts a ray from camera and returns all intersecting objects
func update_hovered_bodies() -> void:
	var space_state: PhysicsDirectSpaceState3D = (parent as Node3D).get_world_3d().direct_space_state
	var camera: Camera3D = get_viewport().get_camera_3d()
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()

	var origin: Vector3 = camera.project_ray_origin(mouse_pos)
	var end: Vector3 = origin + camera.project_ray_normal(mouse_pos) * 10.0
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true
	query.collide_with_bodies = true

	hovered_bodies = []
	hovered_bodies_positions = {}
	
	var excluded_rids: Array[RID] = []
		
	while true:
		query.exclude = excluded_rids
		var result: Dictionary = space_state.intersect_ray(query)
		if result.is_empty():
			break
		
		if result.collider is CollisionObject3D:
			hovered_bodies.append(result.collider)
			hovered_bodies_positions[result.collider] =result.position
		excluded_rids.append(result.rid)











