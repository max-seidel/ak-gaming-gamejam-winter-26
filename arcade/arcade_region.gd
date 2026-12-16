extends Area3D
class_name ArcadeRegion
## A Arcade Region is a clickable area that when clicked moves the camera towards it.

#region Members

## Emitted when region is left
signal region_left()
## Emitted when region is entered
signal region_entered()

## The fallback region, which other regions are selectable from. Only when the camera is here, other Regions are clickable
@export var is_main_region: bool = false
static var overview_region: ArcadeRegion

## The identifier for the region
@export var region: StringName

static var current_region: ArcadeRegion:
    set(new_current_region):
        if current_region == new_current_region:
            return
        if current_region != null and current_region.marker == new_current_region.marker:
            return
        if current_region:
            current_region.region_left.emit()
        current_region = new_current_region
        if current_region:
            current_region.region_entered.emit()
        GlobalEventBus.current_region_changed.emit()

@export var hover_set_visible_component: HoverSetVisibleComponent

@export var marker: Marker3D

@export var push_input_component: PushInputToViewportComponent

#region Node Notifications

func _enter_tree() -> void:
    if is_main_region:
        overview_region = self
        GlobalEventBus.back_to_overview.connect(back_to_overview)
    _connect_signals()


func _ready() -> void:
    pass


func _process(_delta: float) -> void:
    pass

#endregion

#region Selection

func _connect_signals() -> void:
    GlobalEventBus.current_region_changed.connect(update_hover_component_enabled)


func update_hover_component_enabled() -> void:
    if is_main_region:
        return
    hover_set_visible_component.is_enabled = current_region.marker != self.marker
    _activate_push_input()


func region_clicked() -> void:
    current_region = self
    
    GlobalEventBus.updated_camera_anchor.emit(current_region.marker)
    
    hover_set_visible_component.is_enabled = false


static func back_to_overview() -> void:
    current_region = overview_region

    GlobalEventBus.updated_camera_anchor.emit(current_region.marker)
    
    
func _activate_push_input() -> void:
    if not push_input_component:
        return
    
    push_input_component.enabled = current_region.marker == self.marker

#endregion
