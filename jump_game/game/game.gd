# class_name Game
extends Node
## Interface for the Game. Responsible for managing score and coins as well as game over and mods

#region members

## The amount of coins the player has
signal coin_count_changed(new_coin_count: int)

## The current score of the player has changed
signal score_changed(new_score: int)

## The amount of coins the player has
var _coin_count: int = 0 :
	set(new_coin_count):
		_coin_count = new_coin_count
		coin_count_changed.emit(_coin_count)
		
## The maximum amount of coins the player can have
var _max_coin_count: int = 999


## Emits once game starts again
signal game_loaded()

## Emits once player dies
signal game_over()

## Whether the player has died
var is_game_over: bool = true

## The score the player achieved in the current or most recent
var score: float:
	set(new_score):
		score = new_score
		score_changed.emit(score)


## The list of [GameMod]s active
var game_mods: Array[GameMod]


#endregion

#region Node Notifications

func _enter_tree() -> void:
	pass

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region coins

## Returns [member _coin_count]
func get_coin_count() -> int:
	return _coin_count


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


## Called when game reloads, disables Game over
func reload_jump_game() -> void:
	is_game_over = false
	score = 0

#endregion

#region Game Start / Over

func trigger_game_loaded() -> void:
	game_loaded.emit()
	load_mods()

## Handles game over
func trigger_game_over() -> void:
	if is_game_over:
		return
	is_game_over = true
	
	game_over.emit()
	
	print("Game Over")

#endregion

#region Mods

func load_mods() -> void:
	for mod: GameMod in game_mods:
		mod.modify_game()

#endregion