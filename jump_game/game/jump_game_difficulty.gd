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
const MIN_DIFFICULTY_SCORE = 400

## The score where difficulty maxes out
const MAX_DIFFICULTY_SCORE = 10000

## The current difficulty, normalized between 0 and 1
static var difficulty: float:
    get():
        return inverse_lerp(MIN_DIFFICULTY_SCORE, MAX_DIFFICULTY_SCORE, Game.score)

#endregion

#region Platform spawning difficulty

const START_PLATFORM_SPAWNING_INTERVAL: float = 25
const END_PLATFORM_SPAWNING_INTERVAL: float = 75

## Returns the intervals on which platform spawning is attempted
static func get_platform_spawning_interval() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(START_PLATFORM_SPAWNING_INTERVAL, END_PLATFORM_SPAWNING_INTERVAL, shaped_difficulty)


const START_PLATFORM_SPAWNING_PROBABILITY: float = 0.8
const END_PLATFORM_SPAWNING_PROBABILITY: float = 0.5

## Returns the probability with which a [Platform] is spawned on a spawn attempt
static func get_platform_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(START_PLATFORM_SPAWNING_PROBABILITY, END_PLATFORM_SPAWNING_PROBABILITY, shaped_difficulty)

#endregion

#region Coin spawning

const START_COIN_SPAWNING_PROBABILITY: float = 0.2
const END_COIN_SPAWNING_PROBABILITY: float = 0.3

## Returns the probability with which a [Platform] is spawned with a coin
static func get_coin_spawning_probability() -> float:
    var shaped_difficulty: float = difficulty**2
    return lerp(START_COIN_SPAWNING_PROBABILITY, END_COIN_SPAWNING_PROBABILITY, shaped_difficulty)

const START_COIN_SPAWNING_COUNT: float = 1.0
const END_COIN_SPAWNING_COUNT: float = 6.0

## Returns the amount of coins a collected coin awards per collected coin.
## Calculated this way to not award less coins on higher platforms, due to decrease in platforms.
static func get_current_coin_count_per_platform() -> int:
    var current_coin_count_per_platform: float = lerp(START_COIN_SPAWNING_COUNT, END_COIN_SPAWNING_COUNT, difficulty)
    
    var platform_count_per_pixel_on_start: float = START_PLATFORM_SPAWNING_PROBABILITY / START_PLATFORM_SPAWNING_INTERVAL
    var platform_count_per_pixel_now: float = get_platform_spawning_probability() / get_platform_spawning_interval()
    current_coin_count_per_platform *= platform_count_per_pixel_on_start / platform_count_per_pixel_now
    return roundi(current_coin_count_per_platform)

#endregion