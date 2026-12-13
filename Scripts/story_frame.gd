extends Node2D

var grandma = preload("res://Graphics/Backgrounds/Street_Lvl1.png")
var myFather = preload("res://Graphics/Backgrounds/TitleScreenBG.png")
var beatUp = preload("res://Graphics/Backgrounds/Street_Lvl1.png")
var encouragement = preload("res://Graphics/Backgrounds/Street_Lvl1.png")
var victory = preload("res://Graphics/Backgrounds/Street_Lvl1.png")

var defeat = preload("res://Graphics/Backgrounds/Street_Lvl1.png")

var show_instructions := false
var x := 0

signal cont_story


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Panel.visible = false
	if Main.story_frame_no == 1:
		$Frame.texture = grandma
		show_instructions = true
		Main.level_no = 1
	elif Main.story_frame_no == 2:
		$Frame.texture = myFather
		x = 0
	elif Main.story_frame_no == 3:
		$Frame.texture = victory
	elif Main.story_frame_no == 100:
		$Frame.texture = defeat

func _process(_delta: float) -> void:
	if show_instructions == true:
		$Panel.visible = true
	else:
		$Panel.visible = false
	if Main.story_frame_no == 1:
		if Input.is_action_just_pressed("Jump"):
			emit_signal("cont_story")
	elif Main.story_frame_no == 2:
		var scenes = [beatUp, encouragement]
		if Input.is_action_pressed("Jump"):
			if x < 2:
				$Frame.texture = scenes[x]
				x += 1
			else:
				Main.level_no = 2
				emit_signal("cont_story")
