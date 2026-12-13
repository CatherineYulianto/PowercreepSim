extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var boring_rocks := [preload("res://Graphics/Projectiles/Rock1.png"), 
preload("res://Graphics/Projectiles/Rock2.png")]

var speed := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var unique = randi_range(1,100)
	if unique == 1:
		sprite_2d.texture = preload("res://Graphics/Projectiles/EasterEgg.png")
	elif unique == 2:
		sprite_2d.texture = preload("res://Graphics/Projectiles/Duck.png")
	else:
		sprite_2d.texture = boring_rocks.pick_random()
	speed = [200,300,350].pick_random()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.x += -speed * delta
	rotate(0.1)


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
