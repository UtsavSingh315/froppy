extends Node3D

@export var Player : CharacterBody3D
@export var platformScene : PackedScene
var xSpawnRange = 6.0
var spawnLanes = [-7, 3.5, 0, 7, -3.5 ]

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.z > (Player.position.z - 30):
		position.z -= 10*delta


func _on_timer_timeout() -> void:
	var laneIndex = randi_range(0,spawnLanes.size()-1)
	spawn_at(spawnLanes[laneIndex])



func spawn_in_range(leftBound: float, rightBound: float):
	var spawnX = randf_range(leftBound, rightBound)
	var platformInstance = platformScene.instantiate()
	platformInstance.position.x = spawnX 
	add_child(platformInstance)
	
func spawn_at(xpos: float) -> void:
	var platformInstance = platformScene.instantiate()
	platformInstance.position.x = xpos 
	platformInstance.position.z = position.z 
	get_parent_node_3d().add_child(platformInstance)
	
