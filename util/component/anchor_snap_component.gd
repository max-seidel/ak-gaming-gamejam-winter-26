@tool
extends Component
class_name AnchorSnapComponent
## A [Component] that snaps (or interpolates) its [member parent] towards a [Marker3D], provided by an autoloads signal.

# region Member

## The name of the Autoload that holds the signal that is being connected to, to listen for anchor updates.
@export var autoload_name: StringName :
    set(new_autoload_name):
        autoload_name = new_autoload_name
        update_configuration_warnings()

## Shortcut for getting Autoload that holds the signal.
var _autoload: Node :
    get():
        if autoload_name == &"":
            return null
        return get_node_or_null("/root/" + String(autoload_name))

## The name of the Signal held by the [member _signal_autoload]
@export var updated_anchor_signal_name: StringName :
    set(new_updated_anchor_signal_name):
        updated_anchor_signal_name = new_updated_anchor_signal_name
        update_configuration_warnings()
        

## The time it takes for the [member parent] to animate towards the anchor.
@export var animation_duration: float = 1.0


## Enforces the [Component]'s parent to be a [Node2D].
func get_required_parent_class() -> String:
    return "Node3D"

# endregion

# region Node Notifications

func _enter_tree() -> void:
    super._enter_tree()
    if Engine.is_editor_hint():
        return
    _connect_updated_anchor_signal()


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

# endregion

# region Anchor Signal

## Connects the Autoloads signal to [method ]
func _connect_updated_anchor_signal() -> void:
    if not _autoload.has_signal(updated_anchor_signal_name):
        printerr("Failed to locate signal %s on autoload %s" % [updated_anchor_signal_name, _autoload])
        return
    
    _autoload.connect(updated_anchor_signal_name, _on_updated_anchor)

# endregion

# region Anchor Snapping

## Connected to Autoloads signal on enter tree, called every time the anchor updates.
func _on_updated_anchor(new_anchor: Marker3D) -> void:
    if animation_duration <= 0.0:
        (parent as Node3D).global_position = new_anchor.global_position
        (parent as Node3D).global_rotation = new_anchor.global_rotation
    
    var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE).set_parallel()
    tween.tween_property(parent, "global_position", new_anchor.global_position, animation_duration)
    tween.tween_property(parent, "global_rotation", new_anchor.global_rotation, animation_duration)

# endregion

# region Editor warnings

## Issues a warning for the Scene Tree if the [Component] has not [member parent_path] assigned
func _get_configuration_warnings() -> PackedStringArray:
    var warnings: PackedStringArray
    if autoload_name == &"":
        warnings.append("autoload_name is not set")
    if updated_anchor_signal_name == &"":
        warnings.append("updated_anchor_signal_name is not set")
    return warnings

# endregion
