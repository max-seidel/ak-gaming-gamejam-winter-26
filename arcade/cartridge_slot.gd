extends Area3D
class_name CartridgeSlot
## Part of the Game Machine.

#region Member

@export var cartridge_anchor: Marker3D

var current_cartridge: Cartridge

#endregion

#region Node Notifications

func _enter_tree() -> void:
	_connect_signals()


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass

#endregion

#region Detect Cartridge enter

func _connect_signals() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if current_cartridge:
		return
	
	if not body is Cartridge:
		return
	var cartridge: Cartridge = body as Cartridge
	
	slot_into_cartridge_slot(cartridge)


## Slots a cartridge into this slot
func slot_into_cartridge_slot(cartridge: Cartridge) -> void:
	cartridge.current_cartridge_slot = self
	current_cartridge = cartridge

	cartridge.freeze = true

	var tween: Tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT).set_parallel()
	tween.tween_property(cartridge, "global_position", cartridge_anchor.global_position, 0.5)
	tween.tween_property(cartridge, "global_rotation", cartridge_anchor.global_rotation, 0.5)

	Game.game_mods.append(cartridge.data.modifier)
	
	

## Takes a cartridge out of this slot
func take_out_of_cartridge_slot(cartridge: Cartridge) -> void:
	cartridge.current_cartridge_slot = null
	current_cartridge = null

	Game.game_mods.erase(cartridge.data.modifier)
	
	

#endregion
