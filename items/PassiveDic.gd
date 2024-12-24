extends Node

class_name passivedic



var norm_items : Dictionary = {
	"0" : {
		"name" : "SELLING = MONEY",
		"thumbnail" : load("res://Graphics/UI/skills/inheritance.png"),
		"desc" : "GAIN +$10000 ON SELL",
		"price" : 666,
		"sellprice" : 66,
		"char_skill" : false
	},
	"1" : {
		"name" : "NEW STOCK = NEW PASSIVE SLOT",
		"thumbnail" : load("res://Graphics/UI/skills/health+.png"),
		"desc" : "GAIN NEW PASSIVE SLOT WHEN SETTING NEW TARGET",
		"price" : 999,
		"sellprice" : 99,
		"char_skill" : false
	},
	"2" : {
		"name" : "test +$1000000",
		"thumbnail" : load("res://Graphics/UI/shop/Skillicon1_07.png"),
		"desc" : "test gain 1M",
		"price" : 1,
		"sellprice" : 1,
		"char_skill" : false
	},
	"1000" : {
		"name" : "placeholder",
		"thumbnail" : load("res://Graphics/UI/skills/snail.png"),
		"desc" : "null",
		"price" : 1,
		"sellprice" : 1,
		"char_skill" : false
	},
}

func signal_passive_0(mainscreen:main, mybutton = null):
	mainscreen.connect("sell_signal" , mybutton.passive_func)

func disconnect_passive_0(mainscreen:main, mybutton = null):
	mainscreen.disconnect("sell_signal" , mybutton.passive_func)
	print("signal")
	
func passive_item_0(mainscreen:main, mybutton = null):
	mainscreen.balance += 10000


#FORMAT FOR CONNECTING SIGNALS
func signal_passive_1(mainscreen:main, mybutton = null):
	mainscreen.connect("found_new_stock" , mybutton.passive_func)

func disconnect_passive_1(mainscreen:main, mybutton = null):
	mainscreen.disconnect("found_new_stock" , mybutton.passive_func)
	print("signal")
	
func passive_item_1(mainscreen:main, mybutton = null):
	mainscreen.passive_slot += 1
	

#FORMAT FOR EDITING VARIABLES
func signal_passive_2(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mainscreen.balance += 1000000

func disconnect_passive_2(mainscreen:main, mybutton = null):
	mainscreen.balance -= 1000000
	print("signal")
	
func passive_item_2(mainscreen:main, mybutton = null):
	pass

#NULL SLOT FOR WHEN NO ITEMS ARE POSSIBLE TO APPEAR IN SHOP
func signal_passive_1000(mainscreen:main, mybutton = null):
	pass

func disconnect_passive_1000(mainscreen:main, mybutton = null):
	pass
	
func passive_item_1000(mainscreen:main, mybutton = null):
	pass
	
	

