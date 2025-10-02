extends Node2D

var score = 0
var combo_count = 0

func _ready():
	# Initialize UI or variables here if needed
	pass

func on_catch_zone_body_entered(body):
	# Check if the caught body is a GoodPastry
	if "GoodPastry" in body.name:
		score += 20 
		combo_count += 1
		print("Caught GoodPastry! Score:", score, "Combo:", combo_count)
		body.queue_free()
		
		# TODO: play ding sound, show particles, update UI, etc.

	# Check if the caught body is a BadItem
	elif "BadItem" in body.name:
		combo_count = 0
		score -= 10
		print("Caught BadItem! Score:", score, "Combo reset.")
		body.queue_free()
		
		# TODO: play buzz sound, flash tray, update UI, etc.
