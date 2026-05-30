extends Area3D

func _ready() -> void:
	body_entered.connect(_on_body_entered)    
	pass 
	
func _on_body_entered(body: Node3D) -> void:
	if body	 is DungeonPerson:
		PlayerStats.current_hp = PlayerStats.max_hp
		queue_free()
