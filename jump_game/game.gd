# class_name Game
extends Node

# region members

## The amount of coins the player has
signal coin_count_changed(new_coin_count: int)

var _coin_count: int = 0 :
	set(new_coin_count):
		_coin_count = new_coin_count
		coin_count_changed.emit(_coin_count)
		
## The maximum amount of coins the player can have
var _max_coin_count: int = 999


## Emits once player dies
signal game_over()

## Weather the player has died
var is_game_over: bool = false


## The score the player achived in the current or most recent
var score: float

# endregion

# region Node Notifications

func _enter_tree() -> void:
	pass

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

# endregion

# region coins

## Add or subtract coins from players account. Returns false if the transaction failed. [br]
## for example, use [code]Game.modify_coin_count(-5)[/code] to subtract [code]5[/code] coins from the players account.
func modify_coin_count(coin_delta: int) -> bool:
	var new_coin_count: int = _coin_count + coin_delta
	if clampi(new_coin_count, 0, _max_coin_count) != new_coin_count:
		return false
	
	_coin_count = new_coin_count
	return true


## Set the coin count of the player. [br]
## Cannot be negative or above. [member _max_coin_count]
func set_coin_count(new_coin_count: int) -> void:
	if clampi(new_coin_count, 0, _max_coin_count) != new_coin_count:
		printerr("Tried to set Game._coin_count to %i, outside of allowed range [0, %i]" % [new_coin_count, _max_coin_count])
		return

	_coin_count = new_coin_count

# endregion

# region Game Over

## Handles game over
func trigger_game_over() -> void:
	if is_game_over:
		return
	is_game_over = true
	
	game_over.emit()
	
	print("Game Over")

# endregion