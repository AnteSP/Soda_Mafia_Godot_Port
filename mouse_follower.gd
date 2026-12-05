extends CharacterBody2D

func _physics_process(delta):
	var target = get_global_mouse_position()
	velocity = (target - global_position) / delta
	move_and_slide()
