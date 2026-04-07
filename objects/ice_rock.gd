extends AnimatableBody2D


const SPEED := 150.0

@onready var bump_sound: AudioStreamPlayer = %BumpSound

var velocity: Vector2 = Vector2.ZERO
var last_position := Vector2.ZERO


func _ready() -> void:
	last_position = global_position
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(bump_sound.stream)


func _physics_process(delta: float) -> void:
	if velocity != Vector2.ZERO:
		var collision := move_and_collide(velocity * delta)
		# Stop moving and snap to tile on collision
		if collision:
			global_position = global_position.snappedf(16)
			velocity = Vector2.ZERO
			if last_position != global_position:
				bump_sound.play()
				last_position = global_position


func player_collision(_player: CharacterBody2D, collision: KinematicCollision2D) -> void:
	var direction := collision.get_travel().normalized()
	velocity = direction * SPEED
