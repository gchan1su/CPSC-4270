extends Area3D

var justTriggeredBattle := false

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
	if body.name == "CharacterBody3D" && EnemyLoad.isBossAvoidRepeatEncounter == false:
		justTriggeredBattle = true
		PlayerStats.preventRepeatEncounter = true
		PlayerStats.coordinatesInDungeon = global_position + Vector3(0,1,0)
		PlayerStats.directionPlayerIsFacing = body.rotation_degrees.y
		EnemyLoad.load_enemy("Nyalathrotep", 50, 15, 10, 10, 170)	
		EnemyLoad.isBossAvoidRepeatEncounter = true
		get_tree().call_deferred("change_scene_to_file", "res://Battle.tscn")
func _on_body_exited(body: Node3D) -> void:
	if body.name != "CharacterBody3D":
		return
	if justTriggeredBattle:
		return  # Scene is tearing down, don't clear the flag
	PlayerStats.preventRepeatEncounter = false
