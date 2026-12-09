extends GameMod
class_name AddPlatformMod
## A [GameMod] that increases (never decreases) the games coin spawn probability to [member coin_spawn_probability].

#region Members

## The platform to be added.
@export var platform_scene: PackedScene

## The weight with which the platform spawns, relative to all others.
@export var weight: float = 1.0

#endregion

## Modifies JumpGameDifficulty to increase coin spawn probability.
func modify_game() -> void:
    JumpGameDifficulty.add_platform_to_pool(platform_scene, weight)
