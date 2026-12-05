extends Node2D
class_name PlatformSpawner
## Responsible for spawning platforms randomly between [member from] and [member to].

## Forms a line with [member to], along which platforms get spawned randomly.
@export var from: Marker2D
##Formas a line with [member from], along which platforms get spawned randomly.
@export var to: Marker2D

# region Node Notifications

func _enter_tree() -> void:
	pass


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

# endregion
