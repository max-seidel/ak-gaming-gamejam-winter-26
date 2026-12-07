extends RigidBody3D
class_name Cartridge
## Represents the in world [Cartridge] that is picked up, dragged around and slotted into the machine. [br]

# region Member

## The cartridge data
@export var cartridge_data: CartridgeData 

## A child [FollowMouseComponent]
@export var follow_mouse_component: FollowMouseComponent

# endregion

# region Node Notifications

func _enter_tree() -> void:
    set_cartridge(false)


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass


func _input(event: InputEvent) -> void:
    try_putting_down(event)

# endregion

# region Pick up / Set down

func pick_up() -> void:
    follow_mouse_component.is_following = true
    freeze = true
    # TODO: Taken from machine?


func try_putting_down(event: InputEvent) -> void:
    if event.is_action("click") and event.is_released():
        put_down()


func put_down() -> void:
    follow_mouse_component.is_following = false
    freeze = false
    # TODO: Slots into machine?

# endregion

# region Cartridge movement

# Enables or disables physics for the cartridge (usually until parcel is destroyed)
func set_cartridge(enabled: bool) -> void:
    visible = enabled
    process_mode = PROCESS_MODE_ALWAYS if enabled else PROCESS_MODE_DISABLED
    reset_physics_interpolation()

# endregion