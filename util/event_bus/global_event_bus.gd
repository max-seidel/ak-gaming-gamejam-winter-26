extends Node
# A static class that holds signals to be connected and emitted from across the project.


@warning_ignore_start("unused_signal")

## Emitted when the anchor the current camera is meant to be at changes.
signal updated_camera_anchor(new_anchor: Marker3D)

## Emitted when jump game is told to reload
signal reload_jump_game()

## Emitted when the ArcadeRegion inspected by the Camera changes
signal current_region_changed()

## Emitted when the ArcadeRegion inspected by the Camera changes back to the overview region
signal back_to_overview()

## Emitted when the ArcadeRegion switches from the shop region to another region
signal shop_closed()

@warning_ignore_restore("unused_signal")
pass