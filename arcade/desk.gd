extends Node3D
class_name Desk

#region Members

## The region focused on the parcel opening
@export var parcel_region: ArcadeRegion

## The anchor for the [member parcel_region] focus
@export var parcel_region_camera_anchor: Marker3D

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
	parcel_region.marker = parcel_region_camera_anchor

#endregion