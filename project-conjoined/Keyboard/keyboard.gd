extends CharacterBody2D

const SPEED = 500.0

@export var MaxMouseDist = 300.0

var mouseInPlay = true

@onready var mouse:CharacterBody2D = $Mouse
@onready var line:Line2D = $Line2D

var lastMousePos = Vector2.ZERO


func _physics_process(delta: float) -> void:
	
	line.points = PackedVector2Array([Vector2.ZERO,mouse.position])
	
	
	velocity = Input.get_vector("left", "right", "up", "down") * SPEED
	
		
	if mouseInPlay:
		var prediction = (global_position + velocity*delta)-mouse.global_position
		if( (prediction.length() > MaxMouseDist) && (velocity.dot(prediction.normalized()) > 0.0) ):
			velocity -= prediction.normalized() * velocity.dot(prediction.normalized())
		var target = global_position + (get_global_mouse_position() - global_position).limit_length(MaxMouseDist) - mouse.global_position
		move_and_slide()
		
		
		mouse.velocity = target * 50.0
		mouse.move_and_slide()
		
		print(get_global_mouse_position().distance_squared_to(mouse.global_position))
		if (get_global_mouse_position().distance_squared_to(mouse.global_position) > 4000.0):
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
			
		
		
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	#var offset := get_global_mouse_position() - global_position
	#
	#if (offset.length() > MaxMouseDist) && mouseInPlay:
	#	get_viewport().warp_mouse(global_position + offset.normalized() * MaxMouseDist)
	#	mouse.global_position = (global_position + offset.normalized() * MaxMouseDist * get_viewport().get_canvas_transform())
		
	if Input.is_action_just_pressed("ui_cancel"):
		mouseInPlay = !mouseInPlay
		
