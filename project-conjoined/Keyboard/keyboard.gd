extends CharacterBody2D

const SPEED = 5.0

func _physics_process(delta: float) -> void:
	
	global_position += Vector2(
			(SPEED if Input.is_action_pressed("right") else 0.0)+(-SPEED if Input.is_action_pressed("left") else 0.0),
			(SPEED if Input.is_action_pressed("down") else 0.0)+(-SPEED if Input.is_action_pressed("up") else 0.0)
		)
