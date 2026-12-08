extends GameMod
class_name ColorScreenMod
## A [GameMod] that increases (never decreases) the games coin spawn probability to [member coin_spawn_probability].


## Modifies JumpGameDifficulty to increase coin spawn probability.
func modify_game() -> void:
	
	JumpGameDifficulty.is_color_screen = true
