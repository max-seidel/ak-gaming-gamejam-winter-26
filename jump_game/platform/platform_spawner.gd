extends Node2D
class_name PlatformSpawner
## Responsible for spawning platforms randomly between [member from] and [member to]. [br]
## Follows (bumped up) the [member character].

# region Members

## Forms a line with [member to], along which platforms get spawned randomly.
@export var from: Marker2D
## Forms a line with [member from], along which platforms get spawned randomly.
@export var to: Marker2D
## The point under which spawned platforms get despawned
@export var despawn_marker: Marker2D
## The height at which the next platform is spawned
@onready var _spawn_height: float = from.global_position.y

## Random Generator for [Platform]-Spawning
var _random: RandomNumberGenerator = RandomNumberGenerator.new()


## The kinds of platforms that can be spawned. Distribution in [member platform_weights].
var _platform_pool: Array[PackedScene] = [preload("uid://cis45yloimbc5")]
## Offers weights, representing relative probability, for the [Platform]s in [member platform_pool].
var _platform_pool_weight: Array[float] = [1.0]

## List of [Platform]s spawned and currently in scene
var platforms: Array[Platform]

## Records the position from last physics frame, used to determine [member _distance_traveled]
var _last_y_position: float = 0.0
## The intervals on which platform spawning is attempted
var platform_spawning_interval: float = 30
## The probability with which a [Platform] is spawned on a spawn attempt
var platform_spawning_probability: float = 0.8

# endregion Members

# region Node Notifications

func _enter_tree() -> void:
	pass


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	_attempt_platform_spawning()
	_attempt_freeing_platform()

# endregion

# region Platform pool

## Call to add a new [Platform] to the pool with a certain relative [param weight]
func add_platform_to_pool(platform: Platform, weight: float) -> void:
	_platform_pool.append(platform)
	_platform_pool_weight.append(weight)


## Call to remove a [Platform] from the pool 
func remove_platform_from_pool(platform: Platform) -> void:
	var platform_index: int = _platform_pool.find(platform)
	_platform_pool.pop_at(platform_index)
	_platform_pool_weight.pop_at(platform_index)

# endregion

# region Platform spawning

## Is called initially every physics frame, then until [member _spawn_height] reaches [member from.y]
func _attempt_platform_spawning() -> void:
	if _spawn_height < from.global_position.y:
		return
	
	if randf() < platform_spawning_probability:
		_spawn_platform()
	_spawn_height -= platform_spawning_interval

	_attempt_platform_spawning()


## Is called initially every physics frame, then until the the first [Platform] in [member platforms] is above the deletion threshold. 
func _attempt_freeing_platform() -> void:
	if platforms.is_empty():
		return
	
	var despawn_candidate: Platform = platforms[0]
	if despawn_candidate.global_position.y < despawn_marker.global_position.y:
		return

	_free_platform(despawn_candidate)

	_attempt_freeing_platform()
	

## Spawns a random [Platform] from [member _platform_pool] at [member _spawn_height]
func _spawn_platform() -> void:
	var platform: Platform = _platform_pool[_random.rand_weighted(_platform_pool_weight)].instantiate()
	platform.global_position = Vector2(lerp(from.global_position.x, to.global_position.x, _random.randf()), _spawn_height)
	platforms.append(platform)
	add_sibling(platform)


## Call to remove a platform from the scene
func _free_platform(platform: Platform) -> void:
	platforms.erase(platform)
	platform.queue_free()

# endregion
