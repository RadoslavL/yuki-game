extends Camera3D

const sensitivity = 0.003
var rot_y = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _input(event):
	if event is InputEventMouseMotion:
		rot_y += -event.relative.y * sensitivity
		if rot_y > PI / 2:
			rot_y = PI / 2 - 0.0001
		if rot_y < -PI / 2:
			rot_y = -PI / 2 + 0.0001
		transform.basis = Basis()
		rotate_object_local(Vector3(1, 0, 0), rot_y)
