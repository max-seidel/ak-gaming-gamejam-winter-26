class_name Character
extends CharacterBody2D
## The character for the 2d jumping game. Its movement.


@export var jump_velocity: float = 1000.0
@export var sideways_acceleration: float = 50.0
@export var sideways_max_velocity: float = 300.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor():
		jump()

	move_sideways()

	move_and_slide()


## Called every time the character touches the floor. Jumps back up.
func jump() -> void:
	velocity += jump_velocity * up_direction


## Called every physics frame, moving the character sideways depending on the inputs
func move_sideways() -> void:
	print(velocity.x)
	var direction := Input.get_axis("ui_left", "ui_right")
	if is_zero_approx(direction):
		print("new vel %s" % [move_toward(velocity.x, 0.0, sideways_acceleration)])
		velocity.x = move_toward(velocity.x, 0.0, sideways_acceleration)
	else:
		print("new vel %s" % [clampf(velocity.x + direction * sideways_acceleration, -sideways_max_velocity, sideways_max_velocity)])
		velocity.x = clampf(velocity.x + direction * sideways_acceleration, -sideways_max_velocity, sideways_max_velocity)
