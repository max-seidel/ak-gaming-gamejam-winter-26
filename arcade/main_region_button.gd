extends Button
class_name MainRegionButton
## Button that when clicked returns the camera to the main region.
## Disabled during game and invisible while in main region


#region Node Notifications

func _enter_tree() -> void:
	pass


func _ready() -> void:
	ArcadeRegion.overview_region.region_left.connect(func() -> void: visible = true)
	ArcadeRegion.overview_region.region_entered.connect(func() -> void: visible = false)
	Game.game_over.connect(func() -> void: disabled = false)
	Game.game_loaded.connect(func() -> void: disabled = true)


func _process(_delta: float) -> void:
	pass

#endregion
