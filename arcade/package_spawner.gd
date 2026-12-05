extends Marker3D
class_name PackageSpawner

var package_queue = [Cartridge]

## Spawns packages that were bought
func _enter_tree():
	pass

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
	var package = package_queue[0]
	package_queue[0].on_spawn(self.position) # does it need the coordinates of this?
	
func on_cartridge_picked_up() -> void:
	if package_queue != null:
		start_timer()
		
func on_package_opened() -> void:
	#connect to clicked signal on package geo
	#despawn package geo, leaving only cartridge geo
	pass
