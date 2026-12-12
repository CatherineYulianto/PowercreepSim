extends Area2D

var speed := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = [200,300,350].pick_random()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.x += -speed * delta
