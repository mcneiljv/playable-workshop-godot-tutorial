class_name Player
extends CharacterBody3D

const JUMP_VELOCITY = 4.5
## Default speed used to blend animations.
const BLEND_SPEED: float = 0.2

@onready var camera: Camera3D = $SpringArm3D/Camera3D
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_player: AnimationPlayer = $Mesh/AnimationPlayer

@export var base_speed: float = 5.0

var last_lean: float = 0.0

## The current state our player is in.
var player_state: BasePlayerState = PlayerStates.IDLE

## Speed that the player should begin running.
var run_threshold: float = 3.5

## Changes the current state and runs the correct functions.
func change_state_to(next_state: BasePlayerState) -> void:
	player_state.exit(self)
	player_state = next_state
	player_state.enter(self)

func _ready() -> void:
	player_state.enter(self)

func _physics_process(delta: float) -> void:
	player_state.pre_update(self)
	player_state.update(delta, self)

func turn_to(direction: Vector3) -> void:
	# If we don't have this check, the character's rotation isn't maintained
	if direction:
		var yaw := atan2(-direction.x, -direction.z)
		# Smooth out directional rotation
		yaw = lerp_angle(rotation.y, yaw, 0.5)
		rotation.y = yaw
		
## Reads the direction movement input for the player, adjusts it based
## on the camera, and returns it.
func get_move_input() -> Vector3:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (camera.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y))
	# Account for camera's pitch so the character movement doesn't slow when camera is pointed fully downward/upward
	direction = Vector3(direction.x, 0, direction.z).normalized() * input_dir.length()
	return direction
	
## Returns the player's current speed.
func get_current_speed() -> float:
	return velocity.length()
	
## Applies velocity based on directional movement input.
func update_velocity(direction: Vector3, speed: float = base_speed) -> void:
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
