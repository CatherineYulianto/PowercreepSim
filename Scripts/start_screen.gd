extends Control

var title_pressed := 0

signal start_game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	if title_pressed == 11:
		#print("rickroll")
		Main.get_child(0).stream = preload("res://Music/nggyu.mp3")
		Main.get_child(0).playing = true
		title_pressed = 0
	


func _on_start_pressed() -> void:
	Main.level_no = 100
	emit_signal("start_game")

func change_scene():
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")


func _on_title_easter_egg_pressed() -> void:
	title_pressed += 1
