extends Node

class_name upgradedic

var norm_pool : Array = ["1","7","100","101","103","104","105","107","109"]
var rare_pool : Array = ["102","106","108","110"]
var norm_ups : Dictionary = {
	"0": {
		"name" : "EMPTY",
		"tagname" : "EMPTY",
		"thumbnail" : load("res://Graphics/UI/skills/hourglass1.png"),
		"desc" : "PLACEHOLDER UPGRADE",
		"level" : 1,
		"mycolor" : "white"
	},
	"1": {
		"name" : "MODIFY: +1",
		"tagname" : "ONE_UP",
		"thumbnail" : load("res://Graphics/UI/tags/tag1.png"),
		"desc" : "CHANGE CARD VALUE BY 1",
		"level" : 1,
		"mycolor" : "skyblue"
	},	
	"2": {
		"name" : "REPEAT",
		"tagname" : "REPEAT",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "BASE REPEAT COUNT +1",
		"level" : 1,
		"mycolor" : "orange"
	},	
	"3": {
		"name" : "QUICK",
		"tagname" : "QUICK",
		"thumbnail" : load("res://Graphics/UI/tags/tag3.png"),
		"desc" : "DOESN'T TAKE UP QUEUE COUNT",
		"level" : 1,
		"mycolor" : "purple"
	},	
	
	"4": {
		"name" : "RANDOM",
		"tagname" : "RANDOM",
		"thumbnail" : load("res://Graphics/UI/tags/tag4.png"),
		"desc" : "UP A RANDOM UPGRADE",
		"level" : 1,
		"mycolor" : "pink"
	},	
	"5": {
		"name" : "WHIPSAW",
		"tagname" : "WHIPSAW",
		"thumbnail" : load("res://Graphics/UI/tags/tag1.png"),
		"desc" : "IF CARD TYPE DIFFERENT FROM PREV, RETRIGGER +1",
		"level" : 1,
		"mycolor" : "skyblue"
	},	
	
	"6": {
		"name" : "MADNESS",
		"tagname" : "MADNESS",
		"thumbnail" : load("res://Graphics/UI/tags/tag6.png"),
		"desc" : "10x price change amount",
		"level" : 1,
		"mycolor" : "red"
	},	
	
	"7": {
		"name" : "MODIFY: -1",
		"tagname" : "-1",
		"thumbnail" : load("res://Graphics/UI/tags/tag6.png"),
		"desc" : "CHANGE CARD VALUE BY 1",
		"level" : 1,
		"mycolor" : "red"
	},	
	
	
	"100": {
		"name" : "VOLATILE",
		"tagname" : "VOLATILE",
		"thumbnail" : load("res://Graphics/UI/tags/tag1.png"),
		"desc" : "10x price change amount",
		"level" : 1,
		"mycolor" : "skyblue"
	},	
	
	"101": {
		"name" : "WHIPSAW",
		"tagname" : "WHIPSAW",
		"thumbnail" : load("res://Graphics/UI/tags/tag5.png"),
		"desc" : "10x price change amount",
		"level" : 1,
		"mycolor" : "yellow"
	},	
	
	"102": {
		"name" : "PANIC",
		"tagname" : "PANIC",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "10x price change amount",
		"level" : 1,
		"mycolor" : "orange"
	},	
	"103": {
		"name" : "BANDWAGON",
		"tagname" : "BANDWAGON",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "2.0X IF NUMBER UNDER 3",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"104": {
		"name" : "HONORED",
		"tagname" : "HONORED",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "10% CHANCE TO ADD A TOKEN",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"105": {
		"name" : "AFTERMARKET",
		"tagname" : "AFTERMARKET",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "RETRIGGER +1 IF NO DISCARD",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"106": {
		"name" : "PARROT",
		"tagname" : "PARROT",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "IF RETRIGGERED 3 OR MORE TIMES, RETRIGGER +3",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"107": {
		"name" : "BIAS",
		"tagname" : "BIAS",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "X1.1 PER EVERY SAME NUMBERED CARD IN DECK",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"108": {
		"name" : "CULT",
		"tagname" : "CULT",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "ADD A COPY OF THIS CARD IN DECK, IF TRIGGERED MORE THAN 5 TIMES IN SINGLE PHASE",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"109": {
		"name" : "EFFICIENCY",
		"tagname" : "EFFICIENCY",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "IF LESS THAN 3 CARDS WERE PLAYED THIS PHASE",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"110": {
		"name" : "ACE",
		"tagname" : "ACE",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "ADD A COPY OF THIS CARD IN DECK, IF TRIGGERED MORE THAN 5 TIMES IN SINGLE PHASE",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	
	"111": {
		"name" : "STATIC",
		"tagname" : "STATIC",
		"thumbnail" : load("res://Graphics/UI/tags/tag2.png"),
		"desc" : "THIS CARD CANNOT BE DELETED, OR TRANSFORMED.",
		"level" : 1,
		"mycolor" : "orange"
	},	
	
	"1001": {
		"name" : "BONUS: TOKENS",
		"tagname" : "TOKENS",
		"thumbnail" : load("res://Graphics/UI/tags/bonus1.png"),
		"desc" : "TOKENS +5",
		"level" : 1,
		"mycolor" : "green"
	},	
	"1002": {
		"name" : "BONUS: SEED",
		"tagname" : "SEED",
		"thumbnail" : load("res://Graphics/UI/tags/bonus2.png"),
		"desc" : "starting balance +10%",
		"level" : 1,
		"mycolor" : "skyblue"
	},	
	"1003": {
		"name" : "BONUS: TOLERANCE",
		"tagname" : "TOLERANCE",
		"thumbnail" : load("res://Graphics/UI/tags/bonus3.png"),
		"desc" : "DISCARD +1",
		"level" : 1,
		"mycolor" : "red"
	},	

}


func upgrade_0(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("0") == false:
		tags["0"] = norm_ups["0"]["level"]
	else:
		tags["0"] += norm_ups["0"]["level"]
	
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.update_my_slots()
	
	
func setup_desc_0(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "BLANK UPGRADE"
	
	return mainscreen.format_text(desc)
	



func upgrade_1(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#+1 INDEX, IF NOT MAX
	if int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) != 109 or int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) != 119:
		index = int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) + 1
		shop.buy_sfx.play()
		shop.already_upgraded = true
	else:
		shop.nobuy_sfx.play()
		print("MAX ID REACHED")
	
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.update_my_slots()
	
	
func setup_desc_1(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "INCREASE CARD NUMBER BY 1\n(MAX: 9)"
	
	return mainscreen.format_text(desc)


func upgrade_7(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#+1 INDEX, IF NOT MAX
	if int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) != 100 or int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) != 110:
		index = int(mainscreen.full_deck[cardnumb_in_fulldeck]["index"]) - 1
		shop.buy_sfx.play()
		shop.already_upgraded = true
	else:
		shop.nobuy_sfx.play()
		print("MIN ID REACHED")
	
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.update_my_slots()
	
	
func setup_desc_7(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "DECREASE CARD NUMBER BY 1\n(MIN: 9)"
	
	return mainscreen.format_text(desc)
	



func upgrade_2(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("2") == false:
		tags["2"] = norm_ups["2"]["level"]
	else:
		tags["2"] += norm_ups["2"]["level"]
	
	
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_2(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "TARGET CARD RETRIGGERS ONCE MORE"
	elif level == 0:
		desc = "CARD RETRIGGER COUNT +1"
	else:
		desc = "CARD RETRIGGER COUNT +" + str(level) + "\n(SCALES WITH LEVEL)"
		
	return mainscreen.format_text(desc)


func upgrade_3(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("3") == false:
		tags["3"] = norm_ups["3"]["level"]
	else:
		tags["3"] += norm_ups["3"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_3(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "IF TARGET CARD IS BEING PLAYED, INCREASE PLAYABLE CARD COUNT BY 1"
	elif level == 0:
		desc = "IF THIS CARD IS BEING PLAYED, INCREASE PLAYABLE CARD COUNT BY 1"
	else:
		desc = "IF THIS CARD IS BEING PLAYED, INCREASE PLAYABLE CARD COUNT BY " + str(level) + "\n(SCALES WITH LEVEL)"
		
	
	return mainscreen.format_text(desc)


func upgrade_4(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.keys().size() > 0:
		shop.buy_sfx.play()
		shop.already_upgraded = true
		
		var target = tags.keys().pick_random()
		
		tags[target] += 1
		
	else:
		shop.nobuy_sfx.play()
	
	
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.update_my_slots()
	
	
func setup_desc_4(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "TARGET CARD GAINS +1 ON ONE OF ITS UPGRADES"
	
	return mainscreen.format_text(desc)




func upgrade_5(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("5") == false:
		tags["5"] = norm_ups["5"]["level"]
	else:
		tags["5"] += norm_ups["5"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_5(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "IF TARGET CARD IS TRIGGERED AFTER A DIFFERENT TYPE CARD, RETRIGGER +1"
	elif level == 0:
		desc = "IF THIS CARD PLAYS AFTER A DIFFERENT TYPE CARD, RETRIGGER +1"
	else:
		desc = "IF THIS CARD PLAYS AFTER A DIFFERENT TYPE CARD, RETRIGGER +" + str(level) + "\n(SCALES WITH STACK)"
		
	
	return mainscreen.format_text(desc)


func upgrade_6(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("6") == false:
		tags["6"] = norm_ups["6"]["level"]
	else:
		tags["6"] += norm_ups["6"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_6(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "TARGET'S PRICE MODIFIER x10.\n\nTARGET ADDS A COPY OF ITSELF NUMBERED '0' ON EVERY TRIGGER"
	elif level == 0:
		desc = "IF THIS CARD PLAYS AFTER A DIFFERENT TYPE CARD, RETRIGGER +1"
	else:
		desc = "IF THIS CARD PLAYS AFTER A DIFFERENT TYPE CARD, RETRIGGER +" + str(level) + "\n(SCALES WITH STACK)"
		
	
	return mainscreen.format_text(desc)
	




func upgrade_100(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("100") == false:
		tags["100"] = norm_ups["100"]["level"]
	else:
		tags["100"] += norm_ups["100"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_100(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "MODIFY THIS CARD'S EFFECT BY X1.5"
	elif level == 1:
		desc = "MODIFY THIS CARD'S EFFECT BY X1.5"
	else:
		var modifier = 1.5 * level
		desc = "MODIFY THIS CARD'S EFFECT BY X" + str(modifier) + "\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)
	

func upgrade_101(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("101") == false:
		tags["101"] = norm_ups["101"]["level"]
	else:
		tags["101"] += norm_ups["101"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_101(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "CARD'S EFFECT IS MODIFIED BY X2.0, IF PLAYED AFTER A DIFFERENT TYPE CARD"
	elif level == 1:
		desc = "CARD'S EFFECT IS MODIFIED BY X2.0, IF PLAYED AFTER A DIFFERENT TYPE CARD"
	else:
		var modifier = 2 * level
		desc = "CARD'S EFFECT IS MODIFIED BY X" + str(modifier) + ", IF PLAYED AFTER A DIFFERENT TYPE CARD\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)
		
	
func upgrade_102(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("102") == false:
		tags["102"] = norm_ups["102"]["level"]
	else:
		tags["102"] += norm_ups["102"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_102(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "MODIFY THIS CARD'S EFFECT BY X10.0.\nTHIS CARD CANNOT RETRIGGER ANYMORE."
	elif level == 1:
		desc = "MODIFY THIS CARD'S EFFECT BY X10.0.\nTHIS CARD CANNOT RETRIGGER ANYMORE."
	else:
		var modifier = 10 * level
		desc = "MODIFY THIS CARD'S EFFECT BY X" + str(modifier) + ".\nTHIS CARD CANNOT RETRIGGER ANYMORE.\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)


func upgrade_103(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("103") == false:
		tags["103"] = norm_ups["103"]["level"]
	else:
		tags["103"] += norm_ups["103"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_103(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "CARD EFFECT X2.0, IF CARD NUMBER IS 3 OR LESS"
	elif level == 1:
		desc = "CARD EFFECT X2.0, IF CARD NUMBER IS 3 OR LESS"
	else:
		var modifier = 2 * level
		desc = "CARD EFFECT X" + str(modifier) + ", IF CARD NUMBER IS 3 OR LESS.\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)
	
func upgrade_104(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("104") == false:
		tags["104"] = norm_ups["104"]["level"]
	else:
		tags["104"] += norm_ups["104"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_104(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "+10% CHANCE TO ADD A TOKEN ON TRIGGER"
	elif level == 1:
		desc = "+10% CHANCE TO ADD A TOKEN ON TRIGGER"
	else:
		var modifier = 10 * level
		desc = str(modifier) + "% CHANCE TO ADD A TOKEN ON TRIGGER\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)


func upgrade_105(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("105") == false:
		tags["105"] = norm_ups["105"]["level"]
	else:
		tags["105"] += norm_ups["105"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_105(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "RETRIGGER +1, IF NO DISCARDS ARE REMAINING"
	elif level == 1:
		desc = "RETRIGGER +1, IF NO DISCARDS ARE REMAINING"
	else:
		var modifier = 1 * level
		desc = "RETRIGGER +" + str(modifier) + ", IF NO DISCARDS ARE REMAINING\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)




func upgrade_106(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("106") == false:
		tags["106"] = norm_ups["106"]["level"]
	else:
		tags["106"] += norm_ups["106"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_106(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "IF THIS CARD TRIGGERED 3 OR MORE TIMES, RETRIGGER +3"
	elif level == 1:
		desc = "IF THIS CARD TRIGGERED 3 OR MORE TIMES, RETRIGGER +3"
	else:
		var modifier = 3 * level
		desc = "IF THIS CARD TRIGGERED 3 OR MORE TIMES, RETRIGGER +" + str(modifier) + "\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)


func upgrade_107(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("107") == false:
		tags["107"] = norm_ups["107"]["level"]
	else:
		tags["107"] += norm_ups["107"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_107(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "CARD EFFECT X1.1 PER EVERY SAME NUMBERED CARD IN DECK"
	elif level == 1:
		desc = "CARD EFFECT X1.1 PER EVERY SAME NUMBERED CARD IN DECK"
	else:
		var modifier = 1.1 * level
		desc = "CARD EFFECT X" + str(modifier) + " PER EVERY SAME NUMBERED CARD IN DECK\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)


func upgrade_108(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("108") == false:
		tags["108"] = norm_ups["108"]["level"]
	else:
		tags["108"] += norm_ups["108"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_108(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "+5% CHANCE TO COPY THIS CARD IN DECK UPON TRIGGERING"
	elif level == 1:
		desc = "+5% CHANCE TO COPY THIS CARD IN DECK UPON TRIGGERING"
	else:
		var modifier = 5 * level
		desc = "+" + str(modifier) + "% CHANCE TO COPY THIS CARD IN DECK UPON TRIGGERING\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)

func upgrade_109(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("109") == false:
		tags["109"] = norm_ups["109"]["level"]
	else:
		tags["109"] += norm_ups["109"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_109(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "RETRIGGER +1, IF 3 OR LESS CARDS ARE BEING PLAYED"
	elif level == 1:
		desc = "RETRIGGER +1, IF 3 OR LESS CARDS ARE BEING PLAYED"
	else:
		var modifier = 1 * level
		desc = "RETRIGGER +" + str(modifier) + ", IF 3 OR LESS CARDS ARE BEING PLAYED\n(SCALED WITH STACK)"
		
	
	return mainscreen.format_text(desc)
	
func upgrade_110(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	var index : int = mainscreen.full_deck[cardnumb_in_fulldeck]["index"]
	var stack : int = mainscreen.full_deck[cardnumb_in_fulldeck]["stack"]
	var tags : Dictionary = mainscreen.full_deck[cardnumb_in_fulldeck]["tags"]
	
	#ADD THE CURRENT TAG TO THE TAGS
	#IF TAG EXISTS, UPGRADE IT, BY ADDING THE VALUE
	if tags.has("110") == false:
		tags["110"] = norm_ups["110"]["level"]
	else:
		tags["110"] += norm_ups["110"]["level"]
	
	shop.buy_sfx.play()
	shop.already_upgraded = true
	#ERASE THE SELECTED CARD FROM FULL DECK
	mainscreen.full_deck.erase(cardnumb_in_fulldeck)
	
	#AND THEN ADD THE CARD WITH SAME DATA, AND A NEW TAG
	mainscreen.full_deck[cardnumb_in_fulldeck] = {
		"index": index,
		"stack": stack,
		"tags" : tags
	}
	
	#FINALLY UPDATE THE BUTTON DISPLAYED IN SHOP
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
	
func setup_desc_110(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	if level == 0:
		desc = "CARD EFFECT X10, IF BEING PLAYED ALONE"
	elif level == 1:
		desc = "CARD EFFECT X10, IF BEING PLAYED ALONE"
	else:
		var modifier = 10 * level
		desc = "CARD EFFECT X" + str(modifier) + ", IF BEING PLAYED ALONE\n(SCALED WITH STACK)"
		
		
	
	return mainscreen.format_text(desc)


func setup_desc_111(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc
	
	desc = "THIS CARD CANNOT BE DELETED OR TRANSFORMED."

	
	return mainscreen.format_text(desc)
	
	
func upgrade_1001(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	mainscreen.tokens += 3
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
func setup_desc_1001(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "TOKENS +3"
	
	return mainscreen.format_text(desc)


func upgrade_1002(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	mainscreen.start_balance *= 1.1
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
func setup_desc_1002(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "DAILY CASH +10%"
	
	return mainscreen.format_text(desc)


func upgrade_1003(mainscreen:main, cardnumb_in_fulldeck:String, shop:dayend_shop):
	#THIS FUNCTION WILL BE TRIGGERED, WHEN UPGRADE CHOSEN ON DAY END
	
	#SAVE DATA OF THE CARD THAT WILL BE UPGRADED
	mainscreen.base_remaining_discards += 1
	shop.buy_sfx.play()
	shop.already_upgraded = true
	shop.update_my_slots()
	
func setup_desc_1003(mainscreen:main, mybutton = null, level =  0) -> String:
	var desc = "DISCARD +1"
	
	return mainscreen.format_text(desc)
