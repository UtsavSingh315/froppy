extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		trigger_game_over()


func trigger_game_over():
	print("💀 GAME OVER")
	#set_physics_process(false)
	#var tree = get_tree()
	#if tree:
		#await tree.create_timer(2.0).timeout
		#if get_tree():
			#get_tree().reload_current_scene()
			#
			
