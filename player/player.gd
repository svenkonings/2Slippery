extends CharacterBody2D


const PLAYER_UP = preload("uid://x4e6ecclfq58")
const PLAYER_DOWN = preload("uid://b0kth18klgm0e")
const PLAYER_LEFT = preload("uid://b7p8oc2dx7eo1")
const PLAYER_RIGHT = preload("uid://nhoeolinmxm6")

const SPEED = 150.0

@onready var player_sprite: Sprite2D = %PlayerSprite

func _physics_process(delta: float) -> void:
	# Player can only move when they've stopped sliding
	if velocity == Vector2.ZERO:
		if Input.is_action_pressed("ui_up"):
			player_sprite.texture = PLAYER_UP
			velocity = Vector2.UP * SPEED
		elif Input.is_action_pressed("ui_down"):
			player_sprite.texture = PLAYER_DOWN
			velocity = Vector2.DOWN * SPEED
		elif Input.is_action_pressed("ui_left"):
			player_sprite.texture = PLAYER_LEFT
			velocity = Vector2.LEFT * SPEED
		elif Input.is_action_pressed("ui_right"):
			player_sprite.texture = PLAYER_RIGHT
			velocity = Vector2.RIGHT * SPEED
	
	# Apply movement
	if velocity != Vector2.ZERO:
		var collision := move_and_collide(velocity * delta)
		if collision:
			global_position = global_position.snappedf(16)
			velocity = Vector2.ZERO
