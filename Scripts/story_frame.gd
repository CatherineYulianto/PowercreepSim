extends Node2D

var grandma = preload("res://Graphics/Story Frames/grandma.png")
var myFather = preload("res://Graphics/Story Frames/myFather.png")
var beatUp = preload("res://Graphics/Story Frames/beatUp.png")
var encouragement = preload("res://Graphics/Story Frames/encouragement.png")
var victory = preload("res://Graphics/Story Frames/victory.png")

var defeat = preload("res://Graphics/Story Frames/defeat.png")

var show_instructions := false
var x := 0

signal cont_story
signal level_no_changed_delay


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
		if Input.is_action_just_pressed("Jump"):
			if x < 2:
				$Frame.texture = scenes[x]
				x += 1
				#print("x:",x)
			else:
				Main.level_no = 2
				#print("Levelno:", Main.level_no)
				if Main.level_no == 2:
					emit_signal("level_no_changed_delay")
					await level_no_changed_delay
					emit_signal("cont_story")
