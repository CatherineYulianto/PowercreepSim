extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var speed := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var unique = randi_range(1,1000)
	if unique == 1:
		sprite_2d.texture = preload("res://Graphics/Title Buttons/MenuDefault.png")
	speed = [200,300,350].pick_random()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.x += -speed * delta
