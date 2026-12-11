extends GameMod
class_name IncreaseJumpHeightMod
## A [GameMod] that multiplies the current jump height

#region Members

## The jump height factor.
@export var jump_velocity_factor: float = 1.0;

#endregion

## Modifies JumpGameDifficulty to increase coin spawn probability.
func modify_game() -> void:
    JumpGameDifficulty.jump_velocity *= jump_velocity_factor;
