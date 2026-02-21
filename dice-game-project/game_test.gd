extends Node2D

@export var dice_scenes: Array[PackedScene]
@onready var spawn_button: Button = $Button
@onready var score_label: Label = $Label
@onready var round_label: Label = $Label2

var total_score: int = 0
var current_round: int = 1
var target_score: int = 100
var dice_spawned: int = 0
var max_dice_per_round: int = 5

func _ready():
	update_ui()
	setup_round()

func setup_round():
	total_score = 0
	dice_spawned = 0
	target_score = 100 + (current_round - 1) * 50
	spawn_button.disabled = false
	update_ui()


func _on_button_pressed() -> void:
	if dice_spawned >= max_dice_per_round:
		print("Лимит кубиков достигнут")
		return
	
	if dice_scenes.size() > 0:
		var random_dice_scene = dice_scenes[randi() % dice_scenes.size()]
		var new_dice: Dice = random_dice_scene.instantiate()
		add_child(new_dice)
		
		new_dice.dice_level = randi_range(1, 3)
		new_dice.position = Vector2(randf_range(50, 400), randf_range(50, 400))
		
		total_score += new_dice.get_points()
		dice_spawned += 1
		
		check_round_complete()
		update_ui()
	


func check_round_complete():
	if total_score >= target_score:
		complete_round()
	elif dice_spawned >= max_dice_per_round:
		fail_round()

func complete_round():
	print("Раунд " + str(current_round) + " завершен!")
	current_round += 1
	setup_round()

func fail_round():
	print("Раунд провален. Начало заново")
	setup_round()

func update_ui():
	score_label.text = "Очки: " + str(total_score) + "/" + str(target_score)
	round_label.text = "Раунд: " + str(current_round) + "  Кубиков: " + str(dice_spawned) + "/" + str(max_dice_per_round)
