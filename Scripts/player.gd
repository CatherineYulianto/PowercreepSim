extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -900.0

var direction2D:= Vector2.ZERO

func _physics_process(delta: float) -> void:
	if Main.can_move:
		Move_1D(delta)
		if Input.is_action_pressed("Attack"):
			$AnimatedSprite2D.play("attack")
			$AnimatedSprite2D.flip_h = position.x > 480
		else:
			$AnimatedSprite2D.play("idle")
	move_and_slide()

func Move_1D(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

func Move_2D(_delta):
	direction2D = Input.get_vector("Left","Right","Up","Down")
	velocity = direction2D * SPEED
