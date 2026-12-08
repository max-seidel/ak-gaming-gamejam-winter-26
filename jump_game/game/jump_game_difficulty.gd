extends Node
class_name JumpGameDifficulty
## Static class used to manage game difficulty based on Game.score

#region Node Notifications

func _enter_tree() -> void:
    pass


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
static var difficulty: float:
    get():
        return inverse_lerp(MIN_DIFFICULTY_SCORE, MAX_DIFFICULTY_SCORE, Game.score)

#endregion

#region Platform spawning difficulty

## The interval at which platforms are spawned at [member difficulty] [code]0[/code]
static var start_platform_spawning_interval: float = 25
## The interval at which platforms are spawned at [member difficulty] [code]1[/code]
static var end_platform_spawning_interval: float = 75

## Returns the intervals on which platform spawning is attempted
static func get_platform_spawning_interval() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_platform_spawning_interval, end_platform_spawning_interval, shaped_difficulty)


## The probability with which platforms are spawned at [member difficulty] [code]0[/code]
static var start_platform_spawning_probability: float = 0.8
## The probability with which platforms are spawned at [member difficulty] [code]1[/code]
static var end_platform_spawning_probability: float = 0.5

## Returns the probability with which a [Platform] is spawned on a spawn attempt
static func get_platform_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_platform_spawning_probability, end_platform_spawning_probability, shaped_difficulty)

#endregion

#region Coin spawning

## The probability with which coins are spawned on platforms at [member difficulty] [code]0[/code].
static var start_coin_spawning_probability: float = 0.0
## The probability with which coins are spawned on platforms at [member difficulty] [code]1[/code].
static var end_coin_spawning_probability: float = 0.0

## Returns the probability with which a [Platform] is spawned with a coin
static func get_coin_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(start_coin_spawning_probability, end_coin_spawning_probability, shaped_difficulty)

## The value of coins are spawned on platform at [member difficulty] [code]0[/code] [br]
## Notice: The actual count is also scaled up as platforms are spawned more sparse
static var start_coin_spawning_count: float = 1.0
## The value of coins are spawned on platform at [member difficulty] [code]1[/code] [br]
## Notice: The actual count is also scaled up as platforms are spawned more sparse
static var end_coin_spawning_count: float = 6.0

## Returns the amount of coins a collected coin awards per collected coin.
## Calculated this way to not award less coins on higher platforms, due to decrease in platforms.
static func get_current_coin_count_per_platform() -> int:
    var current_coin_count_per_platform: float = lerp(start_coin_spawning_count, end_coin_spawning_count, difficulty)
    
    var platform_count_per_pixel_on_start: float = start_platform_spawning_probability / start_platform_spawning_interval
    var platform_count_per_pixel_now: float = get_platform_spawning_probability() / get_platform_spawning_interval()
    current_coin_count_per_platform *= platform_count_per_pixel_on_start / platform_count_per_pixel_now
    return roundi(current_coin_count_per_platform)

#endregion