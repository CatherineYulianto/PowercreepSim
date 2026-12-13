extends Node

@onready var current_scene: Node = $CurrentScene


var transition_screen: PackedScene = preload("res://Scenes/transition_screen.tscn")
var Level1 :PackedScene = preload("res://Scenes/level_1.tscn")
var Level2 :PackedScene = preload("res://Scenes/level_2.tscn")
var Level3 :PackedScene = preload("res://Scenes/level_2.tscn") #replace with actual level 3 filee
var storyFrames :PackedScene = preload("res://Scenes/story_frame.tscn")

var level_no = Main.level_no
var story_frame_no = Main.story_frame_no

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if is_instance_valid($CurrentScene/StartScreen):
		$CurrentScene/StartScreen.connect("start_game",Lvl_transition)


func _process(_delta: float) -> void:
	level_no = Main.level_no
	story_frame_no = Main.story_frame_no
	#print(level_no, story_frame_no)


func fade_transition(lvl_setup):
	var trans_animation = transition_screen.instantiate() as CanvasLayer
	$Transitions.add_child(trans_animation)
	trans_animation.connect("transitioned", lvl_setup)
	

func Story_transtion():
	fade_transition(story_frame_setup)

func Lvl_transition():
	print(level_no)
	if level_no == 0:
		fade_transition(story_frame_setup)
		#print("error1")
	elif level_no == 1:
		fade_transition(Lvl1_setup)
		#print("error2")
	elif level_no == 2:
		fade_transition(Lvl2_setup)
		#print("error3")
		

func Lvl1_setup():
	#print("error4")
	current_scene.get_child(0).free()
	var load_level = Level1.instantiate() as Node2D
	load_level.position = Vector2(582,368)
	current_scene.add_child(load_level)
	load_level.connect("diedLvl1", death_screen)
	load_level.connect("beat_thug", Lvl_transition)
	$Transitions.get_child(0).queue_free()


func Lvl2_setup():
	#print("error5")
	current_scene.get_child(0).queue_free()
	var load_level = Level2.instantiate() as Node2D
	current_scene.add_child(load_level)
	load_level.connect("diedLvl2", death_screen)
	load_level.connect("poweredUp", Lvl_transition)
	$Transitions.get_child(0).queue_free()

#func Lvl3_setup():
	#current_scene.get_child(0).queue_free()
	#var load_level = Level3.instantiate() as Node2D
	#current_scene.add_child(load_level)
	#load_level.connect("diedLvl3", death_screen)
	#load_level.connect("BeatJod", Lvl_transition)
	#$Transitions.get_child(0).queue_free()

func story_frame_setup():
	#print("error6")
	current_scene.get_child(0).queue_free()
	var load_level = storyFrames.instantiate() as Node2D
	current_scene.add_child(load_level)
	load_level.connect("cont_story", Lvl_transition)
	$Transitions.get_child(0).queue_free()


func death_screen():
	if level_no == 1:
		fade_transition(Lvl1_setup)
	elif level_no == 2:
		fade_transition(story_frame_setup)
