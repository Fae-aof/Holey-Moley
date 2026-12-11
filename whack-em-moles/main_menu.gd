extends CanvasLayer

@onready var high_score_label: Label = $"High Score"

func _ready() -> void:
	update_highscore()


func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")

func update_highscore():
	high_score_label.text = "High Score: " + str(GameManager.high_score)
