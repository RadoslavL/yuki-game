extends CharacterBody3D

const sensitivity = 0.003
var rot_x = 0

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var recoil_velocity := Vector3.ZERO
const RECOIL_FORCE := 1.0
const RECOIL_DAMPING := 10.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_just_pressed("shoot"):
		var recoil_dir = get_child(2).global_transform.basis.z
		recoil_velocity += recoil_dir * RECOIL_FORCE
		print("move")
	#print(get_child(2).global_transform.basis.z)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forwards", "move_backwards")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	velocity += recoil_velocity
	recoil_velocity = recoil_velocity.move_toward(Vector3.ZERO, RECOIL_DAMPING * delta)

	move_and_slide()
	
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _input(event):
	if event is InputEventMouseMotion:
		rot_x += -event.relative.x * sensitivity
		transform.basis = Basis()
		rotate_object_local(Vector3(0, 1, 0), rot_x)
