extends Control
class_name ModOffer

# preload("......//animation_clip")
var mod_name : Label
var price : Label
var image : TextureRect
var button: Button
var mod: CartridgeData
var thumbnail: Texture2D

#region Node Notifications

func _enter_tree():

	pass


func _ready():
	mod_name = get_node("./Details/Text/Name")
	price = get_node("./Details/Text/Price")
	image = get_node("./Details/Thumbnail")
	button = get_node("./Details/Text/BuyButton")
	load_data()


func _process(_delta):
	pass

#endregion

# takes a cartridge object to display its offer
func load_data() -> void:
	thumbnail = mod.on_open_shop()
	# little animation "loading" by making a preloaded video visible
	price.text = str(mod.price)
	thumbnail = mod.thumbnail
	image.texture = thumbnail
	mod_name.text = mod.name

#returns cost of the mod, reloads a new offer

func _on_buy_button_pressed():
	if Game.get_coin_count()>= int(price.text):
		get_parent().buy_offer(mod)
	else:
		var timer = button.get_child(0)
		button.text = "Too expensive"
		timer.set_wait_time(1)
		timer.is_one_shot()
		timer.connect("timeout", func() -> void: button.text="BUY!!!")
		timer.start()
		#self.reload()

# TODO reload method