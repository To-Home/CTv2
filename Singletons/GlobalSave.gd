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

#CHAR_LOCKS
@export var char1_locked = false
@export var char2_locked = true
@export var char3_locked = true
@export var char4_locked = true
@export var char5_locked = true
@export var char6_locked = true
@export var char7_locked = true
@export var char8_locked = true
@export var char9_locked = true
@export var char10_locked = true
@export var char11_locked = true
@export var char12_locked = true


#ACHIEVEMENT ALERT QUEUED

@export var ach_queue_dic = {
	
	1 : {
		"type" : "CHARACTER",
		"name" : "INTERN",
		#0 = false, 1 = true, 2 = already completed
		"is_queued" : 2,
		"id" : 1
	},
	
	2 : {
		"type" : "CHARACTER",
		"name" : "THE HAND",
		"is_queued" : 0,
		"id" : 2
	},
	
	3 : {
		"type" : "CHARACTER",
		"name" : "APE",
		"is_queued" : 0,
		"id" : 3
	},
}


@export var queue_alert_char1_unlock = false
@export var queue_alert_char2_unlock = false
@export var queue_alert_char3_unlock = false
