extends Label

@export var value : int

func start(spot : Vector2):
	global_position = spot
	if value >= 0:
		text = "+" + str(value)
	else: 
		text = str(value)
	var tween = create_tween()
	tween.tween_property(self, "global_position", spot + Vector2(0, -75), 0.8)
	var tweenB = create_tween()
	tweenB.tween_property(self, "modulate:a", 0.1, 0.8)
	await get_tree().create_timer(0.8).timeout
	queue_free()
