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
		"name" : "LOCKED",
		"ui_img" : load("res://Graphics/Portraits/locked.gif"),
		"text_color" : Color.html("2bfd7d"),
		},	
		
	
	}
	

var archive_id : int = 0

var tutorial_enabled = false
var difficulty = 0


var all_difficulties = {
	
	"0" : {
		"name": tr("NORMAL"),
		"perks": [],
		"cleared_chars": [],
		"lock_status": false
	},
	
	
	"1" : {
		"name": tr("HARD"),
		"perks": ["30001","30002"],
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
var locked_char = 4

#char names

var prof_names : Dictionary ={
	1 : {
			"name": tr("INSIDER"),
			"lock_desc": tr("NONE"),
			"starting_pool": [0,1,4]
		},
		
	2 : {
			"name": tr("THE HAND"),
			"lock_desc": tr("BEAT THE DEMO WITH $10,000 OR MORE"),
			"starting_pool": [0,1,2]
		},
		
	3 : {
			"name": tr("APE"),
			"lock_desc": tr("BEAT THE DEMO WITH 30 OR MORE CARDS IN DECK"),
			"starting_pool": [0,1,8]
		},
		
	4 : {
			"name": tr("TBA"),
			"lock_desc": tr("MORE CHARACTERS ARE TO BE ADDED IN FUTURE UPDATES")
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
		"index": 1131,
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
	
	"18": {
		"index": 1112,
		"stack": 0,
		"tags": {},
		"level": 0
	},   
	
	
	
	}

var passives_3 = {	
	
	"0": {
		"id" : 20004,
		"stack" : 0,
		"alt_stack": 0,
	},
	
	
}

