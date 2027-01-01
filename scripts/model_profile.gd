class_name ModelProfile
extends Resource

# one of these per selectable model, saved as a .tres next to the model's own scene
# so main.tscn and the other scripts never need to know about a particular model


@export_group("Identity")
# stable key that will be saved in the ini, never rename it after release
# or users' saved choice stops matching
@export var id: StringName = &""
# what a future settings dropdown would show
# will probably build that feature when 3.31 rolls around... maybe
@export var display_name: String = ""


@export_group("Model")
# inherited scene of the .glb that holds its material overrides
# animation autoplay/speed, etc... so none of that ends up in main.tscn
@export var scene: PackedScene


# future me >> need to standardize the workflow in blender so this doesn't become a problem
@export_group("Fit Corrections")
# overlay_main aims ModelRoot assuming the model faces +Z at yaw 0
@export_range(-180.0, 180.0) var facing_offset_degrees: float = 0.0

# uniform scale and offset to make a model's footprint match the others
# so the existing area presets (camera, shadow) keep looking right-ish
@export var model_scale: float = 1.0
@export var model_offset: Vector3 = Vector3.ZERO
