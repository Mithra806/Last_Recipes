extends Control

@onready var bar_background: ColorRect = $BarBackground
@onready var good_zone: ColorRect = $GoodZone
@onready var marker: ColorRect = $Marker
@onready var instruction_label: Label = $InstructionLabel
@onready var progress_label: Label = $ProgressLabel
@onready var food_icon: TextureRect = $FoodIcon

var marker_speed := 150.0
var direction := 1
var hits_needed := 6
var hits := 0
var bar_left: float
var bar_right: float

func _ready() -> void:
	bar_left = bar_background.position.x
	bar_right = bar_background.position.x + bar_background.size.x - marker.size.x

	var day = GameManager.current_day
	var recipe = GameManager.day_data[day]
	instruction_label.text = "Cooking " + recipe["recipe_name"] + "! Press SPACE when the marker hits the green zone!"
	if recipe.has("food_icon"):
		food_icon.texture = load(recipe["food_icon"])
	update_progress_label()

func _process(delta: float) -> void:
	marker.position.x += marker_speed * direction * delta
	if marker.position.x >= bar_right:
		marker.position.x = bar_right
		direction = -1
	elif marker.position.x <= bar_left:
		marker.position.x = bar_left
		direction = 1

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		check_hit()

func check_hit() -> void:
	var marker_center = marker.position.x + marker.size.x / 2
	var zone_left = good_zone.position.x
	var zone_right = good_zone.position.x + good_zone.size.x
	if marker_center >= zone_left and marker_center <= zone_right:
		hits += 1
		update_progress_label()
		if hits >= hits_needed:
			finish_minigame()
	else:
		instruction_label.text = "Missed! Try again."

func update_progress_label() -> void:
	progress_label.text = "Hits: " + str(hits) + " / " + str(hits_needed)

func finish_minigame() -> void:
	GameManager.go_to_table_scene()
