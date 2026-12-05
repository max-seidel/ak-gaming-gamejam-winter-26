@abstract
extends Resource
class_name GameMod
## A [GameMod] is a [Resource] that modifies the game while slotted the Machine.
## It contains information about how to modify what in game and is meant to be inherited from to implement functionality.


## Called when the game starts, modifies the game in the intended way, to be inherited from.
func modify_game(game) -> void: # Game type will still be created
	pass
