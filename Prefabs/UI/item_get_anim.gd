class_name item_Get_Anim extends Control

@onready var notis: Array = $Panels.get_children()
@onready var noti_ref: TextureRect = $Panel_ref
static var current: item_Get_Anim = self


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for n in notis:
		n.ref = noti_ref
	current = self
	pass # Replace with function body.

static var last_item = null
static var last_panel = null
static var last_nums = 1
static func start_anim(Item: InvItem,recipe_override: String = ""):
	if not Item:
		return
	start_anim_raw(Item.name,Item.texture,recipe_override)

static func start_anim_raw(i_name: String, i_texture: Texture2D,recipe_override: String = ""):
	#var i = current.notis.size()
	if last_item and i_name == last_item:
		last_nums = last_nums + 1
		last_panel.start_anim(i_name,i_texture,last_nums)
		return
	else:
		last_nums = 1
	
	var started_one = false
	for n in current.notis:
		if n.name.ends_with("_ready") and !started_one:
			started_one = true
			if recipe_override != "":
				n.start_anim(recipe_override,load("res://sprites/items/Recipe.png"))
			else:
				n.start_anim(i_name,i_texture)
			last_panel = n
		elif n.name.ends_with("anim"):
			n.position.y -= n.size.y
	
	if !started_one:
		var highest_node = current.notis[0]
		for node in current.notis:
			if node.position.y < highest_node.position.y:
				highest_node = node
		if recipe_override != "":
			last_panel.start_anim(recipe_override,load("res://sprites/items/Recipe.png"))
		else:
			highest_node.start_anim(i_name,i_texture)
		last_panel = highest_node
	last_item = i_name
