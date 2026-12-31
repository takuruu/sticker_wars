extends CharacterBody3D

signal sticker_requested(hit_position: Vector3, hit_normal: Vector3, surface_id: StringName)

@export var move_speed: float = 4.5
@export var jump_speed: float = 4.8
@export var gravity: float = 18.0
@export var mouse_sensitivity: float = 0.0025
@export var sticker_range: float = 3.0

@onready var camera: Camera3D = $Camera3D
@onready var sticker_ray: RayCast3D = $Camera3D/StickerRayCast

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	sticker_ray.add_exception(self)
	sticker_ray.target_position = Vector3(0.0, 0.0, -sticker_range)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera.rotation.x = clampf(
			camera.rotation.x - event.relative.y * mouse_sensitivity,
			deg_to_rad(-89.0),
			deg_to_rad(89.0)
		)
		return

	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return

	if event.is_action_pressed("place_sticker"):
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			_try_place_sticker()

func _physics_process(delta: float) -> void:
	if is_on_floor():
		velocity.y = jump_speed if Input.is_action_just_pressed("jump") else -0.5
	else:
		velocity.y -= gravity * delta

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	move_and_slide()

func _try_place_sticker() -> void:
	sticker_ray.force_raycast_update()
	if not sticker_ray.is_colliding():
		return

	var body := sticker_ray.get_collider() as CollisionObject3D
	if body == null or not body.is_in_group("stickable"):
		return

	sticker_requested.emit(sticker_ray.get_collision_point(), sticker_ray.get_collision_normal(), body.name)
