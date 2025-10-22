extends CharacterBody3D

# Constants for movement speed and jump velocity
const SPEED = 5.0
const JUMP_VELOCITY = 4.5

# Exported variables for mouse sensitivity
@export var sens_horizontal = 0.3
@export var sens_vertical = 0.3

# Get the gravity setting from the project settings
var gravity

func _physics_process(delta):
	gravity = get_gravity()
	# Apply gravity when the character is not on the floor
	if not is_on_floor():
		#velocity.y -= gravity * delta
		velocity += gravity * delta

	# Handle jumping
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction vector based on movement actions (left, right, forward, back)
	var input_dir = Input.get_vector("left", "right", "forward", "back")
	var strafe_direction = transform.basis.x * input_dir.x
	var forward_direction = transform.basis.z * input_dir.y

	# Calculate the velocity based on input
	velocity.x = (strafe_direction.x + forward_direction.x) * SPEED
	velocity.z = (strafe_direction.z + forward_direction.z) * SPEED

	# Apply movement and handle sliding on slopes
	move_and_slide()
