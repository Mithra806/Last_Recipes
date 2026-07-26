extends CharacterBody2D

const SPEED = 60.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	var input_vector := Vector2.ZERO
	input_vector.x = Input.get_axis("ui_left", "ui_right")
	input_vector.y = Input.get_axis("ui_up", "ui_down")
	input_vector = input_vector.normalized()

	velocity = input_vector * SPEED
	move_and_slide()

	if input_vector.length() > 0:
		if input_vector.x > 0:
			animated_sprite.play("walk_right")
		elif input_vector.x < 0:
			animated_sprite.play("walk_left")
		elif input_vector.y > 0:
			animated_sprite.play("walk_down")
		elif input_vector.y < 0:
			animated_sprite.play("walk_up")
	else:
		animated_sprite.stop()
