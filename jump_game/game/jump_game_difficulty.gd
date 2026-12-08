extends Node
# class_name JumpGameDifficulty
## Static class used to manage game difficulty based on Game.score

#region Node Notifications

func _enter_tree() -> void:
    _connect_signals()


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion

#region Internal difficulty determination

## The score until which difficulty is minimal
const MIN_DIFFICULTY_SCORE: float = 400

## The score where difficulty maxes out
const MAX_DIFFICULTY_SCORE: float = 10000

## The current difficulty, normalized between 0 and 1
var difficulty: float:
    get():
        return inverse_lerp(MIN_DIFFICULTY_SCORE, MAX_DIFFICULTY_SCORE, Game.score)

#endregion

#region Signals

func _connect_signals() -> void:
    Game.game_loaded.connect(_reload_mods)

#endregion

#region Reset

signal reloaded_mods()

func _reload_mods() -> void:
    start_platform_spawning_interval = DEFAULT_START_PLATFORM_SPAWNING_INTERVAL
    end_platform_spawning_interval = DEFAULT_END_PLATFORM_SPAWNING_INTERVAL
    start_platform_spawning_probability = DEFAULT_START_PLATFORM_SPAWNING_PROBABILITY
    end_platform_spawning_probability = DEFAULT_END_PLATFORM_SPAWNING_PROBABILITY
    start_coin_spawning_probability = DEFAULT_START_COIN_SPAWNING_PROBABILITY
    end_coin_spawning_probability = DEFAULT_END_COIN_SPAWNING_PROBABILITY
    start_coin_spawning_count = DEFAULT_START_COIN_SPAWNING_COUNT
    end_coin_spawning_count = DEFAULT_END_COIN_SPAWNING_COUNT
    is_color_screen = DEFAULT_IS_COLOR_SCREEN

    load_mods()

    reloaded_mods.emit()

func load_mods() -> void:
    for mod: GameMod in Game.game_mods:
        mod.modify_game()

#endregion

#region Platform spawning difficulty

## The interval at which platforms are spawned at [member difficulty] [code]0[/code]
const DEFAULT_START_PLATFORM_SPAWNING_INTERVAL: float = 25 
var start_platform_spawning_interval: float = 25
## The interval at which platforms are spawned at [member difficulty] [code]1[/code]
const DEFAULT_END_PLATFORM_SPAWNING_INTERVAL: float = 75 
var end_platform_spawning_interval: float = 75

## Returns the intervals on which platform spawning is attempted
func get_platform_spawning_interval() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_platform_spawning_interval, end_platform_spawning_interval, shaped_difficulty)


## The probability with which platforms are spawned at [member difficulty] [code]0[/code]
const DEFAULT_START_PLATFORM_SPAWNING_PROBABILITY: float = 0.8
var start_platform_spawning_probability: float = 0.8
## The probability with which platforms are spawned at [member difficulty] [code]1[/code]
const DEFAULT_END_PLATFORM_SPAWNING_PROBABILITY: float = 0.5
var end_platform_spawning_probability: float = 0.5

## Returns the probability with which a [Platform] is spawned on a spawn attempt
func get_platform_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_platform_spawning_probability, end_platform_spawning_probability, shaped_difficulty)

#endregion

#region Coin spawning

## The probability with which coins are spawned on platforms at [member difficulty] [code]0[/code].
const DEFAULT_START_COIN_SPAWNING_PROBABILITY: float = 0.0
var start_coin_spawning_probability: float = 0.0
## The probability with which coins are spawned on platforms at [member difficulty] [code]1[/code].
const DEFAULT_END_COIN_SPAWNING_PROBABILITY: float = 0.0
var end_coin_spawning_probability: float = 0.0

## Returns the probability with which a [Platform] is spawned with a coin
func get_coin_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_coin_spawning_probability, end_coin_spawning_probability, shaped_difficulty)

## The value of coins are spawned on platform at [member difficulty] [code]0[/code] [br]
## Notice: The actual count is also scaled up as platforms are spawned more sparse
const DEFAULT_START_COIN_SPAWNING_COUNT: float = 1.0
var start_coin_spawning_count: float = 1.0
## The value of coins are spawned on platform at [member difficulty] [code]1[/code] [br]
## Notice: The actual count is also scaled up as platforms are spawned more sparse
const DEFAULT_END_COIN_SPAWNING_COUNT: float = 6.0
var end_coin_spawning_count: float = 6.0

## Returns the amount of coins a collected coin awards per collected coin.
## Calculated this way to not award less coins on higher platforms, due to decrease in platforms.
func get_current_coin_count_per_platform() -> int:
    var current_coin_count_per_platform: float = lerp(start_coin_spawning_count, end_coin_spawning_count, difficulty)
    
    var platform_count_per_pixel_on_start: float = start_platform_spawning_probability / start_platform_spawning_interval
    var platform_count_per_pixel_now: float = get_platform_spawning_probability() / get_platform_spawning_interval()
    current_coin_count_per_platform *= platform_count_per_pixel_on_start / platform_count_per_pixel_now
    return roundi(current_coin_count_per_platform)

#endregion

#region Color Screen

const DEFAULT_IS_COLOR_SCREEN: bool = false
var is_color_screen: bool = false

#endregion