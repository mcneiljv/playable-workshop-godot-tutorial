extends SpringArm3D

@export var turn_rate :int = 200

@onready var camera: Camera3D = $Camera3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spring_length = camera.position.z


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# view_left and view_right are the x axis (left = -1, right = +1)
	# view_up and view_down are the y axis (up = -1, down = +1)
	# there are ranges in between as well (example: half stick hold would be 0.5)
	var look_input := Input.get_vector("view_right", "view_left", "view_down", "view_up")
	print("look_input", look_input)
	look_input = turn_rate * look_input * delta
	print("look_input af", look_input)
	rotation_degrees.x += look_input.y
	rotation_degrees.y += look_input.x
	rotation_degrees.x = clampf(rotation_degrees.x, -70, 50)
