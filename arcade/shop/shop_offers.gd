extends FlowContainer
class_name ShopOffers

@export var sizeX = 3
@export var sizeY = 3
@export var tileXSize: int
@export var tileYSize: int

const OFFER_SCENE: PackedScene = preload("uid://ukrhpxuegroq")

const allMods: Array[CartridgeData] = CartridgeCatalog.CARTRIDGES
var availableCartridges: Array[CartridgeData]

signal SendLocation(Location: String)

# region Node Notifications

# load initial offers
func _enter_tree(): 
	pass

func initial_load() -> void:
	for i in range(3):
		var offer_instance = OFFER_SCENE.instantiate()
		offer_instance.mod = allMods[i]
		add_child(offer_instance)

func _ready():
	pass


func _process(_delta):
	pass

# endregion
