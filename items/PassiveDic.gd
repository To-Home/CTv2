extends Node

class_name passivedic



var norm_items : Dictionary = {
	"0" : {
		"name" : "RISK TAKER",
		"thumbnail" : load("res://Graphics/UI/skills/inheritance.png"),
		"desc" : "*2 LEVERAGE ON SELL",
		"price" : 0,
		"sellprice" : 0,
		"char_skill" : false
	},
	"1" : {
		"name" : "SHAREHOLDER",
		"thumbnail" : load("res://Graphics/UI/skills/health+.png"),
		"desc" : "+4 SHARES ON SELL",
		"price" : 0,
		"sellprice" : 0,
		"char_skill" : false
	},
	"2" : {
		"name" : "PRICE LIFT",
		"thumbnail" : load("res://Graphics/UI/shop/Skillicon1_07.png"),
		"desc" : "+5% EVERY TIME A COMMAND IS PLAYED",
		"price" : 0,
		"sellprice" : 0,
		"char_skill" : false
	},
	"3" : {
		"name" : "COMPOUND",
		"thumbnail" : load("res://icon.svg"),
		"desc" : "+1 SHARES EVERY TIME AN ITEM HAS BEEN TRIGGERED",
		"price" : 0,
		"sellprice" : 0,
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
	mainscreen.connect("pre_sell" , mybutton.passive_func)

func disconnect_passive_0(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_func)
	
func passive_item_0(mainscreen:main, mybutton = null):
	if mybutton.queued_trigger == false:
		mybutton.queued_trigger = true
		mainscreen.trigger_next_passive(mybutton)
	else:
		mybutton.queued_trigger = false
		mainscreen.lev_stack *= 2
		#mybutton.animation_player.play("bounce")

#FORMAT FOR CONNECTING SIGNALS
func signal_passive_1(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_func)

func disconnect_passive_1(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_func)
	print("signal")
	
func passive_item_1(mainscreen:main, mybutton = null):
	if mybutton.queued_trigger == false:
		mybutton.queued_trigger = true
		mainscreen.trigger_next_passive(mybutton)
	else:
		mybutton.queued_trigger = false
		
		mainscreen.share_stack += 4
		
		#mybutton.animation_player.play("bounce")
	

#FORMAT FOR EDITING VARIABLES
func signal_passive_2(mainscreen:main, mybutton = null):
#	if mainscreen.saveload_finished == true:
#		mainscreen.balance += 1000000
	mainscreen.connect("skill_use_finished" , mybutton.passive_func)
	

func disconnect_passive_2(mainscreen:main, mybutton = null):
#	mainscreen.balance -= 1000000
#	print("signal")
	mainscreen.disconnect("skill_use_finished" , mybutton.passive_func)
	
	
func passive_item_2(mainscreen:main, mybutton = null):
	if mybutton.queued_trigger == false:
		mybutton.queued_trigger = true
		mainscreen.trigger_next_passive(mybutton)
	else:
		mybutton.queued_trigger = false

		mainscreen.new_stock.base_volatility = 0.05
		mainscreen.temp_tick += 1

		mainscreen.new_stock.check_data(1, 9)
		mainscreen.new_day_for(1)
		
		mybutton.animation_player.play("bounce")



func signal_passive_3(mainscreen:main, mybutton = null):
	mainscreen.connect("passive_triggered" , mybutton.passive_queue_sell)

func disconnect_passive_3(mainscreen:main, mybutton = null):
	mainscreen.disconnect("passive_triggered" , mybutton.passive_queue_sell)
	print("signal")
	
func passive_item_3(mainscreen:main, mybutton = null):
	
	
	mainscreen.share_stack += 1
	mybutton.animation_player.play("bounce")
		

#NULL SLOT FOR WHEN NO ITEMS ARE POSSIBLE TO APPEAR IN SHOP
func signal_passive_1000(mainscreen:main, mybutton = null):
	pass

func disconnect_passive_1000(mainscreen:main, mybutton = null):
	pass
	
func passive_item_1000(mainscreen:main, mybutton = null):
	pass
	
	


