extends StaticBody2D


@onready var shatter_rock_collision_shape: CollisionShape2D = %ShatterRockCollisionShape
@onready var shatter_sound: AudioStreamPlayer = %ShatterSound


func _ready() -> void:
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(shatter_sound.stream)


func player_collision(_player: CharacterBody2D, _collision: KinematicCollision2D) -> void:
	shatter_sound.finished.connect(queue_free)
	shatter_sound.play()
	disable.call_deferred()


func disable() -> void:
	shatter_rock_collision_shape.disabled = true
	hide()
