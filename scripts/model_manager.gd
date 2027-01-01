class_name ModelManager
extends Node

# swaps which model is shown inside ModelSlot
# the shadow plane, camera and overlay_main never need to know which model is loaded

@export var model_slot: Node3D

# future me >> 
# drag the ModelProfile .tres files in here, one per model
@export var profiles: Array[ModelProfile] = []

@export var default_model_id: StringName = &"v3_30"

var current_model: Node3D


func _ready() -> void:
	set_model(default_model_id)


func set_model(model_id: StringName) -> void:
	var profile: ModelProfile
	for p in profiles:
		if p.id == model_id:
			profile = p
			break
	assert(profile, "[ModelManager] No ModelProfile with id '%s'" % model_id)

	var instance: Node3D = profile.scene.instantiate()

	if current_model:
		model_slot.remove_child(current_model)
		current_model.queue_free()

	# per-model corrections go on the slot, so the model scene's own root transform stays untouched
	# the shadow plane is NOT under the slot, so it isn't scaled or rotated by these
	model_slot.rotation_degrees = Vector3(0.0, profile.facing_offset_degrees, 0.0)
	model_slot.scale = Vector3.ONE * profile.model_scale
	model_slot.position = profile.model_offset

	model_slot.add_child(instance)
	current_model = instance
	print("[ModelManager] Loaded model '%s' (%s)" % [profile.id, profile.display_name])
