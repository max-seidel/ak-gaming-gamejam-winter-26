extends Node3D
class_name ParcelWithCartridge
## Is spawned by [PackageSpawner] and contains both [Parcel] and Cartridge.
## Exports references to both of those.

#region

## Reference to in world Parcel
@export var parcel: Parcel

## Reference to in world Cartridge
@export var cartridge: Cartridge

#region Node Notifications

func _enter_tree() -> void:
	pass


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion
