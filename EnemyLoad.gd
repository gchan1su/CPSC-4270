extends Node

var enemy_name := ""
var level := 0
var max_hp := 0
var current_hp := 0
var attack := 0
var defense := 0
var speed := 0
var givenExperience := 0
var isBossAvoidRepeatEncounter := false

func load_enemy(name, hp, atk, def, spd, exp):
	enemy_name = name
	max_hp = hp
	current_hp = hp
	attack = atk
	defense = def
	speed = spd
	givenExperience = exp
