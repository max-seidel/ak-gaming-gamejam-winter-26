extends RigidBody3D
class_name Parcel
## The in world [Parcel] spawned and destroyed to reveal the cartridge.

#region Members

signal parcel_destroyed()

@export var cartridge: Cartridge

@export var a: AudioStreamPlayer

#endregion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


## Called when the parcel is destroyed to reveal the cartridge
func destroy_parcel() -> void:
	if ArcadeRegion.current_region.region != "parcel_cartridge":
		return
	a.play()
	cartridge.global_position = global_position
	cartridge.set_cartridge_enabled(true)
	parcel_destroyed.emit()
	queue_free()
	
