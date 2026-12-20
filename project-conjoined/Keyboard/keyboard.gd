extends CharacterBody2D

const SPEED = 5.0

const MAXMOUSEDIST = 100.0

var mouseInPlay = true

@onready var mouse:Sprite2D = $Mouse

func _physics_process(delta: float) -> void:
	
	global_position += Vector2(
			(SPEED if Input.is_action_pressed("right") else 0.0)+(-SPEED if Input.is_action_pressed("left") else 0.0),
			(SPEED if Input.is_action_pressed("down") else 0.0)+(-SPEED if Input.is_action_pressed("up") else 0.0)
		)
		
	if 	mouseInPlay:
		mouse.global_position = get_global_mouse_position()
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	var offset := get_viewport().get_mouse_position() - global_position
	
	if (offset.length() > MAXMOUSEDIST) && mouseInPlay:
		get_viewport().warp_mouse(global_position + offset.normalized() * MAXMOUSEDIST)
		
	if Input.is_action_just_pressed("ui_cancel"):
		mouseInPlay = !mouseInPlay
