
extends CharacterBody2D

@export var speed: float = 180.0

var direction := Vector2.ZERO

@onready var sprite = $AnimatedSprite2D

func _physics_process(_delta):
	velocity = direction.normalized() * speed
	move_and_slide()

	if direction == Vector2.ZERO:
		sprite.stop()
	elif abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			sprite.play("walk_right")
		else:
			sprite.play("walk_left")
	else:
		if direction.y > 0:
			sprite.play("walk_down")
		else:
			sprite.play("walk_up")
