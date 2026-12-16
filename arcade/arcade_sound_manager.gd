extends Node
class_name ArcadeSoundManager
## Subscribes to signals and plays its [AutioStreamPlayer] nodes when they fire

#region Node Notifications

@export var change_camera_anchor_steam: AudioStreamPlayer

func _enter_tree() -> void:
    GlobalEventBus.current_region_changed.connect(func() -> void: change_camera_anchor_steam.play())


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion
