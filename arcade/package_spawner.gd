extends Marker3D
class_name PackageSpawner

#region Members

## The queue of bough cartridges, to be spawned in world as part of a [ParcelWithCartridge], linked to its [Cartridge]
@export var cartridge_queue: Array[CartridgeData] = [CartridgeData.new()]

## [ParcelWithCartridge] scene
const PARCEL_WITH_CARTRIDGE_SCENE: PackedScene = preload("uid://bkwyvcti6bhil")

## Reference to Spawn Blocking Area
@export var spawn_blocking_area: Area3D

## List of Cartridges inside the parcel spawn area.
var _spawn_blocking_cartridges: Array[Cartridge]

## The current package spawned
var _current_package: Parcel

@export var _spawn_area_blocked_indicator: Node3D

@export_group("AudioStreamPlayers")
@export var parcel_destroyed_stream: AudioStreamPlayer

static var _instance: PackageSpawner

#endregion

#region Notifications

func _enter_tree() -> void:
	_instance = self
	empty_cartridge_queue()  # For debugging spawn on start
	_connect_signals()

#endregion

#region Spawn Packages

## Spawns packages until there are no cartridges left in [member cartridge_queue].
## Called on shop close and when cartridge is taken from desk.
func empty_cartridge_queue() -> void:
	if cartridge_queue.is_empty():
		return
	if _get_is_spawn_blocked():
		return

	_spawn_package()


static func add_cartridge_to_queue(cartridge: CartridgeData) -> void:
	_instance.cartridge_queue.append(cartridge)


func _spawn_package() -> void:
	var parcel_cartridge_instance: ParcelWithCartridge = PARCEL_WITH_CARTRIDGE_SCENE.instantiate()
	parcel_cartridge_instance.cartridge.data = cartridge_queue.pop_front()
	_current_package = parcel_cartridge_instance.parcel
	_current_package.parcel_destroyed.connect(_on_parcel_destroyed)
	add_child(parcel_cartridge_instance)

#endregion

#region Spawn blocking

## Connects entered and exit signals for [member spawn_blocking_area]
func _connect_signals() -> void:
	spawn_blocking_area.body_entered.connect(_on_spawn_blocking_area_body_entered)
	spawn_blocking_area.body_exited.connect(_on_spawn_blocking_area_body_exited)

	GlobalEventBus.shop_closed.connect(empty_cartridge_queue)


## Called when a body enters [member spawn_blocking_area]. If its a cartridge, adds it to [member _spawn_blocking_cartridges]
func _on_spawn_blocking_area_body_entered(body: Node3D) -> void:
	if not body is Cartridge:
		return
	var cartridge: Cartridge = body as Cartridge

	if _spawn_blocking_cartridges.has(cartridge):
		return
	_append_spawn_blocking_cartridge(cartridge)


## Called when a body enters [member spawn_blocking_area]. If its a cartridge, removes it from [member _spawn_blocking_cartridges] and tries emptying the queue.
func _on_spawn_blocking_area_body_exited(body: Node3D) -> void:
	if not body is Cartridge:
		return
	var cartridge: Cartridge = body as Cartridge

	if not _spawn_blocking_cartridges.has(cartridge):
		return
	_erase_spawn_blocking_cartridge(cartridge)

	empty_cartridge_queue()


## Use this method instead of [code]_spawn_blocking_cartridges.append(cartridge)[/code] [br]
## Additionally updates [member is_spawn_blocked]
func _append_spawn_blocking_cartridge(cartridge: Cartridge) -> void:
	_spawn_blocking_cartridges.append(cartridge)
	_update_spawn_area_blocked_indicator_visibility()


## Use this method instead of [code]_spawn_blocking_cartridges.erase(cartridge)[/code] [br]
## Additionally updates [member is_spawn_blocked]
func _erase_spawn_blocking_cartridge(cartridge: Cartridge) -> void:
	_spawn_blocking_cartridges.erase(cartridge)
	_update_spawn_area_blocked_indicator_visibility()


func _on_parcel_destroyed() -> void:
	_current_package = null
	_update_spawn_area_blocked_indicator_visibility()
	parcel_destroyed_stream.play()


## Called to update [member _is_spawn_blocked]
func _get_is_spawn_blocked() -> bool:
	return not _spawn_blocking_cartridges.is_empty() or _current_package != null


## Sets the visibility of the [_spawn_area_blocked_indicator], depending on if [member _is_spawn_blocked].
func _update_spawn_area_blocked_indicator_visibility() -> void:
	_spawn_area_blocked_indicator.visible = _get_is_spawn_blocked() and not cartridge_queue.is_empty()

#endregion
