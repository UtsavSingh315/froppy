extends Node3D

@export var Player: CharacterBody3D
@export var power_multiplier = 0.04
@export var max_power = 10
var dragStartPos
var dragReleasePos
var dragVec
var launchDir

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			dragStartPos = event.position
		else:
			dragReleasePos = event.position
			
			dragVec = dragStartPos - dragReleasePos
			var force_magnitude = dragVec.length() * power_multiplier
			print(force_magnitude)
			force_magnitude = min(force_magnitude, max_power)
			print(force_magnitude)
			dragVec = dragVec.normalized()
			launchDir = Vector3(dragVec.x, 1, dragVec.y).normalized()
			if Player && Player.has_method("launch"):
				Player.launch(launchDir*force_magnitude)
				print(launchDir*force_magnitude)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
