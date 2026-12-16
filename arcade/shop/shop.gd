extends Control
class_name Shop

const OFFER_SCENE: PackedScene = preload("uid://ukrhpxuegroq")

@export var coin_label : Label
@export var offers_container : GridContainer

@export_group("AudioStreamPlayers")
@export var buy_sound: AudioStreamPlayer

## Cartridges not in the shop yet, sorted in increasing price order
var cartridge_queue: Array[CartridgeData] = CartridgeCatalog.CARTRIDGES.duplicate()
var availableCartridges: Array[CartridgeData]

#region Node Notifications

func _enter_tree() -> void:
	cartridge_queue.sort_custom(func(c1: CartridgeData, c2: CartridgeData) -> bool: return c1.price < c2.price)
	ModOffer.bought_mod_offer.connect(_play_sound_buy_mod_offer)
	_connect_reload_coin_balance()
	_initial_load()

#endregion

#region help functions

func _connect_reload_coin_balance()-> void:
	coin_label.text = str(Game.get_coin_count())
	Game.coin_count_changed.connect(func(new_count: int) -> void: coin_label.text = str(new_count))

#endregion

#region Offers management

func _initial_load() -> void:
	for i in range(4):
		var cartridge: CartridgeData = cartridge_queue.pop_front()
		if not cartridge:
			break
		
		var offer_instance: ModOffer = OFFER_SCENE.instantiate()
		offer_instance.cartridge = cartridge
		offer_instance.shop = self
		offers_container.add_child(offer_instance)


func restock() -> void:
	var cartridge: CartridgeData = cartridge_queue.pop_front()
	if not cartridge:
		return
	
	var offer_instance: ModOffer = OFFER_SCENE.instantiate()
	offer_instance.cartridge = cartridge
	offer_instance.shop = self
	offers_container.add_child(offer_instance)


#endregion

#region Sounds

func _play_sound_buy_mod_offer() -> void:
	buy_sound.play()

#endregion