extends Node2D


var borWin = false
var rowWin = false

var level = 0

const STARTPOS = [
	Vector2(25, 450),
	Vector2(25, 975),
	Vector2(25, 450)
]

const GOALPOS = [
	Vector2(925, 500),
	Vector2(925, 300),
	Vector2(1000, 1000)
]

const ROPELEN = [300, 500, 500]

func _ready() -> void:
	$Keyboard.global_position = STARTPOS[0]
	$"Goal/Level 2".disabled = true

func _on_goal_body_entered(body: Node2D) -> void:
	if(body.name == "Mouse"):
		rowWin = true
	elif(body.name == "Keyboard"):
		borWin = true

func _on_goal_body_exited(body: Node2D) -> void:
	if(body.name == "Mouse"):
		rowWin = false
	elif(body.name == "Keyboard"):
		borWin = false

func _process(delta: float) -> void:
	if (borWin && rowWin):
		borWin = false
		rowWin = false
		level += 1
		$AnimatedSprite2D.frame += 1
		$Keyboard.global_position = STARTPOS[level]
		$Keyboard.get_node("Mouse").global_position = STARTPOS[level]
		Input.warp_mouse(STARTPOS[level] * get_canvas_transform())
		$Goal.global_position = GOALPOS[level]
		$Keyboard.MaxMouseDist = ROPELEN[level]
	
	$"Goal/Level 2".disabled = (level != 1)
		
		
