@tool
extends OnPressedActionComponent
class_name OnPressedQuitGameComponent
## A [OnPressedActionComponent] that quits the game when the [BaseButton] is pressed.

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

## Called when the [BaseButton] is pressed. Quits the game.
func on_button_pressed() -> void:
    quit_game()

# endregion

# region Quit Game

## Quits the game.
func quit_game() -> void:
    get_tree().quit()

# endregion