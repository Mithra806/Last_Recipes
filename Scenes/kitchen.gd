extends Node2D

@onready var elena = $Elena

func _ready() -> void:
	if GameManager.current_day >= 3:
		elena.visible = false
		elena.get_node("InteractionZone").monitoring = false
		await get_tree().create_timer(3.0).timeout
		GameManager.go_to_ending()
