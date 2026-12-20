extends CharacterBody2D

const SPEED = 5.0

@export var MaxMouseDist = 500.0

var mouseInPlay = true

@onready var mouse:RigidBody2D = $Mouse
@onready var line:Line2D = $Line2D

func _physics_process(delta: float) -> void:
	
	line.points = PackedVector2Array([Vector2.ZERO,mouse.position])
	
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
	
	if (offset.length() > MaxMouseDist) && mouseInPlay:
		get_viewport().warp_mouse(global_position + offset.normalized() * MaxMouseDist)
		mouse.global_position = (global_position + offset.normalized() * MaxMouseDist)
		
	if Input.is_action_just_pressed("ui_cancel"):
		mouseInPlay = !mouseInPlay
