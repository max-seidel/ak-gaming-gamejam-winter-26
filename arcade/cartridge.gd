extends RigidBody3D
class_name Cartridge
## Represents the in world [Cartridge] that is picked up, dragged around and slotted into the machine. [br]

#region Member

## The cartridge data
@export var data: CartridgeData 

## A child [FollowMouseComponent]
@export var follow_mouse_component: FollowMouseComponent

## The reference to the Cartridge Thumbnail
@export var cartridge_sticker_mesh: MeshInstance3D

@export var cart_insert: AudioStreamPlayer

## The [CartridgeSlot] the cartridge is currently slot into
var current_cartridge_slot: CartridgeSlot

#endregion

#region Node Notifications

func _enter_tree() -> void:
	set_cartridge_enabled(false)
	_set_sticker_texture(data.thumbnail)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	try_putting_down(event)

#endregion

#region Pick up / Set down

func pick_up() -> void:
	if current_cartridge_slot:
		current_cartridge_slot.take_out_of_cartridge_slot(self)
	follow_mouse_component.is_following = true
	freeze = true


func try_putting_down(event: InputEvent) -> void:
	if event.is_action("click") and event.is_released():
		put_down()


func put_down() -> void:
	if not follow_mouse_component.is_following:
		return
	follow_mouse_component.is_following = false
	
	freeze = false
	try_inserting_into_slot()
	

func try_inserting_into_slot() -> void:
	var hovered_cartridge_slots: Array[CollisionObject3D] = HoverComponent.hovered_bodies.filter(func(body: CollisionObject3D) -> bool: return body is CartridgeSlot)
	if hovered_cartridge_slots.is_empty():
		return
	
	var shortest_distance_squared: float = INF
	var closest_hovered_cartridge_slot: CartridgeSlot = null
	for hovered_cartridge_slot: CartridgeSlot in hovered_cartridge_slots:
		var distance_squared: float = hovered_cartridge_slot.global_position.distance_squared_to(self.global_position)
		if distance_squared >= shortest_distance_squared:
			continue
		shortest_distance_squared = distance_squared
		closest_hovered_cartridge_slot = hovered_cartridge_slot as CartridgeSlot
		
	closest_hovered_cartridge_slot.slot_into_cartridge_slot(self)
	cart_insert.play()

#endregion

#region Cartridge movement

## Enables or disables physics for the cartridge (usually until parcel is destroyed)
func set_cartridge_enabled(enabled: bool) -> void:
	visible = enabled
	process_mode = PROCESS_MODE_ALWAYS if enabled else PROCESS_MODE_DISABLED
	reset_physics_interpolation()	

#endregion

#region Cartridge Look

func _set_sticker_texture(texture: Texture2D) -> void:
	var material: ShaderMaterial = cartridge_sticker_mesh.get_surface_override_material(0).duplicate()
	material.set_shader_parameter("texture_albedo", texture)
	cartridge_sticker_mesh.set_surface_override_material(0, material)

#endregion
