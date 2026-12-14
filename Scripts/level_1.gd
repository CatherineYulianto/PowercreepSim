extends Node2D

@onready var thug_health: ProgressBar = $Thug/ThugHealth

#signal diedLvl1
signal beat_thug

var rock_scene: PackedScene = preload("res://Scenes/rocks.tscn")

var thug_down := false
var elapsedTime := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(Main.level_no)
	Main.can_move = true
	thug_health.value = 110
	Main.level_no = 0
	Main.story_frame_no += 1
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var in_range = $Thug/HitArea.overlaps_body($Player)
	if in_range and Input.is_action_just_pressed("Attack"):
		thug_health.value -= 22
	if thug_health.value <= 0 and thug_down == false:
		thug_down = true
		emit_signal("beat_thug")
	if elapsedTime > 7:
		$Panel.visible = false	

func _on_rock_thrown_timeout() -> void:
	var thrown:= true
	thrown = [true,false].pick_random()
	if thrown:
		#print("thrown")
		var rock = rock_scene.instantiate() as Area2D
		rock.position = $SpawnPoints.get_children().pick_random().position
		$Projectiles.add_child(rock)
		rock.connect("body_entered", death_screen)
	elapsedTime += 1

func death_screen(_body):
	#print("died")
	$Player.position = $PlayerSpawn.position
	#emit_signal("diedLvl1")
