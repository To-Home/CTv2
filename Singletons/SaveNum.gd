extends Node


var save_number = 1

var char_info : Dictionary = {
	
	"1" : {
		"name" : "INSIDER",
		"ui_img" : load("res://Graphics/Portraits/insider_ui.gif"),
		"text_color" : Color.html("ff6b70"),
		},
		
	"2" : {
		"name" : "THE HAND",
		"ui_img" : load("res://Graphics/Portraits/hand.gif"),
		"text_color" : Color.html("d5b8e2"),
		},
	
	"3" : {
		"name" : "THE APE",
		"ui_img" : load("res://Graphics/Portraits/ape_ui.gif"),
		"text_color" : Color.html("ff9f5e"),
		},	
	
	"4" : {
		"name" : "BLACK SWAN",
		"ui_img" : load("res://Graphics/Portraits/swan.gif"),
		"text_color" : Color.html("c6d8fc"),
		},	
	
	"5" : {
		"name" : "BIG PHARMA",
		"ui_img" : load("res://Graphics/Portraits/bigpharma_ui.gif"),
		"text_color" : Color.html("ccffe0"),
		},	
	
	"6" : {
		"name" : "FALLING KNIFE",
		"ui_img" : load("res://Graphics/Portraits/falling_knife_ui.gif"),
		"text_color" : Color.html("ff9a9a"),
		},	
		
		
	"7" : {
		"name" : "COMPUTER",
		"ui_img" : load("res://Graphics/Portraits/computer.gif"),
		"text_color" : Color.html("b326b4"),
		},	
	
	"8" : {
		"name" : "LORD OF FLIES",
		"ui_img" : load("res://Graphics/Portraits/lord.gif"),
		"text_color" : Color.html("c4d2f9"),
		},	
	
	"9" : {
		"name" : "PLUTOCRAT",
		"ui_img" : load("res://Graphics/Portraits/absolute.gif"),
		"text_color" : Color.html("cec0e8"),
		},	
	
	"10" : {
		"name" : "THE CROWD",
		"ui_img" : load("res://Graphics/Portraits/crowd.gif"),
		"text_color" : Color.html("a6e1e7"),
		},	
	
	"11" : {
		"name" : "LIMITLESS",
		"ui_img" : load("res://Graphics/Portraits/limitless.gif"),
		"text_color" : Color.html("ecba60"),
		},	
		
		
		
	"12" : {
		"name" : "LOCKED",
		"ui_img" : load("res://Graphics/Portraits/locked.gif"),
		"text_color" : Color.html("2bfd7d"),
		},	
		
	
	}
	

var archive_id : int = 0

var tutorial_enabled = false
var difficulty = 0


var all_difficulties = {
	
	"-1" : {
		"name": tr("TRAINEE"),
		"perks": [],
		"cleared_chars": [],
		"lock_status": false
	},
	
	"0" : {
		"name": tr("INTERN"),
		"perks": ["30006"],
		"cleared_chars": [],
		"lock_status": false
	},
	
	
	"1" : {
		"name": tr("JUNIOR"),
		"perks": ["30000"],
		"cleared_chars": [],
		"lock_status": true
	},
	
	"2" : {
		"name": tr("SENIOR"),
		"perks": ["30000","30001"],
		"cleared_chars": [],
		"lock_status": true
	},
	
	"3" : {
		"name": tr("DIRECTOR"),
		"perks": ["30000","30001","30002"],
		"cleared_chars": [],
		"lock_status": true
	},
	
	"4" : {
		"name": tr("CHAIRMAN"),
		"perks": ["30000","30001","30002","30003"],
		"cleared_chars": [],
		"lock_status": true
	},
	
	"5" : {
		"name": tr("[shake]OLIGARCH"),
		"perks": ["30000","30001","30003","30004"],
		"cleared_chars": [],
		"lock_status": true
	}
	
	
}

############
### CHAR ###
############

#selected char
var current_char = 1

#ID of LOCKED char
var locked_char = 7

#char names

