extends Node3D

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D

func place(hit_position: Vector3, hit_normal: Vector3, texture: Texture2D) -> void:
	var normal := hit_normal.normalized()
	var reference_up := Vector3.UP
	if absf(normal.dot(reference_up)) > 0.99:
		reference_up = Vector3.FORWARD

	var x_axis := reference_up.cross(normal).normalized()
	var y_axis := normal.cross(x_axis).normalized()
	global_transform = Transform3D(
		Basis(x_axis, y_axis, normal),
		hit_position + normal * 0.01
	)

	var material := StandardMaterial3D.new()
	material.albedo_texture = texture
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	mesh_instance.material_override = material

	scale = Vector3.ONE * 0.01
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector3.ONE, 0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
