extends Node2D

@export var gate:Gate

func _physics_process(delta: float) -> void:
	if($Area2D.has_overlapping_bodies()):
		gate.open = (Input.is_action_pressed("click"))
		for body in $Area2D.get_overlapping_bodies():
			if body.name == "Keyboard" || body.name == "Box":
				gate.open = true
				break
	else:
		gate.open = false
