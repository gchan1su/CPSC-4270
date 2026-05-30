extends Node
var ui
var enemy: Node
var player: Node
enum BattleState {PLAYER_TURN, ENEMY_TURN, BATTLE_OVER} #list of states for battle
var current_state = BattleState.PLAYER_TURN #default turn is player
var didPlayerDefend := false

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
	ui.set_buttons_visible(false)
	await player_attack()
	await check_battle_over()
	await enemy_turn()

func on_defend_pressed():
	if current_state != BattleState.PLAYER_TURN:
		return
	ui.set_buttons_visible(false)
	player_defend()
	await check_battle_over()
	await enemy_turn()

func on_escape_pressed():
	if current_state != BattleState.PLAYER_TURN:
		return
	ui.set_buttons_visible(false)
	escape()
	await enemy_turn()

func enemy_turn():
	current_state = BattleState.ENEMY_TURN
	ui.set_buttons_visible(false)
	enemy_attack()
	if didPlayerDefend == true:
		PlayerStats.defense = PlayerStats.defense / 2
	await check_battle_over()
	current_state = BattleState.PLAYER_TURN
	ui.set_buttons_visible(true)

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
	if EnemyLoad.current_hp < 0:
		EnemyLoad.current_hp = 0
	ui.show_message("You dealt " + str(damage) + " damage!")
	ui.update_ui()
	await get_tree().create_timer(2.0).timeout
	

func player_defend():
	didPlayerDefend = true
	PlayerStats.defense = int(PlayerStats.defense) * 2
	return true

func enemy_attack():
	var damage = max(int(EnemyLoad.attack) - int(PlayerStats.defense), 0)
	PlayerStats.current_hp = int(PlayerStats.current_hp) - damage
	ui.show_message(str(EnemyLoad.enemy_name) + " dealt " + str(damage) + " damage to you!")
	ui.update_ui()

func check_battle_over():
	if EnemyLoad.current_hp <= 0:
		PlayerStats.experience = int(PlayerStats.experience) +  int(EnemyLoad.givenExperience)
		current_state = BattleState.BATTLE_OVER
		ui.set_buttons_visible(false)
		if PlayerStats.checkLevelUp() == true:
			ui.show_message("You have leveled up!")
			await get_tree().create_timer(1.2).timeout
			if not is_instance_valid(ui):
				return
			if PlayerStats.level % 2 == 0:
				ui.show_message("Attack + 1\nSpeed + 2")
				await get_tree().create_timer(2.0).timeout
			else:
				ui.show_message("Defense + 2\nSpeed + 1")
				await get_tree().create_timer(2.0).timeout
			if not is_instance_valid(ui):
				return
		get_tree().change_scene_to_file(PlayerStats.inWhatScene)
		
	elif PlayerStats.current_hp <= 0:
		current_state = BattleState.BATTLE_OVER
		get_tree().change_scene_to_file("res://gameOverScreen.tscn")
