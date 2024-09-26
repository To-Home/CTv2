extends Node2D


class_name Skill

var main_screen : main



@export var skill_id = 1

@export var thumbnail : Texture2D
@export var title : String
var description : String

#CHECK IF EVENT CAN BE SPAWNED
#RETURN TRUE IF POSSIBLE, FALSE IF NOT
func check() -> bool:
	if main_screen.health > -1:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.balance += 10000
	pass


func setup_desc():
	description = "TEST DESC."

func setup_desc_for_load():
	description = "TEST DESC."
