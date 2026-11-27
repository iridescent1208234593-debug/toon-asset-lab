extends Node3D

const TOON = preload("res://toon.gdshader")
const OUTLINE = preload("res://outline.gdshader")
var actor := Node3D.new()
var lamp := Vector3(-0.45, 0.75, 0.48)
var paints: Array[ShaderMaterial] = []

func _ready() -> void:
	var environment := WorldEnvironment.new()
	environment.environment = Environment.new()
	environment.environment.background_mode = Environment.BG_COLOR
	environment.environment.background_color = Color("#273349")
	add_child(environment)
	var camera := Camera3D.new()
	add_child(camera)
	camera.position = Vector3(4.8, 4.3, 8.5)
	camera.look_at(Vector3(0.0, 1.05, 0.0))
	camera.fov = 47.0
	camera.current = true
	add_child(actor)
	actor.position.x = -1.45
	part(actor, SphereMesh.new(), Vector3(0, 1.60, 0), Vector3(0.63, 0.66, 0.6), Color("#e9b588"))
	part(actor, SphereMesh.new(), Vector3(0, 0.90, 0), Vector3(0.50, 0.70, 0.39), Color("#b74942"))
	for side in [-1.0, 1.0]:
		part(actor, SphereMesh.new(), Vector3(0.26 * side, 0.32, 0.07), Vector3(0.21, 0.32, 0.27), Color("#3e3550"))
		part(actor, SphereMesh.new(), Vector3(0.19 * side, 1.65, 0.53), Vector3(0.07, 0.09, 0.05), Color("#372841"), false)
	part(actor, SphereMesh.new(), Vector3(0, 1.95, -0.10), Vector3(0.66, 0.34, 0.61), Color("#3e3550"))
	part(self, BoxMesh.new(), Vector3(0, -0.13, 0), Vector3(6.6, 0.25, 3.2), Color("#6b968d"), false)
	for side in [-1.0, 1.0]:
		part(self, BoxMesh.new(), Vector3(1.47 + 0.64 * side, 0.70, 0), Vector3(0.18, 1.4, 0.25), Color("#b75f4d"), false)
	part(self, BoxMesh.new(), Vector3(1.47, 1.48, 0), Vector3(1.8, 0.24, 0.77), Color("#e7ba75"), false)
	part(self, BoxMesh.new(), Vector3(1.47, 1.70, 0), Vector3(1.3, 0.20, 0.60), Color("#638e86"), false)
	if "--smoke" in OS.get_cmdline_user_args():
		assert(paints.size() == 12 and actor.get_child_count() == 7)
		print("TOON_ASSET_LAB_OK")
		get_tree().quit()

func part(parent: Node3D, mesh: PrimitiveMesh, at: Vector3, size: Vector3, color: Color, outline := true) -> void:
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = at
	instance.scale = size * 2.0 if mesh is SphereMesh else size
	if mesh is BoxMesh:
		mesh.size = Vector3.ONE
	var paint := ShaderMaterial.new()
	paint.shader = TOON
	paint.set_shader_parameter("base_color", color)
	paint.set_shader_parameter("light_dir", lamp)
	if outline:
		var ink := ShaderMaterial.new()
		ink.shader = OUTLINE
		paint.next_pass = ink
	instance.material_override = paint
	parent.add_child(instance)
	paints.append(paint)

func _process(delta: float) -> void:
	actor.rotate_y(delta * 0.48)
	if Input.is_physical_key_pressed(KEY_L):
		lamp = lamp.rotated(Vector3.UP, delta)
		for paint in paints:
			paint.set_shader_parameter("light_dir", lamp)

