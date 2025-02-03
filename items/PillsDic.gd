extends Node

class_name pilldic


var norm_items : Dictionary = {
	"0" : {
		"name" : "CAFFEINE",
		"thumbnail" : load("res://Graphics/UI/consumable/caffein2.png"),
		"desc" : "INCREASE CURRENT TICK BY 1",
		"cost" : 2,
		"sellcost" : 1
	},
	"1" : {
		"name" : "SLEEPING PILL",
		"thumbnail" : load("res://Graphics/UI/consumable/caffein2.png"),
		"desc" : "DELETE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	"2" : {
		"name" : "ENERGY DRINK",
		"thumbnail" : load("res://Graphics/UI/consumable/caffein2.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	"3" : {
		"name" : "FLOWER",
		"thumbnail" : load("res://Graphics/UI/consumable/caffein2.png"),
		"desc" : "TOKEN *2",
		"cost" : 5,
		"sellcost" : 1
	},
	"4" : {
		"name" : "MUSHROOM",
		"thumbnail" : load("res://Graphics/UI/consumable/caffein2.png"),
		"desc" : "REROLL HAND",
		"cost" : 2,
		"sellcost" : 1
	},

}



func active_pill_0(mainscreen:main, mybutton = null):
	mainscreen.remaining_tick += 1

func can_use_0(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.remaining_tick > 0:
		return true
	else:
		return false
	
func setup_desc_0(mainscreen:main, mybutton = null) -> String:

	var desc = "+1 [color=gold]TICK⧗[/color]"
	
	return mainscreen.format_text(desc)


func active_pill_1(mainscreen:main, mybutton = null):
	mainscreen.delete_next_skill = true

func can_use_1(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.remaining_tick > 0 and mainscreen.delete_next_skill == false and mainscreen.dup_next_skill == false:
		return true
	else:
		return false
	
	
func setup_desc_1(mainscreen:main, mybutton = null) -> String:

	var desc = "[color=gold]REMOVE[/color] NEXT COMMAND USED"
	
	return mainscreen.format_text(desc)
	
	

func active_pill_2(mainscreen:main, mybutton = null):
	mainscreen.dup_next_skill = true

func can_use_2(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.remaining_tick > 0 and mainscreen.delete_next_skill == false and mainscreen.dup_next_skill == false:
		return true
	else:
		return false
	
	
func setup_desc_2(mainscreen:main, mybutton = null) -> String:

	var desc = "[color=gold]DUPLICATE[/color] NEXT COMMAND USED"
	
	return mainscreen.format_text(desc)
	
	
	
func active_pill_3(mainscreen:main, mybutton = null):
	mainscreen.tokens *= 2

func can_use_3(mainscreen:main, mybutton = null) -> bool:
	return true
	
	
func setup_desc_3(mainscreen:main, mybutton = null) -> String:

	var desc = "DOUBLE CURRENT GOLD"
	
	return mainscreen.format_text(desc)	
	

	
func active_pill_4(mainscreen:main, mybutton = null):
	mainscreen.reroll_hand(4)

func can_use_4(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.remaining_tick > 0 and mainscreen.delete_next_skill == false and mainscreen.dup_next_skill == false:
		return true
	else:
		return false
	
	
func setup_desc_4(mainscreen:main, mybutton = null) -> String:

	var desc = "REPLACE ALL COMMANDS IN HAND"
	
	return mainscreen.format_text(desc)	
