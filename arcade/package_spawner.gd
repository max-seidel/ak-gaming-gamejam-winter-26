extends Marker3D
class_name PackageSpawner

@export var package_queue = [CartridgeData]
var cartridge_scene = load("uid://bdaqx00yle6m7")

## Spawns packages that were bought
func _enter_tree():
	var test_cartridge = CartridgeData
	package_queue.append(test_cartridge)
	start_timer()
	# orrrr here, give the attributes to the geos?
	#pass

func start_timer() -> void:
	if package_queue != null:
		var timer = Timer.new()
		timer.set_wait_time(2.0)
		timer.set_one_shot(true)
		timer.connect("timeout", self._spawn_package)
		add_child(timer)
		timer.start()
	# timer gets started after shop is closed and after package is spawned
	
func _spawn_package() -> void:
	var data = package_queue[0]
	#package_queue[0].on_spawn(self.position)
	var cartridge_instance = cartridge_scene.instantiate()
	cartridge_instance.data = data
	add_child(cartridge_instance)

#func _on_cartridge_picked_up(body):
	## what happens when a cartridge is dragged out of the spawner area
	#if body.type() == Cartridge:
		#if package_queue != null:
			#start_timer()
		
