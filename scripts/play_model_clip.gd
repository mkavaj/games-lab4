extends Node3D

@export var clip: StringName

func _ready() -> void:
	var animators := $Model.find_children("*", "AnimationPlayer", true, false)
	for node in animators:
		var animator := node as AnimationPlayer
		if animator.has_animation(clip):
			animator.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
			animator.play(clip)
			return
