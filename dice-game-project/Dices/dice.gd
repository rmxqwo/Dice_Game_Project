extends Node2D
class_name Dice

var score_value: int = 0
var dice_level: int = 1

func _ready():
	calculate_score()

func calculate_score():
	score_value = dice_level * 10

func get_points():
	return score_value
