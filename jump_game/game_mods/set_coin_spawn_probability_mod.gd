extends GameMod
class_name SetCoinSpawnProbabilityMod
## A [GameMod] that increases (never decreases) the games coin spawn probability to [member coin_spawn_probability].

#region Members

## The probability with which coins are spawned on platforms at [member JumpGameDifficulty.difficulty] [code]0[/code].
@export var start_coin_spawn_probability: float = 0.2
## The probability with which coins are spawned on platforms at [member JumpGameDifficulty.difficulty] [code]1[/code].
@export var end_coin_spawn_probability: float = 0.35

#endregion

## Modifies JumpGameDifficulty to increase coin spawn probability.
func modify_game() -> void:
    JumpGameDifficulty.start_coin_spawning_probability = max(JumpGameDifficulty.start_coin_spawning_probability, start_coin_spawn_probability)
    JumpGameDifficulty.end_coin_spawning_probability = max(JumpGameDifficulty.end_coin_spawning_probability, end_coin_spawn_probability)
