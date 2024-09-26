extends Node2D

class_name test

var main_screen

var code = "test1"

@onready var rect : TextureRect = $rect

@export var mytexture : Texture2D

func check() -> bool:
	
	if main_screen.health > 20:
		return true
	else:
		return false
