@tool
@abstract
extends Component
class_name OnPressedActionComponent
## A base class for components, child to any [BaseButton].
## Allows implementing specific actions when the [BaseButton] is pressed.

#region Members

## Enforces the [Component]'s parent to be a [BaseButton].
func get_required_parent_class() -> String:
    return "BaseButton"

#endregion

#region Node Notifications

func _enter_tree() -> void:
    super._enter_tree()
    connect_button_pressed_signal()


func _ready() -> void:
    super._ready()
    pass


func _process(_delta: float) -> void:
    super._process(_delta)
    pass

#endregion

#region Button Pressed Signal

## Connect the [BaseButton] pressed signal, calling [on_button_pressed] when the signal is emitted.
func connect_button_pressed_signal() -> void:
    if Engine.is_editor_hint():
        return
    if parent is BaseButton:
        var button: BaseButton = parent as BaseButton
        button.pressed.connect(on_button_pressed)

## Called when the [BaseButton] is pressed.
## To be overridden by child classes to implement specific actions when the [BaseButton] is pressed.
func on_button_pressed() -> void:
    pass

#endregion