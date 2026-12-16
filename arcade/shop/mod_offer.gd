extends Control
class_name ModOffer

@export var mod_description : RichTextLabel
@export var cartridge_thumbnail : TextureRect
@export var price_label : Label
@export var buy_button: Button
var cartridge: CartridgeData
var shop: Shop

static var bought_mod_offer: Signal = StaticSignal.make()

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
	cartridge_thumbnail.texture = cartridge.thumbnail
	mod_description.text = cartridge.description
	price_label.text = str(cartridge.price)

#returns cost of the mod, reloads a new offer

func _on_buy_button_pressed() -> void:
	_attempt_buying()


func _attempt_buying() -> void:
	var buy_successful: bool = Game.modify_coin_count(-cartridge.price)
	if not buy_successful:
		return

	PackageSpawner.add_cartridge_to_queue(cartridge)
	bought_mod_offer.emit()
	_remove_mod_offer()
		

func _connect_button_disable() -> void:
	buy_button.disabled = Game.get_coin_count() < cartridge.price
	Game.coin_count_changed.connect(func(new_count: int) -> void: buy_button.disabled = new_count < cartridge.price)
	
	
func _remove_mod_offer() -> void:
	buy_button.disabled = true
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	mod_description.bbcode_enabled = false
	tween.tween_method(_animate_text_destruction, 0.0, 1.0, 0.75)
	tween.finished.connect(self.queue_free)
	tween.finished.connect(func() -> void: shop.restock())
	
	
func _animate_text_destruction(progress: float) -> void:
	var target_replaced_chars: int = roundi(progress * len(mod_description.text)) - mod_description.text.count("\n")
	var replaced_chars: int = mod_description.text.count("#") + mod_description.text.count("|")
	while replaced_chars < target_replaced_chars:
		var random_char_index: int = randi() % len(mod_description.text)
		if mod_description.text[random_char_index] == "\n":
			continue
		mod_description.text[random_char_index] = "#" if randf() < 0.5 else "|"
		replaced_chars += 1
