class_name Character
extends CharacterBody2D
## The character for the 2d jumping game. Its movement.

#region Members

@export var jump_velocity: float = 1000.0
@export var sideways_acceleration: float = 50.0
@export var sideways_max_velocity: float = 300.0

@export var kill_zone: Marker2D

@export_group("AudioStreamPlayers")
@export var kill_player_stream: AudioStreamPlayer
@export var jump_player_stream: AudioStreamPlayer
@export var coin_collect_stream: AudioStreamPlayer

## If true this character no longer executes physics process
var _is_dead: bool = false

## The spring the character is currently inside or null
var current_spring: Spring = null

#endregion

#region Node Notifications

func _enter_tree() -> void:
    GlobalEventBus.reload_jump_game.connect(kill_player)
    Coin.coin_collected.connect(_play_coin_collected)


func _process(_delta: float) -> void:
    pass


func _physics_process(delta: float) -> void:    
    if Game.is_game_over or _is_dead:
        collision_mask = 0
        velocity = velocity.max(get_gravity())
        move_and_slide()
        return

    if not is_on_floor():
        velocity += get_gravity() * delta
    
    if is_on_floor():
        jump()

    move_sideways()

    move_and_slide()
    
    check_game_over()

#endregion

#region Movement

## Called every time the character touches the floor. Jumps back up.
func jump() -> void:
    velocity = get_current_jump_strength() * up_direction
    jump_player_stream.play()


## Aggregates all jump strength attributes and returns the current jump strength
func get_current_jump_strength() -> float:
    var jump_strength: float = JumpGameDifficulty.get_current_jump_velocity()
    if Input.is_action_pressed("high_jump_cheat"):
        jump_strength *= 3.0
    if current_spring:
        jump_strength *= current_spring.jump_velocity_factor

    return jump_strength

## Called every physics frame, moving the character sideways depending on the inputs
func move_sideways() -> void:
    var direction := Input.get_axis("jump_game_left", "jump_game_right")
    if is_zero_approx(direction):
        velocity.x = move_toward(velocity.x, 0.0, sideways_acceleration)
    else:
        velocity.x = clampf(velocity.x + direction * sideways_acceleration, -sideways_max_velocity, sideways_max_velocity)

#endregion

#region Control flow

## Called every physics frame to check Whether the character has reached the kill zone.
func check_game_over() -> void:
    if global_position.y < kill_zone.global_position.y:
        return
    kill_player_stream.play()
    Game.trigger_game_over()

#region

#region Game Over


## Called on game_over, kills character
func kill_player() -> void:
    _is_dead = true

#endregion

#region sounds

func _play_coin_collected() -> void:
    coin_collect_stream.play()

#endregion
