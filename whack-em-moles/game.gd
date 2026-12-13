extends CanvasLayer

@onready var mole_spots_parent: Node2D = $"Mole Spots Parent"
@onready var score_label: Label = $"Score Label"
@onready var time_label: Label = $"Time Label"
@onready var high_score_label: Label = $"High Score Label"

@onready var game_over_panel: Panel = $"Game Over Panel"
@onready var end_score_label: Label = $"Game Over Panel/End Score Label"
@onready var end_high_score_label: Label = $"Game Over Panel/End High Score Label"
@onready var play_again: Button = $"Game Over Panel/Play Again"

@onready var blind_screen: Panel = $Blind
@onready var game_over_sound: AudioStreamPlayer2D = $"GameOver Sound"
@onready var start_game_sound: AudioStreamPlayer2D = $"StartGame Sound"
@onready var side_moles: Node2D = $"Side Moles"

var mole_spots
var cooldown 
var cooldown_max = 1.8
var cooldown_min = 1.2
var timer = 0

var time = 60
var milestone_timer = 0

func _ready() -> void:
	start_game_sound.play()
	high_score_label.text = "High Score: " + str(GameManager.high_score)
	GameManager.score = 0
	GameManager.connect("blind", blind)
	mole_spots = mole_spots_parent.get_children()
	set_cooldown()
	for i in get_tree().get_nodes_in_group("mole"):
		i.connect("score_up", score_up)
	

func _process(delta: float) -> void:
	time -= delta
	time_label.text = "Time: " + str(roundi(time))
	timer += delta
	milestone_timer += delta
	if milestone_timer >= 15:
		cooldown_max -= 0.5
		cooldown_min -= 0.35
		milestone_timer = 0
	if timer >= cooldown:
		var spot_num = randi_range(0, mole_spots.size()-1)
		if !mole_spots[spot_num].popped:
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
	high_score_label.text = "High Score: " + str(GameManager.high_score)

func game_end():
	game_over_sound.play()
	GameManager.update_high_score()
	game_over_panel.show()
	end_score_label.text = "Score: " + str(GameManager.score)
	end_high_score_label.text = "High Score: " + str(GameManager.high_score)
	play_again.disabled = true
	get_tree().paused = true
	await get_tree().create_timer(1).timeout
	play_again.disabled = false


func _on_play_again_pressed() -> void:
	game_over_panel.hide()
	get_tree().paused = false
	get_tree().reload_current_scene()


func blind():
	blind_screen.show()
	blind_screen.modulate.a = 1
	var tween = create_tween()
	tween.tween_property(blind_screen, "modulate:a", 0, 1.8)
	await get_tree().create_timer(1.8).timeout
	blind_screen.hide()
