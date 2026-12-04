extends SpringArm3D

@export var turn_rate: int = 200
@export var mouse_sensitivity: float = 0.07

# Vector2 is automatically set to zero if you pass in nothing
var mouse_input: Vector2 = Vector2()
var spring_arm_height: float = position.y

@onready var camera: Camera3D = $Camera3D
@onready var player: CharacterBody3D = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spring_length = camera.position.z
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	# view_left and view_right are the x axis (left = -1, right = +1)
	# view_up and view_down are the y axis (up = -1, down = +1)
	# there are ranges in between as well (example: half stick hold would be 0.5)
	var look_input := Input.get_vector("view_right", "view_left", "view_down", "view_up")
	look_input = turn_rate * look_input * delta
	look_input += mouse_input
	rotation_degrees.x += look_input.y
	rotation_degrees.y += look_input.x
	rotation_degrees.x = clampf(rotation_degrees.x, -70, 50)
	mouse_input = Vector2()
	
	
func _physics_process(_delta: float) -> void:
	position = player.position + Vector3(0, spring_arm_height, 0)
	

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		mouse_input = -event.relative * mouse_sensitivity
	# If escape is pressed, show mouse cursor
	elif event is InputEventKey and event.keycode == KEY_ESCAPE and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# If escape previously pressed and window clicked on again, capture/hide mouse cursor
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
