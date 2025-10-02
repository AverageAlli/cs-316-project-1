extends Area2D

var fall_speed = 250
var damage_value = 10
var despawn_margin = 100

signal hit_player(damage_value, world_position)
signal missed()

func _process(delta):
	position.y += fall_speed * delta

	if position.y > get_viewport_rect().size.y + despawn_margin:
		emit_signal("missed")
		queue_free()
