extends Node2D

signal poweredUp
signal diedLvl2

@onready var power_meter: ProgressBar = $CanvasLayer/PowerMeter
@onready var aura: AnimatedSprite2D = $Aura
@onready var camera_2d: Camera2D = $Player/Camera2D
@onready var procrastination: Timer = $Procrastination


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Main.can_move = false
	Main.level_no = 0
	$Player/AnimatedSprite2D.animation = "poweringUp"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if power_meter.value < 1100:
		if Input.is_action_just_pressed("Jump"):
			power_meter.value += 50
		power_meter.value -= 2
	else:
		power_meter.value = 1100
	aura.self_modulate.a = power_meter.value/1100
	camera_2d.zoom.x = 0.5 + ((power_meter.value/1100) * 0.5)
	camera_2d.zoom.y = 0.5 + ((power_meter.value/1100) * 0.5)
	
	if power_meter.value >= 1100:
		Main.story_frame_no = 3
		if Main.story_frame_no == 3:
			emit_signal("poweredUp")
	
	if power_meter.value == 0:
		procrastination.set_paused(false)
	else:
		procrastination.start()
		procrastination.set_paused(true)
	
	if Main.level_no == 2:
		emit_signal("diedLvl2")


func _on_procrastination_timeout() -> void:
	Main.level_no = 2
	Main.story_frame_no = 100
