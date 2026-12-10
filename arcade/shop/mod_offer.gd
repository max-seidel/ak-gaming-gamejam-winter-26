extends Control
class_name ModOffer

# preload("......//animation_clip")
@export var mod_description : RichTextLabel
@export var cartridge_thumbnail : TextureRect
@export var price_label : Label
@export var buy_button: Button
var cartridge: CartridgeData
var shop: Shop

#region Node Notifications

func _enter_tree() -> void:
	_connect_button_disable()
	_load_data()
	pass


func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

#endregion

# takes a cartridge object to display its offer
func _load_data() -> void:
	print(cartridge)
	cartridge_thumbnail.texture = cartridge.thumbnail
	mod_description.text = cartridge.description
	price_label.text = str(cartridge.price)
	# TODO: little animation "loading" by making a preloaded video visible

#returns cost of the mod, reloads a new offer

func _on_buy_button_pressed() -> void:
	_attempt_buying()


func _attempt_buying() -> void:
	var buy_successful: bool = Game.modify_coin_count(cartridge.price)
	if not buy_successful:
		return

	PackageSpawner.add_cartridge_to_queue(cartridge)
	shop.restock()
		

func _connect_button_disable() -> void:
	Game.coin_count_changed.connect(func(new_count: int) -> void: buy_button.disabled = new_count < cartridge.price)
	
	
	
	
