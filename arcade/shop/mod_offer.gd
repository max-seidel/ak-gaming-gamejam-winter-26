extends Control
class_name ModOffer

# preload("......//animation_clip")
var mod_name : Label
var price : Label
var image : TextureRect
var mod: CartridgeData
var thumbnail: Texture2D

#region Node Notifications

func _enter_tree():
	
	pass


func _ready():
	mod_name = get_node("./Details/Text/Name")
	price = get_node("./Details/Text/Price")
	image = get_node("./Details/Thumbnail")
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
func on_buy() -> int:
	return mod.price
