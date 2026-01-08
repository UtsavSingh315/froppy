extends CharacterBody3D

@export var sinkTimer: Timer
var speed = 0

func _ready() -> void:
	speed = randf_range(1,4.5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#velocity.z = speed 
	move_and_slide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	print("Area detected")
	if body.is_in_group("player"):
		print("player entered")
		sinkTimer.start() 

func _on_timer_timeout() -> void:
	print("Time out")
	queue_free()
