class_name Character
extends CharacterBody2D
## The character for the 2d jumping game. Its movement.

# region Members

@export var jump_velocity: float = 1000.0
@export var sideways_acceleration: float = 50.0
@export var sideways_max_velocity: float = 300.0

@export var kill_zone: Marker2D

# endregion

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor():
		jump()

	move_sideways()

	move_and_slide()
	
	check_game_over()


# region Movement

## Called every time the character touches the floor. Jumps back up.
func jump() -> void:
	velocity += jump_velocity * up_direction


## Called every physics frame, moving the character sideways depending on the inputs
func move_sideways() -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if is_zero_approx(direction):
		velocity.x = move_toward(velocity.x, 0.0, sideways_acceleration)
	else:
		velocity.x = clampf(velocity.x + direction * sideways_acceleration, -sideways_max_velocity, sideways_max_velocity)

# endregion

# region Control flow

## Called every physics frame to check Whether the character has reached the kill zone.
func check_game_over() -> void:
	if global_position.y < kill_zone.global_position.y:
		return
	
	Game.trigger_game_over()

# region
