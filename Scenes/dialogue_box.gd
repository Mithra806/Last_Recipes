extends Control

signal dialogue_finished

@onready var speaker_name: Label = $Panel/SpeakerName
@onready var dialogue_text: RichTextLabel = $Panel/DialogueText

var lines: Array[String] = []
var current_line: int = 0
var is_typing: bool = false
var skip_requested: bool = false
var typing_speed: float = 0.02

func _ready() -> void:
	visible = false
	dialogue_text.bbcode_enabled = true

func start_dialogue(speaker: String, dialogue_lines: Array[String]) -> void:
	speaker_name.text = speaker
	lines = dialogue_lines
	current_line = 0
	visible = true
	show_line()

func show_line() -> void:
	if current_line >= lines.size():
		end_dialogue()
		return
	is_typing = true
	skip_requested = false
	dialogue_text.text = ""
	var full_text: String = lines[current_line]
	for i in range(full_text.length()):
		if skip_requested:
			break
		dialogue_text.text += full_text[i]
		await get_tree().create_timer(typing_speed).timeout
	dialogue_text.text = full_text
	is_typing = false

func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_accept"):
		if is_typing:
			skip_requested = true
		else:
			current_line += 1
			show_line()

func end_dialogue() -> void:
	visible = false
	dialogue_finished.emit()
