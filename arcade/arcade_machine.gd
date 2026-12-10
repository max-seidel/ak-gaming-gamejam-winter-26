extends Node3D
class_name ArcadeMachine

#region Members

## The region focused on the cartridge insertion
@export var cartridge_region: ArcadeRegion

## The anchor for the [member cartridge_region] focus
@export var cartridge_region_camera_anchor: Marker3D

#endregion

#region Node Notifications

func _enter_tree() -> void:
	_overwrite_anchor()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region assign anchor

func _overwrite_anchor() -> void:
	cartridge_region.marker = cartridge_region_camera_anchor

#endregion