
extends Node
class_name CameraShake

@export_group("Shake")
@export var shake_amount: float = 1.0
@export var decrease_factor: float = 1.0

@export_group("Sway")
@export var sway_enabled: bool = false
@export var sway_amount: Vector2
@export var sway_speed: Vector2 

var shake_duration := 0.0
var _start_duration := 0.0

var _sway_time := 0.0


func start(duration: float, shake_amount_override: float = shake_amount, decrease_factor_override: float = decrease_factor):
	shake_duration = duration
	shake_amount = shake_amount_override
	decrease_factor = decrease_factor_override
	_start_duration = duration
	set_process(true)
	process_mode = Node.PROCESS_MODE_ALWAYS

func set_sway(sway_amp: float, sway_sp: float):
	sway_amount = Vector2(sway_amp, sway_amp*0.6)
	sway_speed = Vector2(sway_sp, sway_sp*0.6)
	set_process(true)
	process_mode = Node.PROCESS_MODE_ALWAYS

func stop():
	shake_duration = 0


func start_sway():
	sway_enabled = true
	set_process(true)


func stop_sway():
	sway_enabled = false


func get_offset() -> Vector2:
	var offset := Vector2.ZERO

	# Random shake
	if shake_duration > 0.0:
		var strength := shake_amount * (shake_duration / _start_duration)
		offset += Vector2(
			randf_range(-1.0, 1.0),
			randf_range(-1.0, 1.0)
		) * strength

	# Smooth ocean-like sway
	if sway_enabled:
		offset.x += sin(_sway_time * sway_speed.x) * sway_amount.x
		offset.y += sin(_sway_time * sway_speed.y) * sway_amount.y
	return offset


func _process(delta):
	_sway_time += delta

	# Decrease shake intensity over time
	if shake_duration > 0.0:
		shake_duration -= delta * decrease_factor

		if shake_duration <= 0.0:
			shake_duration = 0.0

	# Stop processing when neither effect is active
	if shake_duration <= 0.0 and not sway_enabled:
		set_process(false)
