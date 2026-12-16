extends Area2D
class_name Coin
## When colliding with [Character] adds [member _count] to coins.

# region Members 

## The amount of coins awarded when coin is collected
var _count: int

## Emitted when a coin is collected
static var coin_collected: Signal = StaticSignal.make()

# endregion

#region Node Notifications

func _enter_tree() -> void:
    _connect_collection_signal()
    determine_coin_count()


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion

#region Collect Coin

func _connect_collection_signal() -> void:
    body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
    if not body is Character:
        return
    
    _collect_coin()
    
    
func _collect_coin() -> void:
    Game.modify_coin_count(_count)
    coin_collected.emit()
    queue_free()


func determine_coin_count() -> void:
    _count = JumpGameDifficulty.get_current_coin_count_per_platform()

    
#endregion

