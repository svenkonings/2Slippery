extends Area2D


@export var next_scene_path: String

@onready var level_complete_sound: AudioStreamPlayer = %LevelCompleteSound
@onready var level_complete_particles: GPUParticles2D = %LevelCompleteParticles


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		level_complete_particles.emitting = true
		level_complete_sound.finished.connect(func(): get_tree().change_scene_to_file(next_scene_path))
		level_complete_sound.play()
