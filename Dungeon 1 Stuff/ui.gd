extends CanvasLayer
@onready var player_hp_label = $VBoxContainer/PlayerHP
@onready var enemy_hp_label = $VBoxContainer2/EnemyHP
@onready var battle_log = $VBoxContainer3/BattleLog

func _ready():
	BattleManager.ui = self #BattleManager.gd is an autoload, so UI script hands itself over to BattleManager
	$AttackButton.pressed.connect(BattleManager.on_attack_pressed) #this and below connects buttons  to fx in BattleManager
	$DefendButton.pressed.connect(BattleManager.on_defend_pressed)
	$EscapeButton.pressed.connect(BattleManager.on_escape_pressed)
	update_ui()
	BattleManager.start_battle()

func update_ui():
	if EnemyLoad == null:
		print("EnemyLoad is null!")
		return
	print("EnemyLoad name: ", EnemyLoad.enemy_name)
	print("EnemyLoad hp: ", EnemyLoad.current_hp)
	player_hp_label.text = "HP: " + str(PlayerStats.current_hp) + "/" + str(PlayerStats.max_hp)
	enemy_hp_label.text = EnemyLoad.enemy_name + " HP: " + str(EnemyLoad.current_hp)

func show_message(msg: String):
	battle_log.text = msg

func set_buttons_visible(visible: bool):
	$AttackButton.visible = visible
	$DefendButton.visible = visible
	$EscapeButton.visible = visible
