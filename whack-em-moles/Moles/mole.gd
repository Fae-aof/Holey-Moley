extends Sprite2D

@onready var point_display = preload("res://Point Display.tscn")

@onready var button: Button = $Button

@export var mole_types : Array[Mole_Type]
@onready var normal_mole = preload("res://Moles/Normal Mole.tres")

@onready var boing: AudioStreamPlayer2D = $Boing
@onready var hit: AudioStreamPlayer2D = $Hit

var gold_chance = 0.1

var value = 1

var time_limit
var time_max = 1.44
var time_min = 1
var bonked = false
var popped = false

var milestone_timer = 0

@export var left = false
@export var right = false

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
	if !popped:
		boing.play()
		popped = true
		var mole_type = select_type()
		button.icon = mole_type.sprite
		var tween = create_tween()
		tween.tween_property(button, "position", Vector2(3, 143), 0.1)
		time_limit = randf_range(mole_type.wait_time_min, mole_type.wait_time_max)
		if milestone_timer >= 40:
			time_limit -= 0.25
		value = mole_type.value
		button.disabled = false
		await get_tree().create_timer(time_limit).timeout
		if !bonked:
			var tweenB = create_tween()
			tweenB.tween_property(button, "position", Vector2(3, 315), 0.1)
			button.disabled = true
		bonked = false
		popped = false


func _on_button_pressed() -> void:
	popped = false
	hit.play()
	if value == 0:
		GameManager.emit_signal("blind")
	var tweenB = create_tween()
	tweenB.tween_property(button, "position", Vector2(3, 315), 0.1)
	bonked = true
	button.disabled = true
	score_up.emit(value)
	var point = point_display.instantiate()
	point.value = value
	get_parent().add_child(point)
	var spot = global_position + Vector2(0, 160)
	if left:
		spot = global_position + Vector2(-200, 50)
	elif right:
		spot = global_position + Vector2(67, -89)
	point.start(spot)
