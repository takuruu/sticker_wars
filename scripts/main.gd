extends Node3D

const STICKER_SCENE = preload("res://scenes/sticker.tscn")
const STICKER_TEXTURES = [
	preload("res://assets/stickers/star.svg"),
	preload("res://assets/stickers/heart.svg"),
	preload("res://assets/stickers/bolt.svg"),
]

@export_range(1, 200) var max_stickers: int = 60

@onready var world_environment: WorldEnvironment = $WorldEnvironment
@onready var sticker_root: Node3D = $Stickers
@onready var player = $Player

var stickers: Array[Node3D] = []

func _ready() -> void:
	_setup_environment()
	player.connect("sticker_requested", _on_sticker_requested)

func _setup_environment() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.025, 0.035, 0.06, 1.0)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.75, 0.8, 1.0, 1.0)
	environment.ambient_light_energy = 0.35
	world_environment.environment = environment

func _on_sticker_requested(hit_position: Vector3, hit_normal: Vector3) -> void:
	var sticker = STICKER_SCENE.instantiate()
	sticker_root.add_child(sticker)
	var texture: Texture2D = STICKER_TEXTURES[randi() % STICKER_TEXTURES.size()]
	sticker.place(hit_position, hit_normal, texture)
	stickers.append(sticker)

	if stickers.size() > max_stickers:
		var oldest: Node3D = stickers.pop_front()
		oldest.queue_free()
