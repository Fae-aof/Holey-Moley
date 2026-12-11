extends CanvasLayer

@onready var mole_spots_parent: MarginContainer = $"Mole Spots Parent"
@onready var score_label: Label = $"Score Label"
@onready var time_label: Label = $"Time Label"

@onready var game_over_panel: Panel = $"Game Over Panel"
@onready var end_score_label: Label = $"Game Over Panel/End Score Label"
@onready var play_again: Button = $"Game Over Panel/Play Again"
@onready var main_menu: Button = $"Game Over Panel/Main Menu"

var mole_spots
var cooldown 
var cooldown_max = 1.35
var cooldown_min = 0.65
var timer = 0

var time = 10

func _ready() -> void:
	GameManager.score = 0
	mole_spots = mole_spots_parent.get_children()
	set_cooldown()
	for i in mole_spots:
		i.connect("score_up", score_up)

func _process(delta: float) -> void:
	time -= delta
	time_label.text = "Time: " + str(roundi(time))
	timer += delta
	if timer >= cooldown:
		var spot_num = randi_range(0, mole_spots.size()-1)
		mole_spots[spot_num].pop()
		set_cooldown()
		timer = 0
	if time <= 0:
		game_end()

func set_cooldown():
	cooldown = randf_range(cooldown_min, cooldown_max)

func score_up(value : int):
	GameManager.score += value
	score_label.text = "Score: " + str(GameManager.score)

func game_end():
	GameManager.update_high_score()
	game_over_panel.show()
	end_score_label.text = "Score: " + str(GameManager.score)
	play_again.disabled = true
	main_menu.disabled = true
	get_tree().paused = true
	await get_tree().create_timer(1).timeout
	play_again.disabled = false
	main_menu.disabled = false


func _on_play_again_pressed() -> void:
	game_over_panel.hide()
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	game_over_panel.hide()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Main Menu.tscn")
