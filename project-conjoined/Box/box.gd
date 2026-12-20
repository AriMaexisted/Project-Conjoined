extends Node2D

var dragging = false
var dragOffset = Vector2.ZERO

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click") && (get_global_mouse_position().distance_to(global_position) < $Sprite2D.get_rect().size.x * absf(global_scale.x) * 0.5):
		dragging = true
		dragOffset = (global_position-get_global_mouse_position())
	
	elif Input.is_action_just_released("click"):
		dragging = false
		
	if dragging:
		global_position = get_global_mouse_position() + dragOffset
		
