extends Control
class_name Shop

var coin_label : Label
var offers : GridContainer
var balance : int


#region Node Notifications

func _enter_tree() -> void:
	coin_label= get_node("./TopBar/Coins")
	offers = get_node("./Offers")
	reload_coin_balance()
	offers.initial_load()

#endregion

#region help functions

# called by mouse input on the flow container 
func buy_offer(mod: CartridgeData) -> void:
	Game.modify_coin_count(-mod.price)
	print (mod.name)
	# parse index, get node/scene
	# give cartridge data to package spawner or wherever that queue is
	# minus money, take out of list of available mods
	# TODO comment back in PackageSpawner.add_cartridge_to_queue(mod)
	reload_coin_balance()

func reload_coin_balance()-> void:
	balance = Game.get_coin_count()
	coin_label.text = str(balance)

#endregion

#region sortiment management



#endregion