var prof_names : Dictionary ={
	1 : {
			"name": tr("INSIDER"),
			"lock_desc": tr("NONE"),
			"starting_pool": [0,1,4]
		},
		
	2 : {
			"name": tr("THE HAND"),
			"lock_desc": tr("GET THE STOCK PRICE BELOW $10 TO UNLOCK"),
			#"lock_desc": tr("PLAY 1 GAME TO UNLOCK"),
			"starting_pool": [0,1,2]
		},
		
	3 : {
			"name": tr("APE"),
			"lock_desc": tr("WIN A GAME WITH OVER 100 CARDS IN THE DECK"),
			"starting_pool": [0,1,8]
		},
	
	4 : {
			"name": tr("BLACK SWAN"),
			"lock_desc": tr("SUCCESSFULLY PASS WEEK 3 TO UNLOCK"),
			"starting_pool": [0,1,3]
		},
	
	5 : {
			"name": tr("BIG PHARMA"),
			"lock_desc": tr("WIN WITH MORE THAN 15 PILL SLOTS TO UNLOCK"),#.replace("15", "10"),
			"starting_pool": [0,1,6]
		},
		
	6 : {
			"name": tr("FALLING KNIFE"),
			"lock_desc": tr("WIN WITH MORE THAN $1,000,000 TO UNLOCK"),
			"starting_pool": [0,1,12]
		},
	
	7 : {
			"name": tr("COMPUTER"),
			"lock_desc": tr("BEAT THE HIGHEST DIFFICULTY TO UNLOCK"),
			"starting_pool": [0,1,2,3,4,6,7,8,9,11,12,13]
		},
		
	8 : {
			"name": tr("LORD OF FLIES"),
			"lock_desc": tr("WIN WITH THREE OR MORE DIFFERENT CHARACTERS TO UNLOCK"),
			"starting_pool": [9]
		},
	
	9 : {
			"name": tr("PLUTOCRAT"),
			"lock_desc": tr("WIN THREE OR MORE GAMES TO UNLOCK"),
			"starting_pool": [0,1,13]
		},
	
	10 : {
			"name": tr("THE CROWD"),
			"lock_desc": tr("DISCARD 30 CARDS IN A SINGLE DAY TO UNLOCK"),
			"starting_pool": [0,1,11]
		},
	11 : {
			"name": tr("LIMITLESS"),
			"lock_desc": tr("DISCOVER 100 OR MORE DIFFERENT CARDS TO UNLOCK"),
			"starting_pool": [0,1,2]
		},
		
	12 : {
			"name": tr("TBA"),
			"lock_desc": tr("MORE CHARACTERS ARE TO BE ADDED IN FUTURE UPDATES")
			#"lock_desc": tr("LOCKED IN DEMO")
		},

}

#array to keep track of decks for each chars
var prof_decks : Array[Dictionary] = [deck_1, deck_1, deck_2, deck_3] 


var passives_0 = {
	
	"0": {
		"id" : 2002,
		"stack" : 0,
		"alt_stack": 0,
	}
	
	
}

#TUTO
var deck_tuto : Dictionary = {
	
	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	

	
	}

var passives_tuto = {	

}


#INTERN
#var deck_1 : Dictionary = {
#
#	"1": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"2": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"3": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"4": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"5": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},
#	"6": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#
#	"11": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"12": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"13": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"14": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"15": {
#		"index": 1111,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"16": {
#		"index": 1000,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#
#	"17": {
#		"index": 1000,
#		"stack": 3,
#		"tags": {},
#		"level": 0
#	},   
#
#	"18": {
#		"index": 1000,
#		"stack": 3,
#		"tags": {},
#		"level": 0
#	},   
#
#
#
#	}


var deck_1 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1101,
		"stack": 3,
		"tags": {},
		"level": 0
	},   

	"18": {
		"index": 2101,
		"stack": 3,
		"tags": {},
		"level": 0
	},   



	}

var passives_1 = {	
	"0": {
		"id" : 20100,
		"stack" : 0,
		"alt_stack": 0,
	},

}


#SYSTEM
var deck_2 : Dictionary = {
	

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1131,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"18": {
		"index": 2106,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	
	
	
	}

var passives_2 = {	
	
	"0": {
		"id" : 20003,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"1": {
		"id" : 20002,
		"stack" : 0,
		"alt_stack": 0,
	},
	
}

#APE
var deck_3 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1112,
		"stack": 0,
		"tags": {},
		"level": 0
	},   


	}

