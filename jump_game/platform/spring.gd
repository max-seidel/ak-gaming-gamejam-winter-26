extends Area2D
class_name Spring

#region Members

@export var jump_velocity_factor: float = 1.5

#endregion

#region Node Notifications

func _enter_tree() -> void:
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion

#region

func _on_body_entered(body: Node2D) -> void:
    var character: Character = (body as Character)
    if not character:
        return

    character.current_spring = self

func _on_body_exited(body: Node2D) -> void:
    var character: Character = (body as Character)
    if not character:
        return
    if not character.current_spring == self:
        return
    character.current_spring = null

#endregion