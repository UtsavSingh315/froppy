extends CharacterBody3D

@export var sinkTimer: Timer
var speedIndex = 0
var drag = 4
var isMoving = false
var velocities = [2,3,2.5,3.5]
func _ready() -> void:
	isMoving = true
	speedIndex = randi_range(0,velocities.size()-1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isMoving:
		velocity.z = velocities[speedIndex]
	move_and_slide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	print("Area detected")
	if body.is_in_group("player"):
		#isMoving = false
		velocity.z = 0
		#move_in_dir(body.velocity.normalized())
		print("player entered")
		sinkTimer.start() 

func _on_timer_timeout() -> void:
	print("Time out")
	queue_free()



#func move_in_dir(dir: Vector3) -> void:
	#velocity.z = 0.5 * dir.z 
	#velocity.x = 0.5 * dir.x
	
