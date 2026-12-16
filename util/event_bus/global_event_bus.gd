extends Node
# A static class that holds signals to be connected and emitted from across the project.

#region Camera Anchor Point

## Emitted when the anchor the current camera is meant to be at changes.
signal updated_camera_anchor(new_anchor: Marker3D)

## Emitted when jump game is told to reload
signal reload_jump_game()


signal current_region_changed()

signal back_to_overview()

signal shop_closed()

#endregion