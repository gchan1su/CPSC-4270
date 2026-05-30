extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mesh = SphereMesh.new()
	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color.YELLOW
	mesh.surface_set_material(0, mat)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.name == "CharacterBody3D":
		PlayerStats.current_hp = PlayerStats.max_hp
