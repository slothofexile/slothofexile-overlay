extends Node3D
 
# 3.29 version only had one animation (flag flutter)
# but 3.30 has 3 and apparently it's an issue without something like this

# just quirks of implementing in godot 

func _ready() -> void:
	var original: AnimationPlayer = $AnimationPlayer
	var library := original.get_animation_library(&"")
	var names := library.get_animation_list()
	
	# the original player takes the first animation, new players take the rest
	original.play(names[0])
	for i in range(1, names.size()):
		var extra := AnimationPlayer.new()
		extra.add_animation_library(&"", library)
		add_child(extra)
		extra.play(names[i])
 
