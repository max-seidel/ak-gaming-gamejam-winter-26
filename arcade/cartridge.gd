extends Resource
class_name Cartridge
## A [Cartridge] is a [Resource] that can be bought in the shop
## It can then be ordered, slotted into the machine and applies a game mod. 

var price
var thumbnail = Sprite2D
var texture3D = Texture3D
var modifier = GameMod

# 
func on_open_shop() -> Sprite2D:
	return thumbnail
	
func on_buy() -> void:
	Game.modify_coin_count(-1*price)
	# queue up in 
	pass

func on_spawn(position) -> void:
	#create package geo with position, connect clicked signal to on_package_opened of spawner
	#create cartridge geo with texture3D and position, make grabable
	pass
	
func on_inserted() -> void:
	# game_script.modifiers.add(modifier)
	pass
