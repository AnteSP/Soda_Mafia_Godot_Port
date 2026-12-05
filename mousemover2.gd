extends AnimatableBody2D
func _physics_process(delta):
	global_position = get_global_mouse_position()
