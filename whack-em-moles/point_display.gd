extends Label

@export var value : int

func start(spot : Vector2):
	global_position = spot
	if value >= 0:
		text = "+" + str(value)
	else: 
		text = str(value)
	var tween = create_tween()
	tween.tween_property(self, "global_position", spot + Vector2(0, -50), 1.5)
	var tweenB = create_tween()
	tweenB.tween_property(self, "modulate:a", 0.1, 1.5)
	await get_tree().create_timer(2).timeout
	queue_free()
