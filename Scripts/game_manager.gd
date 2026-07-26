extends Node

var current_day := 1

var day_data := {
	1: {
		"recipe_name": "Rice Pudding",
		"food_icon": "res://Art/food/rice_pudding.png",
		"intro_lines": ["Talia, come here, help me with the rice pudding today."],
		"story_lines": [
			"Did I ever tell you about the summer I spent at your great-grandmother's farm?",
			"I was younger than you are now. Maybe eight, nine years old.",
			"She used to make rice pudding every Sunday, no matter how hot it was outside.",
			"I'd sit on the counter and steal spoonfuls before it even cooled down.",
			"She'd swat my hand away with a wooden spoon, but she was always smiling when she did it.",
			"I think that's why I make it the same way, even now. It tastes like being small again."
		]
	},
	2: {
		"recipe_name": "Lentil Soup",
		"food_icon": "res://Art/food/lentil_soup.png",
		"intro_lines": ["Today we're making lentil soup, just like my mother taught me."],
		"story_lines": [
			"Your grandfather proposed to me over a bowl of this soup, you know.",
			"We didn't have much money back then. He couldn't afford a fancy dinner.",
			"So he made this instead, in his mother's kitchen, and he was so nervous he oversalted it.",
			"I said yes anyway. I think I knew before he even asked.",
			"Every time I make this now, I taste a little bit of that nervous, salty soup.",
			"Funny what stays with you — not the big things, just the small, imperfect ones."
		]
	},
	3: {
		"recipe_name": "Fresh Bread",
		"food_icon": "res://Art/food/bread.png",
		"intro_lines": [],
		"story_lines": []
	}
}

func advance_day() -> void:
	current_day += 1

func go_to_bedroom() -> void:
	get_tree().change_scene_to_file("res://scenes/bedroom.tscn")

func go_to_kitchen() -> void:
	get_tree().change_scene_to_file("res://scenes/kitchen.tscn")

func go_to_minigame() -> void:
	get_tree().change_scene_to_file("res://scenes/minigame.tscn")

func go_to_table_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/table_scene.tscn")

func go_to_ending() -> void:
	get_tree().change_scene_to_file("res://scenes/ending.tscn")
