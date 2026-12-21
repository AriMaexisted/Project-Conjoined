extends Node2D

@export var gate:Gate

func _process(delta: float) -> void:
	print(Input.is_action_pressed("click"))
	print($Area2D.has_overlapping_bodies())
	if($Area2D.has_overlapping_bodies()):
		gate.open = (Input.is_action_pressed("click"))
