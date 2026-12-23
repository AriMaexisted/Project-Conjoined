extends Control

func _process(delta: float) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	$Cursor.global_position = get_local_mouse_position()
	
	if Input.is_action_pressed("click"):
		$Cursor.frame = 1
	else:
		$Cursor.frame = 0



func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Playing/playing.tscn")
