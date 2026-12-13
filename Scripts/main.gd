extends Node

var level_no = 1
var Level1 :PackedScene = preload("res://Scenes/level_1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if is_instance_valid($CurrentScene/StartScreen):
		$CurrentScene/StartScreen.connect("start_game",Lvl1_setup)
		

func Lvl1_setup():
	print("level 1")
