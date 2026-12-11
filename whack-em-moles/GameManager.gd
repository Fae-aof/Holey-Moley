extends Node

var score = 0
var high_score = 0

func update_high_score():
	high_score = max(score, high_score)
