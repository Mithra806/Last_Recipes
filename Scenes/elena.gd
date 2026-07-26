extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var has_talked_today := false

func _ready() -> void:
	animated_sprite.play("cooking")

func start_conversation(player: Node2D) -> void:
	var direction: Vector2 = player.global_position - global_position
	if abs(direction.x) > abs(direction.y):
		animated_sprite.animation = "walk_right" if direction.x > 0 else "walk_left"
	else:
		animated_sprite.animation = "walk_down" if direction.y > 0 else "walk_up"
	animated_sprite.frame = 0
	animated_sprite.stop()

	var dialogue_box = get_parent().get_node("DialogueBox")
	var day = GameManager.current_day
	var lines: Array[String] = []
	for line in GameManager.day_data[day]["intro_lines"]:
		lines.append(line)
	dialogue_box.start_dialogue("Elena", lines)
	dialogue_box.dialogue_finished.connect(_on_intro_finished, CONNECT_ONE_SHOT)

func _on_intro_finished() -> void:
	GameManager.go_to_minigame()

func resume_cooking() -> void:
	animated_sprite.play("cooking")
