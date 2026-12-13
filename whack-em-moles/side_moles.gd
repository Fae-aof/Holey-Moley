extends Node2D

var moles 
var maxs = []
var mins = []

var timer = 0
var cooldown_max = 7
var cooldown_min = 5
var cooldown = cooldown_max

var milestone_timer = 0

func _ready() -> void:
	moles = get_children()
	for i in moles:
		mins.append(i.get_node("Min").global_position)
		maxs.append(i.get_node("Max").global_position)
		print(mins)
		print(maxs)
		i.get_node("Min").queue_free()
		i.get_node("Max").queue_free()

func _process(delta: float) -> void:
	timer += delta
	milestone_timer += delta
	if milestone_timer >= 15:
		cooldown_max -= 1.8
		cooldown_min -= 1.5
		milestone_timer = 0
	if timer >= cooldown:
		pop_mole()
		timer = 0
		cooldown = randf_range(cooldown_min, cooldown_max)

func pop_mole():
	var side = randi_range(0, moles.size() - 1)
	var rand_x = randf_range(mins[side].x, maxs[side].x)
	var rand_y = randf_range(mins[side].y, maxs[side].y)
	moles[side].global_position = Vector2(rand_x, rand_y)
	moles[side].pop()
	
