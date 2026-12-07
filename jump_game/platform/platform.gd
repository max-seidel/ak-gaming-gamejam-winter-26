extends Node2D
class_name Platform
## A base class for [Platform]s to be placed by [PlatformSpawner] in the level.

#region Constant

const COIN_SCENE: PackedScene = preload("uid://cnbbiwcnlrrrp")

#endregion

#region Members

@export var coin_spawn_point: Marker2D

@export var coin_spawn_probability_factor: float = 1.0

#endregion


#region Node Notifications

func _enter_tree() -> void:
    spawn_coin()


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion

#region Spawn Coin

func spawn_coin() -> void:
    var spawn_probability: float = coin_spawn_probability_factor * JumpGameDifficulty.get_coin_spawning_probability()
    if randf() > spawn_probability:
        return

    var coin: Coin = COIN_SCENE.instantiate()
    add_child(coin)
    coin.transform = coin_spawn_point.transform

#endregion
