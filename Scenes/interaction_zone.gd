extends Area2D

var player_in_range := false
var player_ref: Node2D = null

func _on_body_entered(body: Node2D) -> void:
	print("something entered: ", body.name)
	if body.is_in_group("player"):
		player_in_range = true
		player_ref = body

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		player_ref = null

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("ui_accept"):
		get_parent().start_conversation(player_ref)
