extends CharacterBody2D
class_name NPC_Movement

@export var speed: float = 100.0
@export var target_path: NodePath
@export var stop_distance: float = 5.0
@export var no_anim: bool = false
@export var manual_anims: bool = false #True when you will be doing manual CS animations with them, but still want to maintain anim when they're moving
var current_dir = "down"
var reverse = false

func set_target(target: NodePath,new_speed:float = 100,reverse_new: bool= false):
	if not visible:
		visible = true
	if manual_anims:
		no_anim = false
	target_path = target
	speed = new_speed
	reverse = reverse_new

func _physics_process(_delta):
	if not target_path:
		return

	var target = get_node(target_path)
	var direction = target.global_position - global_position
	var distance = direction.length()

	if distance > stop_distance:
		velocity = direction.normalized() * speed
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		
		# Update animation only if there's movement input
	if velocity != Vector2.ZERO:
		update_animation("walk", velocity)
	else:
		update_animation("idle", velocity)

func update_animation(state: String, input_dir: Vector2):
	if no_anim:
		return
	if reverse:
		input_dir.x = -input_dir.x
		input_dir.y = -input_dir.y
	# Determine direction (prioritizes horizontal over vertical)
	if input_dir.x < 0 and abs(input_dir.x) > abs(input_dir.y):
		current_dir = "left"
	elif input_dir.x > 0 and abs(input_dir.x) > abs(input_dir.y):
		current_dir = "right"
	elif input_dir.y < 0:
		current_dir = "up"
	elif input_dir.y > 0:
		current_dir = "down"
		
	if current_dir == "none":
		return
	# Play animation (e.g., "walk_left" or "idle_down")
	$AnimatedSprite2D.play(state + "_" + current_dir)
	$AnimatedSprite2D.speed_scale = speed/20

func prep_for_manual_anim():
	$AnimatedSprite2D.speed_scale = 1
	no_anim = true
