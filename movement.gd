extends CharacterBody3D

const sensitivity = 0.003
var rot_x = 0

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var recoil_velocity := Vector3.ZERO
const RECOIL_FORCE := 6.0
#const RECOIL_DAMPING := 10.0
const friction_acceleration = 0.49 #friction between steel and lubricated steel


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_on_floor():
		velocity.x = move_toward(velocity.x, 0, friction_acceleration)
		velocity.z = move_toward(velocity.z, 0, friction_acceleration)

	if Input.is_action_just_pressed("shoot"):
		var recoil_dir = $Camera3D.global_transform.basis.z
		velocity = recoil_dir * RECOIL_FORCE
		print("move")

	move_and_slide()
	
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _input(event):
	if event is InputEventMouseMotion:
		rot_x += -event.relative.x * sensitivity
		transform.basis = Basis()
		rotate_object_local(Vector3(0, 1, 0), rot_x)
