
extends Control

@export var radius := 75.0

var touch_index := -1
var joystick_direction := Vector2.ZERO
var center := Vector2.ZERO
var knob_position := Vector2.ZERO

func _ready():
	center = Vector2(110, size.y - 120)
	knob_position = center
	queue_redraw()

func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed and touch_index == -1:
			if event.position.distance_to(center) < radius * 1.8:
				touch_index = event.index
		elif not event.pressed and event.index == touch_index:
			touch_index = -1
			joystick_direction = Vector2.ZERO
			knob_position = center
			update_luka()

	elif event is InputEventScreenDrag and event.index == touch_index:
		var offset = event.position - center
		knob_position = center + offset.limit_length(radius)
		joystick_direction = offset.limit_length(radius) / radius
		update_luka()

	queue_redraw()

func update_luka():
	get_parent().get_parent().get_node("Luka").direction = joystick_direction

func _draw():
	draw_circle(center, radius, Color(0.2, 0.2, 0.2, 0.5))
	draw_circle(knob_position, 30, Color(0.8, 0.8, 0.8, 0.8))
