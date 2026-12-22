extends Node2D


var borWin = false
var rowWin = false

var level = 0

const STARTPOS = [
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 875)
]

const GOALPOS = [
	Vector2(925, 500),
	Vector2(925, 300),
	Vector2(925, 500),
	Vector2(550, 650),
	Vector2(925, 75)
]

@onready var levels = [$Level1, $Level2, $Level3, $Level4, $Level5]

const ROPELEN = [300, 500, 400, 400, 400]

const BOXPATH = preload("res://Box/box.tscn")
var boxes = []

@onready var levelTwo = $Level2

var lvl3btn = false

func _ready() -> void:
	$Keyboard.global_position = STARTPOS[0]
	$"Goal/Level 2".disabled = true
	borWin = true
	rowWin = true
	level = 3
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	for nlevel:Node2D in levels:
		nlevel.visible = true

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
		for nlevel:Node2D in levels:
			nlevel.global_position = Vector2(-500,-500)
		levels[level].global_position = Vector2(500, 500)
	
	$"Goal/Level 2".disabled = (level != 1)
