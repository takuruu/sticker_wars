class_name StickerPackDefinition
extends Resource

@export var pack_id: String = ""
@export var display_name: String = ""
@export var size_class: String = ""
@export var stickers: Array[StickerDefinition] = []
@export var unlock_cost: int = 0
@export var starts_unlocked: bool = false
