extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


@onready var camera: Camera3D = $SpringArm3D/Camera3D
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_player: AnimationPlayer = $Mesh/AnimationPlayer


var last_lean: float = 0.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (camera.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y))
	# Account for camera's pitch so the character movement doesn't slow when camera is pointed fully downward/upward
	direction = Vector3(direction.x, 0, direction.z).normalized() * input_dir.length()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	var curr_speed: float = velocity.length()
	const RUN_THRESHOLD: float = 3.5
	const BLEND_TIME: float = 0.2
	
	if not is_on_floor():
		animation_tree.set("parameters/movement/transition_request", "fall")
	elif curr_speed > RUN_THRESHOLD:
		var lean := direction.dot(global_basis.x)
		last_lean = lerpf(last_lean, lean, 0.3)
		animation_tree.set("parameters/movement/transition_request", "run")
		animation_tree.set("parameters/run_lean/add_amount", last_lean)
	elif curr_speed > 0.0:
		var walk_speed := lerpf(0.5, 1.75, curr_speed / RUN_THRESHOLD)
		animation_tree.set("parameters/movement/transition_request", "walk")
		animation_tree.set("parameters/walk_speed/scale", walk_speed)
	else:
		animation_tree.set("parameters/movement/transition_request", "idle")
		
	move_and_slide()
	turn_to(direction)

func turn_to(direction: Vector3) -> void:
	# If we don't have this check, the character's rotation isn't maintained
	if direction:
		var yaw := atan2(-direction.x, -direction.z)
		# Smooth out directional rotation
		yaw = lerp_angle(rotation.y, yaw, 0.5)
		rotation.y = yaw
