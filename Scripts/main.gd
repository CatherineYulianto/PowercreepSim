extends Node

@onready var current_scene: Node = $CurrentScene

var level_no = 1
var transition_screen: PackedScene = preload("res://Scenes/transition_screen.tscn")
var Level1 :PackedScene = preload("res://Scenes/level_1.tscn")



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if is_instance_valid($CurrentScene/StartScreen):
		$CurrentScene/StartScreen.connect("start_game",Lvl1_transition)
		
func fade_transition(lvl_setup):
	var trans_animation = transition_screen.instantiate() as CanvasLayer
	$Transitions.add_child(trans_animation)
	trans_animation.connect("transitioned", lvl_setup)

func Lvl1_transition():
	fade_transition(Lvl1_setup)

func Lvl1_setup():
	current_scene.get_child(0).queue_free()
	var load_level = Level1.instantiate() as Node2D
	current_scene.add_child(load_level)
	current_scene.connect("died", death_screen1)
	$Transitions.queue_free()

func death_screen1():
	print("died")
