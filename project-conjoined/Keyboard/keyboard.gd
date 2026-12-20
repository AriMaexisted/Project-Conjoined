extends CharacterBody2D

const SPEED = 500.0

@export var MaxMouseDist = 300.0

var mouseInPlay = true

@onready var mouse:CharacterBody2D = $Mouse
@onready var line:Line2D = $Line2D

var lastMousePos = Vector2.ZERO

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN


func _physics_process(delta: float) -> void:
	
	line.points = PackedVector2Array([Vector2.ZERO,mouse.position])
	

	
	velocity = Input.get_vector("left", "right", "up", "down") * SPEED
	if velocity == Vector2.ZERO:
		$Sprite2D.frame = 0
		
	if Input.is_action_pressed("right"):
		$Sprite2D.frame = 1
	elif Input.is_action_pressed("down"):
		$Sprite2D.frame = 2
	elif Input.is_action_pressed("left"):
		$Sprite2D.frame = 3
	elif Input.is_action_pressed("up"):
		$Sprite2D.frame = 4
		
	if Input.is_action_pressed("click"):
		mouse.get_node("Sprite2D").frame = 3
	if Input.is_action_just_released("click"):
		mouse.get_node("Sprite2D").frame = 0
		
	if mouseInPlay:
		var prediction = (global_position + velocity*delta)-mouse.global_position
		if( (prediction.length() > MaxMouseDist) && (velocity.dot(prediction.normalized()) > 0.0) ):
			velocity -= prediction.normalized() * velocity.dot(prediction.normalized())
		var target = global_position + (get_global_mouse_position() - global_position).limit_length(MaxMouseDist) - mouse.global_position
		move_and_slide()
		
		
		mouse.velocity = target * 50.0
		mouse.move_and_slide()
		
		if (get_global_mouse_position().distance_squared_to(mouse.global_position) > 4000.0):
			$GhostMouse.visible = true
		else:
			$GhostMouse.visible = false
			
			
	
		
	else:
		$GhostMouse.visible = false
	
		
	if Input.is_action_just_pressed("ui_cancel"):
		mouseInPlay = !mouseInPlay
	
	$GhostMouse.global_position = get_global_mouse_position()
		
