extends GameMod
class_name SetSideBlockingMod
## A [GameMod] that sets whether the sides are are blocked.

#region Members

## The jump height factor.
@export var enable_side_blocking: bool = true;

#endregion


func modify_game() -> void:
    JumpGameDifficulty.sides_blocked = enable_side_blocking;
