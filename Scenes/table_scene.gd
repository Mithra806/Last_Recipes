extends Node2D

@onready var dialogue_box = $DialogueBox

func _ready() -> void:
	var day = GameManager.current_day
	var lines: Array[String] = []
	for line in GameManager.day_data[day]["story_lines"]:
		lines.append(line)
	dialogue_box.start_dialogue("Elena", lines)
	dialogue_box.dialogue_finished.connect(_on_story_finished, CONNECT_ONE_SHOT)

func _on_story_finished() -> void:
	GameManager.advance_day()
	GameManager.go_to_bedroom()
