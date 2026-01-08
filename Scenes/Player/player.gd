extends CharacterBody3D

@export var power_multiplier = 0.04
@export var max_power = 10
@export var trajectory_point_count = 50 # How many points to draw
@export var trajectory_time_step = 0.1 # Time between points

var dragStartPos
var currentDragPos # We need to track where the finger IS currently
var is_dragging = false

const FRICTION = 17.0
# Note: JUMP_VELOCITY and SPEED might not be needed if only launching via drag

# Reference to the MeshInstance we created
@onready var trajectory_mesh: MeshInstance3D = $TrajectoryLine

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor() and velocity.length() > 0:
		velocity = velocity.move_toward(Vector3.ZERO, FRICTION * delta)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			is_dragging = true
			dragStartPos = event.position
			currentDragPos = event.position # Initialize
		else:
			is_dragging = false
			clear_trajectory() # Hide line on release
			
			# Execute Launch
			var dragVec = dragStartPos - event.position
			var impulse = calculate_impulse(dragVec)
			launch(impulse)

	# Add this to update line WHILE dragging
	if event is InputEventScreenDrag and is_dragging:
		currentDragPos = event.position
		update_trajectory_visuals()

# Helper function to calculate velocity (Refactored to reuse in Draw and Launch)
func calculate_impulse(drag_vector_2d: Vector2) -> Vector3:
	var force_magnitude = drag_vector_2d.length() * power_multiplier
	force_magnitude = min(force_magnitude, max_power)
	drag_vector_2d = drag_vector_2d.normalized()
	# Your original logic: Mapping Screen X/Y to World X/Z and fixing Y to 1
	var launch_dir = Vector3(drag_vector_2d.x, 1, drag_vector_2d.y).normalized()
	
	return launch_dir * force_magnitude

func launch(impulse: Vector3) -> void:
	if is_on_floor():
		velocity += impulse

# --- TRAJECTORY VISUALIZATION LOGIC ---

func update_trajectory_visuals():
	var drag_vec = dragStartPos - currentDragPos
	var starting_velocity = calculate_impulse(drag_vec)
	
	draw_parabola(starting_velocity)

func draw_parabola(init_vel: Vector3):
	# 1. Access the ImmediateMesh
	var mesh = trajectory_mesh.mesh as ImmediateMesh
	mesh.clear_surfaces() # Clear previous frame's line
	
	mesh.surface_begin(Mesh.PRIMITIVE_LINE_STRIP)
	
	# 2. Iterate through time steps
	var current_pos = Vector3.ZERO # Local position (relative to player)
	# If you want global, use global_position, but then move the mesh out of the player
	
	var sim_vel = init_vel
	var gravity = get_gravity()
	
	for i in range(trajectory_point_count):
		mesh.surface_add_vertex(current_pos)
		
		# Physics Simulation Step (Euler Integration)
		sim_vel += gravity * trajectory_time_step
		current_pos += sim_vel * trajectory_time_step
		
		# Optional: Stop drawing if we hit the floor (approximate)
		# Assuming floor is at y=0 relative to start, or check collision
		if current_pos.y < -2.0: # Arbitrary "floor" limit to stop drawing
			break
			
	mesh.surface_end()

func clear_trajectory():
	var mesh = trajectory_mesh.mesh as ImmediateMesh
	mesh.clear_surfaces()
