extends Button

var gold_chance = 0.1

var value = 1

var time_limit
var time_max = 1.3
var time_min = 0.8
var bonked = false

signal score_up 

func _ready() -> void:
	disabled = true

func pop():
	time_limit = randf_range(time_min, time_max)
	if randf_range(0, 1) <= gold_chance:
		value = 3
	disabled = false
	await get_tree().create_timer(time_limit).timeout
	if !bonked:
		disabled = true
	bonked = false

func _on_pressed() -> void:
	bonked = true
	disabled = true
	score_up.emit(value)
	value = 1
