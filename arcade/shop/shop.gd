extends Control
class_name Shop

var coin_label : Label
var offers : FlowContainer
var balance : int


#region Node Notifications

func _enter_tree() -> void:
	coin_label= get_node("./TopBar/Coins")
	offers = get_node("./Offers")
	load_shop()

# on focusing shop: loads the current
func load_shop() -> void:
	reload_coin_balance()
	fill_shelves()
	# call initial load method of shop_offers
	# definitely loads 0$ mods as scenes ("cards"), then by money spent/cost 
	# display them in flow container

#endregion

#region help functions

func _on_flow_send_location(Location: String):
	var cell = offers.get_node(Location)
# called by mouse input on the flow container 
func buy_offer(index) -> void:
	# parse index, get node/scene
	# give cartridge data to package spawner or wherever that queue is
	# minus money, take out of list of available mods
	pass
	
	
func reload_coin_balance()-> void:
	balance = 1+Game.get_coin_count()
	coin_label.text = str(balance)

func fill_shelves() -> void:
	offers.initial_load()
	
#endregion

#region sortiment management



#endregion


func _on_flow_container_send_location(Location):
	pass # Replace with function body.
