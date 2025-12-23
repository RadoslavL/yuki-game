extends CharacterBody3D

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_shield"):
		if visible == true:
			visible = false
			$CollisionShape3D.disabled = true
		else:
			visible = true
			$CollisionShape3D.disabled = false
