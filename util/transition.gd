class_name Transition extends ColorRect


@onready var animation_player: AnimationPlayer = %AnimationPlayer


func _ready() -> void:
	modulate.a = 255
	animation_player.play_backwards("fade")


func reset() -> void:
	animation_player.animation_finished.connect(func(_anim_name: StringName):
		get_tree().reload_current_scene()
	)
	animation_player.play("fade")


func transition_to(next_scene_path: String) -> void:
	animation_player.animation_finished.connect(func(_anim_name: StringName):
		get_tree().change_scene_to_file(next_scene_path)
	)
	animation_player.play("fade")
