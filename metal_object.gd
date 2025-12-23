extends RigidBody3D

const force_strength = 119

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	#apply_force(Vector3(0.0, 9.81, 0.0))
	var magnetic_field_force = (get_parent().get_node("Magnetic Field").position - position)
	print((magnetic_field_force * force_strength / pow(magnetic_field_force.length(), 2)) / 5)
	apply_force(magnetic_field_force * force_strength / pow(magnetic_field_force.length(), 2))
