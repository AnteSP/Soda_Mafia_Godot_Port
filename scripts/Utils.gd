extends Button

@export_file("*.tscn") var end_with_scene_path: String = ""
@export var screen_material : CanvasItem
@export var mouse_blocked: Control
var flowerwall_node
static var default_material : ShaderMaterial = null

func _ready():
	flowerwall_node = get_tree().root.find_child("flowerwall_crt", true, false)
	print("UTILS READY")
	if default_material == null and screen_material:
		default_material = screen_material.material.duplicate()
		print("UTILS DOING DEFAULT")
	elif screen_material:
		screen_material.material = default_material.duplicate()
		print("UTILS REDOING")
		remove_crt()
	# Find the flowerwall_pp node anywhere in the scene
	

func _enter_tree() -> void:
	pressed.connect(_on_button_pressed)

func _exit_tree() -> void:
	pressed.disconnect(_on_button_pressed)
#set_decision(label: String,value: int)
func _on_button_pressed() -> void:
	if name == "1" || name == "2":
		get_parent().get_node("1").disabled = true
		get_parent().get_node("2").disabled = true
		get_parent().get_node("AnimationPlayer").play("Take_" + name)
		var label = get_children().filter(func(c): return c.visible).front()
		Stats.set_decision(label.name,name.to_int())
		await get_tree().create_timer(2).timeout
		Stats.end_card_decision()
		return
	if end_with_scene_path == "":
		Stats.end_card_intro()
		flowerwall_node._ready()
		return
	if get_tree().current_scene.name != "main menu":
		print("GOT: " + get_tree().current_scene.name)
		get_tree().change_scene_to_file(end_with_scene_path)
		if get_node("/root/Transition/End_Card"):
			get_node("/root/Transition/End_Card").free()
		return
	
	var tweens = [] ; for i in range(18): tweens.append(create_tween())
	get_parent().get_parent().get_parent().get_node("TVSOUND").play()
	# This animates the 'distortion_strength' parameter from 0.0 to 0.5 over 2 seconds
	tweens[0].tween_property(screen_material.material, "shader_parameter/distortion_strength", 0.1, 2)
	tweens[1].tween_property(screen_material.material, "shader_parameter/zoom", 0.9, 2)
	tweens[2].tween_property(flowerwall_node.DITHERING_SHADER,"shader_parameter/downscaling_strength", 1,2)
	tweens[3].tween_property(flowerwall_node.DITHERING_SHADER,"shader_parameter/color_compression",3.8,2)
	tweens[4].tween_property(flowerwall_node.BLURY_SHADER,"shader_parameter/radius", 1,2)
	tweens[5].tween_property(flowerwall_node.BLURX_SHADER,"shader_parameter/radius", 1,2)
	tweens[6].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/grain_strength", 0.15,2)
	tweens[7].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/scanline_opacity", 0,2)
	tweens[8].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/scanline_thickness", 0.1,2)
	tweens[9].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/scanlines_interval", 0.1 *2,2)
	tweens[10].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/curve_power", 1.03,2)
	tweens[11].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/vignette_size", 2,2)
	tweens[12].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/vignette_smoothness", 0.45,2)
	tweens[13].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/wiggle", 0.005,2)
	tweens[14].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/chromatic_aberration_strength", 1,2)
	tweens[15].tween_property(flowerwall_node.CRT_SHADER,"shader_parameter/brightness_multiplier", 1.25,2)
	tweens[16].tween_property(flowerwall_node.BLOOM_SHADER,"shader_parameter/bloom_threshold", 0.18,2)
	tweens[17].tween_property(flowerwall_node.BLOOM_SHADER,"shader_parameter/bloom_intensity", 2,2)
	flowerwall_node.CRT_SHADER.set("shader_parameter/enable_rgb_grid", true)
	await get_tree().create_timer(0.02).timeout
	flowerwall_node._ready()
	#flowerwall_node.should_enable_bloom()
	#flowerwall_node.should_enable_crt()
	#flowerwall_node.should_enable_blur()
	#flowerwall_node.should_enable_dither()

	#flowerwallPP.should_enable_crt()
	#flowerwallPP.should_enable_bloom()
	await tweens[0].finished
	get_tree().change_scene_to_file(end_with_scene_path)

func _on_mouse_entered():
	self_modulate = Color("6ab7ff")

func _on_mouse_exited():
	self_modulate = Color.WHITE


func _on_button_down() -> void:
	self_modulate = Color("00172dff")


func _on_button_up() -> void:
	self_modulate = Color.WHITE
	if mouse_blocked:
		mouse_blocked.mouse_filter = Control.MOUSE_FILTER_STOP

func remove_crt():
	# Dithering
	flowerwall_node.DITHERING_SHADER.set_shader_parameter("downscaling_strength", 1.0)
	flowerwall_node.DITHERING_SHADER.set_shader_parameter("color_compression", 1.0)

	# Blur
	flowerwall_node.BLURY_SHADER.set_shader_parameter("radius", 0.0)
	flowerwall_node.BLURX_SHADER.set_shader_parameter("radius", 0.0)

	# CRT
	flowerwall_node.CRT_SHADER.set_shader_parameter("grain_strength", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("scanline_opacity", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("scanline_thickness", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("scanlines_interval", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("curve_power", 1.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("vignette_size", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("vignette_smoothness", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("wiggle", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("chromatic_aberration_strength", 0.0)
	flowerwall_node.CRT_SHADER.set_shader_parameter("brightness_multiplier", 1.0)

	# Bloom
	flowerwall_node.BLOOM_SHADER.set_shader_parameter("bloom_threshold", 1.0)
	flowerwall_node.BLOOM_SHADER.set_shader_parameter("bloom_intensity", 0.0)
	
	flowerwall_node.CRT_SHADER.set("shader_parameter/enable_rgb_grid", false)
	pass
