extends Sprite2D

@onready var point_display = preload("res://Point Display.tscn")

@onready var button: Button = $Button

@export var mole_types : Array[Mole_Type]
@onready var normal_mole = preload("res://Moles/Normal Mole.tres")

var gold_chance = 0.1

var value = 1

var time_limit
var time_max = 1.44
var time_min = 0.9
var bonked = false


signal score_up 

func _ready() -> void:
	button.disabled = true

func select_type():
	var chance = 0
	var random = randf_range(0, 1)
	for i in mole_types:
		chance += i.chance
		if random <= chance:
			return i
	return normal_mole

func pop():
	var mole_type = select_type()
	button.icon = mole_type.sprite
	var tween = create_tween()
	tween.tween_property(button, "position", Vector2(0, 135), 0.1)
	time_limit = randf_range(mole_type.wait_time_min, mole_type.wait_time_max)
	value = mole_type.value
	button.disabled = false
	await get_tree().create_timer(time_limit).timeout
	if !bonked:
		var tweenB = create_tween()
		tweenB.tween_property(button, "position", Vector2(0, 555), 0.1)
		button.disabled = true
	bonked = false


func _on_button_pressed() -> void:
	var tweenB = create_tween()
	tweenB.tween_property(button, "position", Vector2(0, 555), 0.1)
	bonked = true
	button.disabled = true
	score_up.emit(value)
	var point = point_display.instantiate()
	point.value = value
	get_parent().add_child(point)
	var spot = global_position + Vector2(-8, 55)
	point.start(spot)
