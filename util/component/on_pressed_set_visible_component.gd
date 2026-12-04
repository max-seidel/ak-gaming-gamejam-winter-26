@tool
extends OnPressedActionComponent
class_name OnPressedSetVisibleComponent
## A [OnPressedActionComponent] that sets the visibility of the [Node]s defined in [member nodes_to_set_visibility] when the [BaseButton] is pressed.

# region Constants

enum VisibilitySetMode {
    SHOW, ## SHOW: Sets the visibility of the [member nodes_to_set_visibility] to true.
    HIDE, ## HIDE: Sets the visibility of the [member nodes_to_set_visibility] to false.
    TOGGLE, ## TOGGLE: Toggles the visibility of the [member nodes_to_set_visibility], reading the first node's visibility and setting the rest accordingly.
}

# endregion

# region Members

## The mode to set the visibility of the [Node]s defined in [member nodes_to_set_visibility] when the [BaseButton] is pressed.
@export var mode: VisibilitySetMode = VisibilitySetMode.TOGGLE

## The list of [Node]s to set the visibility of when the [BaseButton] is pressed.
@export var nodes_to_set_visibility: Array[Node] = []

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

## Called when the [BaseButton] is pressed. Sets the visibility of the defined [Node]s.
func on_button_pressed() -> void:
    set_visibility()

# endregion

# region Load Scene

## Sets the visibility of the defined [Node]s after a delay defined in [member delay].
func set_visibility() -> void:
    if nodes_to_set_visibility.size() == 0:
        return
    
    var new_visibility: bool = false

    match mode:
        VisibilitySetMode.SHOW:
            new_visibility = true
        VisibilitySetMode.HIDE:
            new_visibility = false
        VisibilitySetMode.TOGGLE:
            new_visibility = not nodes_to_set_visibility[0].visible
    
    for node in nodes_to_set_visibility:
        node.visible = new_visibility

# endregion