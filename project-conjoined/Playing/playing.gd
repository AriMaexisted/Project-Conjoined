extends Node2D


var borWin = false
var rowWin = false

var level = 0

const STARTPOS = [
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 450),
	Vector2(25, 875),
	Vector2(25, 450),
	Vector2(25, 450)
]

const GOALPOS = [
	Vector2(925, 500),
	Vector2(925, 300),
	Vector2(925, 500),
	Vector2(550, 650),
	Vector2(925, 75),
	Vector2(925, 75),
	Vector2(-1000, -1000)
]

var restarting = false

@onready var levels = [$Level1, $Level2, $Level3, $Level4, $Level5, $Level6, $Final]

const ROPELEN = [300, 500, 400, 400, 400, 500, 500]

const BOXPATH = preload("res://Box/box.tscn")
var boxes = []

@onready var levelTwo = $Level2

var lvl3btn = false

var playing = true
var currentTime = 0.0

func _ready() -> void:
	$Keyboard.global_position = STARTPOS[0]
	$"Goal/Level 2".disabled = true
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	for nlevel:Node2D in levels:
		nlevel.visible = true
	$AnimatedSprite2D.frame = 0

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
	if playing:
		currentTime += delta
		
	print($AnimatedSprite2D.frame)
	if (borWin && rowWin):
		borWin = false
		rowWin = false
		level += 1
		$AnimatedSprite2D.frame += 1
		if(restarting):
			$AnimatedSprite2D.frame = 0
			currentTime = 0.0
			playing = true
			restarting = false
		$Keyboard.global_position = STARTPOS[level]
		$Keyboard.get_node("Mouse").global_position = STARTPOS[level]
		Input.warp_mouse(STARTPOS[level] * get_canvas_transform())
		$Goal.global_position = GOALPOS[level]
		$Keyboard.MaxMouseDist = ROPELEN[level]
		for nlevel:Node2D in levels:
			nlevel.global_position = Vector2(-500,-500)
		levels[level].global_position = Vector2(500, 500)
		if(level == 4):
			$Level5/Box.global_position = Vector2(350, 650)
		if(level == 6):
			playing = false
			$Final/Label.text = "You win!!! \n\n Time:\n %d:%02d.%02d" % [int(currentTime/60), int(currentTime) % 60, int((currentTime - int(currentTime)) * 100)]

	
	$"Goal/Level 2".disabled = (level != 1)
	



func _on_button_pressed() -> void:
	borWin = true
	rowWin = true
	level = -1
	restarting = true
	
