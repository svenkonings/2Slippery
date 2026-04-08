extends CharacterBody2D


const PLAYER_UP := preload("uid://x4e6ecclfq58")
const PLAYER_DOWN := preload("uid://b0kth18klgm0e")
const PLAYER_LEFT := preload("uid://b7p8oc2dx7eo1")
const PLAYER_RIGHT := preload("uid://nhoeolinmxm6")
const LEVEL_3 := "uid://cj8x3ydj2lqs3"

const SPEED := 150.0

@onready var player_sprite: Sprite2D = %PlayerSprite
@onready var bump_sound: AudioStreamPlayer = %BumpSound
@onready var transition: Transition = %Transition

var last_position := Vector2.ZERO
var code_step := 0


func _ready() -> void:
	last_position = global_position
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(bump_sound.stream)


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		transition.reset()
	# Player can only move when they've stopped sliding
	if velocity == Vector2.ZERO:
		if Input.is_action_just_pressed("ui_up"):
			player_sprite.texture = PLAYER_UP
			velocity = Vector2.UP * SPEED
		elif Input.is_action_just_pressed("ui_down"):
			player_sprite.texture = PLAYER_DOWN
			velocity = Vector2.DOWN * SPEED
		elif Input.is_action_just_pressed("ui_left"):
			player_sprite.texture = PLAYER_LEFT
			velocity = Vector2.LEFT * SPEED
		elif Input.is_action_just_pressed("ui_right"):
			player_sprite.texture = PLAYER_RIGHT
			velocity = Vector2.RIGHT * SPEED
	
	# Apply movement
	if velocity != Vector2.ZERO:
		var collision := move_and_collide(velocity * delta)
		# Stop moving and snap to tile on collision
		if collision:
			global_position = global_position.snappedf(16)
			velocity = Vector2.ZERO
			# Play bump sound if the player moved
			if last_position != global_position:
				bump_sound.play()
				last_position = global_position
			# Notify the collider
			var collider := collision.get_collider()
			if collider.has_method("player_collision"):
				collider.player_collision(self, collision)
	
	check_code()


func check_code() -> void:
	if not (
		Input.is_action_just_pressed("ui_up") ||
		Input.is_action_just_pressed("ui_down") ||
		Input.is_action_just_pressed("ui_left") ||
		Input.is_action_just_pressed("ui_right") ||
		Input.is_action_just_pressed("A") ||
		Input.is_action_just_pressed("B")
	):
		return
	
	if (
		code_step == 0 && Input.is_action_just_pressed("ui_up") ||
		code_step == 1 && Input.is_action_just_pressed("ui_up") ||
		code_step == 2 && Input.is_action_just_pressed("ui_down") ||
		code_step == 3 && Input.is_action_just_pressed("ui_down") ||
		code_step == 4 && Input.is_action_just_pressed("ui_left") ||
		code_step == 5 && Input.is_action_just_pressed("ui_right") ||
		code_step == 6 && Input.is_action_just_pressed("ui_left") ||
		code_step == 7 && Input.is_action_just_pressed("ui_right") ||
		code_step == 8 && Input.is_action_just_pressed("A") ||
		code_step == 9 && Input.is_action_just_pressed("B")
	):
		code_step += 1
	else:
		code_step = 0
	
	if code_step == 10:
		transition.transition_to.call_deferred(LEVEL_3)


func fall(fall_position: Vector2, fall_direction: Vector2) -> void:
	global_position = fall_position
	player_sprite.texture = PLAYER_UP
	var fall_angle := fall_direction.rotated(0.5 * PI).angle()
	player_sprite.rotate(fall_angle)
	
