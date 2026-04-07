extends StaticBody2D


@onready var ice_cracking_sound: AudioStreamPlayer = %IceCrackingSound
@onready var ice_cracked_sound: AudioStreamPlayer = %IceCrackedSound


func _ready() -> void:
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(ice_cracking_sound.stream)
		AudioServer.register_stream_as_sample(ice_cracked_sound.stream)


func player_collision(player: CharacterBody2D, collision: KinematicCollision2D) -> void:
	player.set_physics_process(false)
	ice_cracking_sound.finished.connect(func (): 
		player.fall(global_position, collision.get_travel())
		ice_cracked_sound.finished.connect(get_tree().reload_current_scene)
		ice_cracked_sound.play()
	)
	ice_cracking_sound.play()
