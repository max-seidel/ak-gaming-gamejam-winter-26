extends Node2D
class_name PlatformSpawner
## Responsible for spawning platforms randomly between [member from] and [member to]. [br]
## Follows (bumped up) the [member character].

#region Members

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

## List of [Platform]s spawned and currently in scene
var platforms: Array[Platform]

## Records the position from last physics frame, used to determine [member _distance_traveled]
var _last_y_position: float = 0.0

#endregion Members

#region Node Notifications

func _enter_tree() -> void:
    pass


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass


func _physics_process(delta: float) -> void:
    _attempt_platform_spawning()
    _attempt_freeing_platform()

#endregion

#region Platform spawning

## Is called initially every physics frame, then until [member _spawn_height] reaches [member from.y]
func _attempt_platform_spawning() -> void:
    if _spawn_height < from.global_position.y:
        return
    
    if randf() < JumpGameDifficulty.get_platform_spawning_probability():
        _spawn_platform()
    _spawn_height -= JumpGameDifficulty.get_platform_spawning_interval()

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
    var random_platform_index: int = _random.rand_weighted(JumpGameDifficulty.platform_pool_weight)
    var platform: Platform = JumpGameDifficulty.platform_pool[random_platform_index].instantiate()
    platform.global_position = Vector2(lerp(from.global_position.x, to.global_position.x, _random.randf()), _spawn_height)
    platforms.append(platform)
    add_sibling(platform)


## Call to remove a platform from the scene
func _free_platform(platform: Platform) -> void:
    platforms.erase(platform)
    platform.queue_free()

#endregion
