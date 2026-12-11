extends GameMod
class_name SetPlatformSpawnProbabilityMod
## A [GameMod] that increases (never decreases) the games platform spawn probability to [member platform_spawn_probability].

#region Members

## The probability with which coins are spawned on platforms at [member JumpGameDifficulty.difficulty] [code]0[/code].
@export var start_platform_spawn_probability: float = 0.9
## The probability with which coins are spawned on platforms at [member JumpGameDifficulty.difficulty] [code]1[/code].
@export var end_platform_spawn_probability: float = 0.7

#endregion

## Modifies JumpGameDifficulty to increase coin spawn probability.
func modify_game() -> void:
    JumpGameDifficulty.start_platform_spawning_probability = max(JumpGameDifficulty.start_platform_spawning_probability, start_platform_spawn_probability)
    JumpGameDifficulty.start_platform_spawning_probability = max(JumpGameDifficulty.start_platform_spawning_probability, end_platform_spawn_probability)
