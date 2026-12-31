class_name EconomyConfig
extends Resource

@export var starting_points: int = 0
@export var base_points_per_sticker: int = 10
@export var require_new_cell_for_base_points: bool = true
@export var points_for_overlap_without_new_cell: int = 0

@export var milestone_percents: Array[int] = [25, 50, 75, 100]
@export var milestone_rewards: Array[int] = [100, 250, 500, 1000]
