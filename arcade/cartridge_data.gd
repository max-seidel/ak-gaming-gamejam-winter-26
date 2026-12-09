extends Resource
class_name CartridgeData
## [CartridgeData] is a [Resource] that can be bought in the shop
## It then appears, attached to a [Cartridge] and can be slotted into the machine and applies a game mod. 

@export var name: String
@export_multiline var description: String
@export var price: int
@export var thumbnail: Texture2D
@export var texture3D: Texture2D
@export var modifier: GameMod


func on_open_shop() -> Texture2D:
	return thumbnail
	
	
func on_buy() -> void:
	Game.modify_coin_count(-1*price)
	#PackageSpawner.package_queue.append(self)
	
	
func on_inserted() -> void:
	# game_script.modifiers.add(modifier)
	pass
