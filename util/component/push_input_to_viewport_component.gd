@tool
extends Component
class_name PushInputToViewportComponent
## A [Component] forwards input to viewport.
## Expects [member parent] to be a [MeshInstance3D] and it to have a 

#region Member

@export var sub_viewport: SubViewport
@export var area_3d: Area3D

@onready var mesh_size: Vector2 = (parent.mesh as QuadMesh).size
var is_mouse_inside: bool = false
var last_event_pos: Vector2 = Vector2.ZERO
var last_event_time: float = -1.0

## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
	return "MeshInstance3D"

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

#region Push Input

func _connect_signals() -> void:
	area_3d.input_event.connect(_on_area_3d_input_event)
	area_3d.mouse_exited.connect(_on_area_3d_mouse_exited)


func _on_area_3d_mouse_exited() -> void:
	is_mouse_inside = false
	sub_viewport.push_input(InputEventMouseMotion.new())


func _on_area_3d_input_event(_camera: Node, event: InputEvent, event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	var local_pos: Vector3 = parent.to_local(event_position)

	var screen_pos: Vector2 = Vector2(local_pos.x, -local_pos.y)
	screen_pos.x = (screen_pos.x / mesh_size.x) + 0.5
	screen_pos.y = (screen_pos.y / mesh_size.y) + 0.5
	screen_pos.x *= sub_viewport.size.x
	screen_pos.y *= sub_viewport.size.y

	event.position = screen_pos
	if event is InputEventMouse:
		event.global_position = screen_pos

	if event is InputEventMouseMotion or event is InputEventScreenDrag:
		if not is_mouse_inside:
			event.relative = Vector2.ZERO
		else:
			event.relative = screen_pos - last_event_pos
			event.velocity = event.relative / max(0.001, (Time.get_ticks_msec() / 1000.0) - last_event_time)

	last_event_pos = screen_pos
	last_event_time = Time.get_ticks_msec() / 1000.0
	is_mouse_inside = true

	sub_viewport.push_input(event)



		
	

#endregion
