extends Area3D

@export var Player : CharacterBody3D
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.z = Player.position.z + 6


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("platform"):
		body.queue_free()
