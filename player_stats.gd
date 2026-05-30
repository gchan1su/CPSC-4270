extends Node

var player_name := "Ooga Booga Man"
var level := 1
var max_hp := 50
var current_hp := 50
var attack := 10
var defense := 5
var speed := 5
var experience := 0
var experienceToLevelUp = 20
var coordinatesInDungeon := Vector3(0, 1, 0)
var inWhatScene := "res://Scene.tscn"
var directionPlayerIsFacing: float = 0.0
var preventRepeatEncounter := true

func checkLevelUp():
	if experience >= experienceToLevelUp:
		level = level + 1
		max_hp = max_hp * 1.1
		current_hp = max_hp
		if level % 2 == 0:
			attack = attack + 1
			speed = speed + 2
		elif level % 2 == 1:
			defense = defense + 2
			speed = speed + 1
		experienceToLevelUp = experienceToLevelUp * 1.5
		experience = 0
		return true
	else:
		return false
	return false
