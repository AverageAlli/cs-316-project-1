extends Area2D

var fall_speed = 200
var score_value = 20
var combo_weight = 1
var despawn_margin = 100

signal caught(score_value, combo_weight, world_position)
signal missed()

func _process(delta):
	position.y += fall_speed * delta

	if position.y > get_viewport_rect().size.y + despawn_margin:
		emit_signal("missed")
		queue_free()
