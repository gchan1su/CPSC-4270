extends Node
var ui
var enemy: Node
var player: Node
enum BattleState {PLAYER_TURN, ENEMY_TURN, BATTLE_OVER} #list of states for battle
var current_state = BattleState.PLAYER_TURN #default turn is player

func start_battle():
	determine_turn_order()
	ui.update_ui()


func determine_turn_order():
	if EnemyLoad.speed > PlayerStats.speed:
		current_state = BattleState.ENEMY_TURN
		enemy_turn()
	else:
		current_state = BattleState.PLAYER_TURN
#Buttons' fx for battle options. 
func on_attack_pressed():
	if current_state != BattleState.PLAYER_TURN:
		return
	player_attack()
	check_battle_over()
	enemy_turn()

func on_defend_pressed():
	if current_state != BattleState.PLAYER_TURN:
		return
	player_defend()
	check_battle_over()
	enemy_turn()

func on_escape_pressed():
	if current_state != BattleState.PLAYER_TURN:
		return
	escape()
	enemy_turn()

func enemy_turn():
	current_state = BattleState.ENEMY_TURN
	enemy_attack()
	check_battle_over()
	current_state = BattleState.PLAYER_TURN

func escape():
	var chanceNumber = randf_range(1,20)
	var speedBonus = PlayerStats.speed - EnemyLoad.speed
	chanceNumber = chanceNumber + speedBonus
	if chanceNumber > 9:
		get_tree().change_scene_to_file(PlayerStats.inWhatScene)
	else:
		print("Failed to run away!")
	

func player_attack():
	var damage = max(int(PlayerStats.attack) - int(EnemyLoad.defense), 0)
	EnemyLoad.current_hp = int(EnemyLoad.current_hp) - damage
	ui.show_message("You dealt " + str(damage) + " damage!")
	ui.update_ui()

func player_defend():
	PlayerStats.defense = int(PlayerStats.defense) * 2
	return true

func enemy_attack():
	var damage = max(int(EnemyLoad.attack) - int(PlayerStats.defense), 0)
	PlayerStats.current_hp = int(PlayerStats.current_hp) - damage
	ui.show_message(str(EnemyLoad.name) + " dealt " + str(damage) + " damage to you!")
	ui.update_ui()

func check_battle_over():
	if EnemyLoad.current_hp <= 0:
		PlayerStats.current_hp = PlayerStats.max_hp #TEMPORARY MEASURE REMOVE LATER
		PlayerStats.experience = int(PlayerStats.experience) +  int(EnemyLoad.givenExperience)
		current_state = BattleState.BATTLE_OVER
		get_tree().change_scene_to_file(PlayerStats.inWhatScene)
		
	elif PlayerStats.current_hp <= 0:
		current_state = BattleState.BATTLE_OVER
		get_tree().change_scene_to_file("res://gameOverScreen.tscn")
