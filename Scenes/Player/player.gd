extends CharacterBody3D


const SPEED = 8.0
const JUMP_VELOCITY = 4.5
const FRICTION = 13.0
const start = Vector2.ZERO

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor() and velocity.length() > 0:
		velocity = velocity.move_toward(Vector3.ZERO, FRICTION * delta)

	move_and_slide()

func launch(impulse: Vector3) -> void:
	if is_on_floor():
		velocity += impulse
