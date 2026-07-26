extends Control

@onready var quote_label: Label = $Label
@onready var credits_label: Label = $CreditsLabel

func _ready() -> void:
	quote_label.modulate.a = 0.0
	credits_label.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_interval(1.0)
	tween.tween_property(quote_label, "modulate:a", 1.0, 2.0)
	tween.tween_interval(3.0)
	tween.tween_property(quote_label, "modulate:a", 0.0, 1.5)
	tween.tween_property(credits_label, "modulate:a", 1.0, 1.5)
