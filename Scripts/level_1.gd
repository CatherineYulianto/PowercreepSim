extends Node2D

@onready var thug_health: ProgressBar = $Thug/ThugHealth

signal diedLvl1

var rock_scene: PackedScene = preload("res://Scenes/rocks.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	thug_health.value = 110
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var in_range = $Thug/HitArea.overlaps_body($Player)
	if in_range and Input.is_action_just_pressed("Attack"):
		thug_health.value -= 10
	if thug_health.value <= 0:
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
		rock.connect("body_entered", death_screen)

func death_screen(_body):
	emit_signal("diedLvl1")
