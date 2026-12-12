extends Node2D

var street_thug_health = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if street_thug_health ==0:
		call_deferred("next_level")
	

func next_level():
	get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
