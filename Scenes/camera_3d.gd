extends Camera3D

@export var PlayerBody: CharacterBody3D
var smoothness

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PlayerBody:
		position.z = PlayerBody.position.z + 5.5 
		position.x = PlayerBody.position.x 
