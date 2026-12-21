class_name Gate extends Node2D

@export var open = false
@export var gateType:int = 0

const layers = [4,5,3]

func _process(delta: float) -> void:
	$Level3Gate/CollisionShape2D3.disabled = open
	
	$Level3Gate/AnimatedSprite2D.frame = gateType
	if(open):
		$Level3Gate.collision_layer = 0b0
	else:
		$Level3Gate.set_collision_layer_value(layers[gateType],true)
		
	visible = !open
