extends Resource
class_name CartridgeData
## [CartridgeData] is a [Resource] that can be bought in the shop
## It then appears, attached to a [Cartridge] and can be slotted into the machine and applies a game mod. 

var name: String
var price: int
var thumbnail: Sprite2D
var texture3D: Sprite2D
var modifier: GameMod

func on_open_shop() -> Sprite2D:
	return thumbnail
	
func on_buy() -> void:
	Game.modify_coin_count(-1*price)
	#PackageSpawner.package_queue.append(self)
	
func on_inserted() -> void:
	# game_script.modifiers.add(modifier)
	pass
