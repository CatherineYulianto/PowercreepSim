extends Node2D

var street_thug_health = 3

var rock_scene: PackedScene = preload("res://Scenes/rocks.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if street_thug_health ==0:
		call_deferred("next_level")
	

func next_level():
	get_tree().change_scene_to_file("res://Scenes/level_2.tscn")


func _on_rock_thrown_timeout() -> void:
	var thrown:= true
	thrown = [true,false].pick_random()
	if thrown:
		#print("thrown")
		var rock = rock_scene.instantiate() as Area2D
		rock.position = $SpawnPoints.get_children().pick_random().position
		$Projectiles.add_child(rock)
