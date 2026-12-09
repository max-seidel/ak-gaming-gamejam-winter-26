extends GridContainer
class_name ShopOffers

const OFFER_SCENE: PackedScene = preload("uid://ukrhpxuegroq")

const allMods: Array[CartridgeData] = CartridgeCatalog.CARTRIDGES
var availableCartridges: Array[CartridgeData]

# load initial offers
func _enter_tree() -> void:
	pass

func initial_load() -> void:
	for i in range(4):
		var offer_instance = OFFER_SCENE.instantiate()
		offer_instance.mod = allMods[i%3]
		add_child(offer_instance)

func buy_offer(mod: CartridgeData):
	get_parent().buy_offer(mod)
	pass