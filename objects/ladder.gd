extends Area2D


@export var next_scene: PackedScene

@onready var level_complete_sound: AudioStreamPlayer = %LevelCompleteSound


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		level_complete_sound.finished.connect(func(): get_tree().change_scene_to_packed(next_scene))
		level_complete_sound.play()
