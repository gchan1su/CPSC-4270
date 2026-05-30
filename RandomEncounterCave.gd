extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	body_exited.connect(_on_body_exited)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.name != "CharacterBody3D":
		return
	if PlayerStats.preventRepeatEncounter == true:
		return
	var chanceNumber = randf_range(1.0,10.0)
	if body.name == "CharacterBody3D" && chanceNumber < 1.5:
		PlayerStats.preventRepeatEncounter = true
		PlayerStats.coordinatesInDungeon = global_position + Vector3(0,1,0)
		PlayerStats.directionPlayerIsFacing = body.rotation_degrees.y
		EnemyLoad.load_enemy("Bat", 20, 7, 2, 5, 30)		
		get_tree().call_deferred("change_scene_to_file", "res://Battle.tscn")	
func _on_body_exited(body: Node3D) -> void:
	if body.name != "CharacterBody3D":
		return
	PlayerStats.preventRepeatEncounter = false
