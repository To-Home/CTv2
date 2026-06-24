extends Resource
class_name global_save


#LATEST GAME
@export var last_difficulty = -1
@export var last_char = 1



#UPDATE NOTE
@export var update_036_booted = false
@export var update_040_booted = false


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
@export var meta999_locked = false
@export var meta1001_locked = false
@export var meta1002_locked = false
@export var meta1003_locked = false
@export var meta1004_locked = false
@export var meta1005_locked = false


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
	
	4 : {
		"type" : "CHARACTER",
		"name" : tr("BLACK SWAN"),
		"is_queued" : 0,
		"id" : 4,
		"unlock_message": tr("[center]NEW CHARACTER 'BLACK SWAN' HAS BEEN UNLOCKED!")
	},
	
	5 : {
		"type" : "CHARACTER",
		"name" : tr("BIG PHARMA"),
		"is_queued" : 0,
		"id" : 5,
		"unlock_message": tr("[center]NEW CHARACTER 'BIG PHARMA' HAS BEEN UNLOCKED!")
	},
	
	6 : {
		"type" : "CHARACTER",
		"name" : tr("FALLING KNIFE"),
		"is_queued" : 0,
		"id" : 6,
		"unlock_message": tr("[center]NEW CHARACTER 'FALLING KNIFE' HAS BEEN UNLOCKED!")
	},
	
	7 : {
		"type" : "CHARACTER",
		"name" : tr("COMPUTER"),
		"is_queued" : 0,
		"id" : 7,
		"unlock_message": tr("[center]NEW CHARACTER 'COMPUTER' HAS BEEN UNLOCKED!")
	},
	
	8 : {
		"type" : "CHARACTER",
		"name" : tr("LORD OF FLIES"),
		"is_queued" : 0,
		"id" : 8,
		"unlock_message": tr("[center]NEW CHARACTER 'LORD OF FLIES' HAS BEEN UNLOCKED!")
	},
	
	9 : {
		"type" : "CHARACTER",
		"name" : tr("PLUTOCRAT"),
		"is_queued" : 0,
		"id" : 9,
		"unlock_message": tr("[center]NEW CHARACTER 'PLUTOCRAT' HAS BEEN UNLOCKED!")
	},
	
	10 : {
		"type" : "CHARACTER",
		"name" : tr("THE CROWD"),
		"is_queued" : 0,
		"id" : 10,
		"unlock_message": tr("[center]NEW CHARACTER 'THE CROWD' HAS BEEN UNLOCKED!")
	},
	
	11 : {
		"type" : "CHARACTER",
		"name" : tr("LIMITLESS"),
		"is_queued" : 0,
		"id" : 11,
		"unlock_message": tr("[center]NEW CHARACTER 'LIMITLESS' HAS BEEN UNLOCKED!")
	},
	
	999 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: TRAINEE"),
		"is_queued" : 0,
		"id" : 999,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	
	1001 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: JUNIOR"),
		"is_queued" : 0,
		"id" : 1001,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	
	1002 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: SENIOR"),
		"is_queued" : 0,
		"id" : 1002,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	
	1003 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: DIRECTOR"),
		"is_queued" : 0,
		"id" : 1003,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	
	1004 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: CHAIRMAN"),
		"is_queued" : 0,
		"id" : 1004,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},
	
	1005 : {
		"type" : "META",
		"name" : tr("DIFFICULTY: OLIGARCH"),
		"is_queued" : 0,
		"id" : 1005,
		"unlock_message": tr("[center]NEW DIFFICULTY UNLOCKED.")
	},

	
	
}


var difficulty_status = {
	
	"-1" : {
		"lock_status": false,
		"cleared_chars": []
	},
	
	"0" : {
		"lock_status": false,
		"cleared_chars": []
	},
	#FALSE FOR TESTING	
	"1" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
	"2" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
	"3" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
	"4" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
	"5" : {
		"lock_status": true,
		"cleared_chars": []
	},
	
}


@export var queue_alert_char1_unlock = false
@export var queue_alert_char2_unlock = false
@export var queue_alert_char3_unlock = false
@export var queue_alert_char4_unlock = false
@export var queue_alert_char5_unlock = false
@export var queue_alert_char6_unlock = false



@export var seen_cards : Array[int] = []
@export var seen_perks : Array[int] = []
@export var seen_pills : Array[int] = []
