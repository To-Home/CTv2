extends Resource
class_name global_save



#TUTORIAL
@export var tutorial_complete = false


#GENERAL
@export var game_count: int = 0
@export var win_rate: float = 0.0

func update_win_rate():
	win_rate = win_count/ game_count



#HIDDEN
@export var lose_count: int = 0



#VICTORY RELATED
@export var win_count: float = 0



