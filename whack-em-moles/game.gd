extends CanvasLayer

@onready var mole_spots_parent: MarginContainer = $"Mole Spots Parent"
@onready var score_label: Label = $"Score Label"
@onready var time_label: Label = $"Time Label"

var mole_spots
var score = 0

var cooldown 
var cooldown_max = 1.35
var cooldown_min = 0.65
var timer = 0

var time = 60

func _ready() -> void:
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

func set_cooldown():
	cooldown = randf_range(cooldown_min, cooldown_max)


func score_up(value : int):
	print('socr')
	score += value
	score_label.text = "Score: " + str(score)
