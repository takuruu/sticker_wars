extends Node3D

const STICKER_SCENE = preload("res://scenes/sticker.tscn")
const CELL_SIZE := 0.1
var covered_cells: Dictionary = {}

@export_range(1, 200) var max_stickers: int = 60
@export var starting_pack: StickerPackDefinition
var active_pack: StickerPackDefinition

@onready var world_environment: WorldEnvironment = $WorldEnvironment
@onready var sticker_root: Node3D = $Stickers
@onready var player = $Player
@onready var points_label: Label = $UI/Points

var stickers: Array[Node3D] = []
var points: int = 0

func _ready() -> void:
	active_pack = starting_pack
	_setup_environment()
	_update_points_label()
	player.connect("sticker_requested", _on_sticker_requested)

func _setup_environment() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.025, 0.035, 0.06, 1.0)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.75, 0.8, 1.0, 1.0)
	environment.ambient_light_energy = 0.35
	world_environment.environment = environment

func _get_random_sticker() -> StickerDefinition:
	if active_pack == null:
		push_error("no active pack")
		return null
	if active_pack.stickers.is_empty():
		push_error("empty pack")
		return null
	
	var index: int = randi() % active_pack.stickers.size()
	return active_pack.stickers[index]

func _on_sticker_requested(hit_position: Vector3, hit_normal: Vector3, surface_id: StringName) -> void:
	var definition: StickerDefinition = _get_random_sticker()
		
	if definition == null:
		push_error("no sticker loaded")
		return
	if definition.texture == null:
		push_error("missing texture: sticker '%s'" % definition.sticker_id )
		return
	var sticker = STICKER_SCENE.instantiate()
	sticker_root.add_child(sticker)
	sticker.place(hit_position, hit_normal, definition.texture)
	
	var key := _cell_key(surface_id, hit_position)
	print(key)
	if key not in covered_cells:
		covered_cells[key] = true
		points += 1
		_update_points_label()
	
	stickers.append(sticker)
	
	if stickers.size() > max_stickers:
		var oldest: Node3D = stickers.pop_front()
		oldest.queue_free()
	
func _cell_key(surface_id: StringName, hit_position: Vector3) -> String:
	var cell := (hit_position / CELL_SIZE).floor()
	return "%s:%s" % [surface_id, cell]
func _update_points_label():
	points_label.text = tr("POINTS").format({"points": points})
