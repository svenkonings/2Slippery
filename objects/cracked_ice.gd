extends Area2D


const BROKEN_ICE := preload("uid://ty8xrtgvecjt")

@onready var cracked_ice_collision_shape: CollisionShape2D = %CrackedIceCollisionShape
@onready var ice_cracking_sound: AudioStreamPlayer = %IceCrackingSound


func _ready() -> void:
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(ice_cracking_sound.stream)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		ice_cracking_sound.finished.connect(queue_free)
		ice_cracking_sound.play()
		disable.call_deferred()
		spawn_broken_ice.call_deferred()


func spawn_broken_ice() -> void:
	var broken_ice: StaticBody2D = BROKEN_ICE.instantiate()
	add_sibling(broken_ice)
	broken_ice.global_position = global_position


func disable() -> void:
	cracked_ice_collision_shape.disabled = true
	hide()
