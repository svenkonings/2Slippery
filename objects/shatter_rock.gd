extends StaticBody2D


@onready var shatter_rock_collision_shape: CollisionShape2D = %ShatterRockCollisionShape
@onready var shatter_sound: AudioStreamPlayer = %ShatterSound


func player_collision(_player: CharacterBody2D, _collision: KinematicCollision2D) -> void:
	shatter_sound.finished.connect(queue_free)
	shatter_sound.play()
	disable.call_deferred()


func disable() -> void:
	shatter_rock_collision_shape.disabled = true
	hide()
