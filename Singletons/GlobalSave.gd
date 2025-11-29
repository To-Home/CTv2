extends Resource
class_name global_save


#UPDATE NOTE
@export var update_036_booted = false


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

#PERK LOCKS
@export var perk101_locked = false

#CARD LOCKS
@export var card501_locked = false

#META LOCKS
@export var meta1001_locked = true


#ACHIEVEMENT ALERT QUEUED

#ach queue dic 1~100 = char
#ach queue dic 101~999 = item
#ach queue dic 1000~2000 = META
#ach queue dic 2000+ = difficulty

@export var ach_queue_dic = {
	
	1 : {
		"type" : "CHARACTER",
		"name" : tr("INSIDER"),
		#0 = false, 1 = true, 2 = already completed
		"is_queued" : 2,
		"id" : 1,
		"unlock_message": tr("[center]NEW CHARACTER 'INSIDER' HAS BEEN UNLOCKED!")
	},
	
	2 : {
		"type" : "CHARACTER",
		"name" : tr("THE HAND"),
		"is_queued" : 0,
		"id" : 2,
		"unlock_message": tr("[center]NEW CHARACTER 'THE HAND' HAS BEEN UNLOCKED!")
	},
	
	3 : {
		"type" : "CHARACTER",
		"name" : tr("APE"),
		"is_queued" : 0,
		"id" : 3,
		"unlock_message": tr("[center]NEW CHARACTER 'APE' HAS BEEN UNLOCKED!")
	},
	
	
	1001 : {
		"type" : "META",
		"name" : tr("HARD MODE"),
		"is_queued" : 0,
		"id" : 1001,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	

	
	
}


var difficulty_status = {
	
	"0" : {
		"lock_status": false,
		"cleared_chars": []
	},
	
	"1" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
}


@export var queue_alert_char1_unlock = false
@export var queue_alert_char2_unlock = false
@export var queue_alert_char3_unlock = false
