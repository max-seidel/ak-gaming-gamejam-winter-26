@tool
extends OnPressedActionComponent
class_name OnPressedLoadSceneComponent
## A [OnPressedActionComponent] that loads a scene when the [BaseButton] is pressed.

# region Members

## The path to the scene to load when the [BaseButton] is pressed.
@export_file("*.tscn") var scene: String

# endregion

# region Node Notifications

func _enter_tree() -> void:
    super._enter_tree()
    pass


func _ready() -> void:
    super._ready()
    pass


func _process(_delta: float) -> void:
    super._process(_delta)
    pass

# endregion

# region Button Pressed Signal

## Called when the [BaseButton] is pressed. Loads the scene defined in [member scene].
func on_button_pressed() -> void:
    load_scene()

# endregion

# region Load Scene

## Loads the scene defined in [member scene] after a delay defined in [member delay].
func load_scene() -> void:
    if not scene.is_empty():
        print("Loading scene: {0}".format([scene]))
        get_tree().change_scene_to_file(scene)

# endregion

# region Editor warnings

## Issues a warning for the Scene Tree if the [OnPressedLoadSceneComponent] has not [member scene] assigned
func _get_configuration_warnings() -> PackedStringArray:
    var warnings: PackedStringArray
    if not scene:
        warnings.append("scene is null")
    return warnings

# endregion