#var deck_3 : Dictionary = {
#
#	"1": {
#		"index": 1117,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"2": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"3": {
#		"index": 102,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"4": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#	"5": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},
#	"6": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	}, 
#
#	"11": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"12": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"13": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"14": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"15": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#	"16": {
#		"index": 1115,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#
#	"17": {
#		"index": 1112,
#		"stack": 0,
#		"tags": {},
#		"level": 0
#	},   
#
#
#	}


var passives_3 = {	
	
	"0": {
		"id" : 20004,
		"stack" : 0,
		"alt_stack": 0,
	},
#	"1": {
#		"id" : 20005,
#		"stack" : 0,
#		"alt_stack": 0,
#	},
	
	
}



#BLACK SWAN


var deck_4 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1154,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"18": {
		"index": 2153,
		"stack": 0,
		"tags": {},
		"level": 0
	},   



	}

var passives_4 = {	
	"0": {
		"id" : 20008,
		"stack" : 0,
		"alt_stack": 0,
	},
	
}




#BIG PHARMA


var deck_5 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1153,
		"stack": 0,
		"tags": {},
		"level": 0
	},   




	}

var passives_5 = {	
	"0": {
		"id" : 20006,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"1": {
		"id" : 20007,
		"stack" : 0,
		"alt_stack": 0,
	},
	
}






#FALLING KNIFE


var deck_6 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1156,
		"stack": 0,
		"tags": {},
		"level": 0
	},   




	}

var passives_6 = {	
	"0": {
		"id" : 20009,
		"stack" : 0,
		"alt_stack": 0,
	},
	
#	"1": {
#		"id" : 20013,
#		"stack" : 0,
#		"alt_stack": 0,
#	},
	
	
}






#computer


var deck_7 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1157,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	
	"18": {
		"index": 2155,
		"stack": 0,
		"tags": {},
		"level": 0
	},   



	}

var passives_7 = {	
	"0": {
		"id" : 20010,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"1": {
		"id" : 20011,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"2": {
		"id" : 20012,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	
	
}


#LORD OF FLIES


var deck_8 : Dictionary = {

	"1": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"7": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"8": {
		"index": 1167,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	
	"18": {
		"index": 2165,
		"stack": 0,
		"tags": {},
		"level": 0
	},   



	}

var passives_8 = {	
	"0": {
		"id" : 20014,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"1": {
		"id" : 20015,
		"stack" : 0,
		"alt_stack": 0,
	},
	
}



#PLUTOCRAT


var deck_9 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1168,
		"stack": 0,
		"tags": {},
		"level": 0
	},   


	}

var passives_9 = {	
	"0": {
		"id" : 20016,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"1": {
		"id" : 20017,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"2": {
		"id" : 20020,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	"3": {
		"id" : 20021,
		"stack" : 0,
		"alt_stack": 0,
	},
	
}




#THE CROWD


var deck_10 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1169,
		"stack": 0,
		"tags": {},
		"level": 0
	},   




	}

var passives_10 = {	
	"0": {
		"id" : 20018,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	
}




#LIMITLESS


var deck_11 : Dictionary = {

	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	}, 

	"11": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"12": {
		"index": 201,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"13": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"14": {
		"index": 202,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"15": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	"16": {
		"index": 203,
		"stack": 0,
		"tags": {},
		"level": 0
	},   

	"17": {
		"index": 1157,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	
	"18": {
		"index": 2155,
		"stack": 0,
		"tags": {},
		"level": 0
	},   



	}

var passives_11 = {	
	"0": {
		"id" : 20019,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	
}


#CUSTOM DECK SETTINGS

var custom_deck : Dictionary
var custom_passives : Dictionary = {	
	"0": {
		"id" : 20019,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	
}

#CUSTOM OPTIONS
var cus_early_week_debt_mult = 0
var cus_week_debt_mult = 0

var cus_all_pool = false
var cus_short_sell = false
var cus_can_skip_card_sel = false

var cus_stacking_balance = false
var cus_fluid_target_based_on_balance = false
var cus_deduct_balance = false
