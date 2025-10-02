extends Node2D

var speed = 400
var bounds_left = 64
var bounds_right = 960

func _process(delta):
	var direction = 0
	if Input.is_action_pressed("ui_left"):
		direction -= 1
	if Input.is_action_pressed("ui_right"):
		direction += 1

	position.x += direction * speed * delta
	position.x = clamp(position.x, bounds_left, bounds_right)
