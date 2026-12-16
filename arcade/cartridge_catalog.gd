extends Resource
class_name CartridgeCatalog
## Stores List of [CartridgeData] Resources.

## List of [CartridgeData]
const CARTRIDGES: Array[CartridgeData] = [
	preload("uid://dekxjbsqjuata"),
	preload("uid://b0yeo3sro62ox"),
	#preload("uid://q0dljxqbs61"),
	preload("uid://dspuhmqhb4xeb"),
	preload("uid://bxniuqprlpec2"),
	preload("uid://b40ffd05ksagb"),
	preload("uid://c018x2skllsmg"),
	preload("uid://d3c3aptiwes3p"),
	preload("uid://bj7odahl6ttgc"),
	preload("uid://bmxbgvcycnuc3")
]


## Returns a [CartridgeData] resource by its name field or null if it doesnt exist. 
static func get_cartridge_by_name(name: String) -> CartridgeData:
	var cartridge_index: int = CARTRIDGES.find_custom(func(cartridge: CartridgeData) -> bool: return cartridge.name == name, 0)
	if cartridge_index < 0:
		return null
	return CARTRIDGES[cartridge_index]
