extends Node

class_name itemdic


var norm_items : Dictionary = {
	"0" : {
		"name" : "FIND NEW TARGET",
		"thumbnail" : load("res://Graphics/UI/skills/luckup.png"),
		"desc" : "CHANGE THE CURRENT TARGET STOCK",
		"price" : 10000,
		"sellprice" : 1000,
		"cooldown_s" : 10,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false
	},
	"1" : {
		"name" : "ITEM 1",
		"thumbnail" : load("res://Graphics/UI/shop/shop8.png"),
		"desc" : "[color=green]INCREASE[/color] BALANCE\nBALANCE +$9999",
		"price" : 4999,
		"sellprice" : 1000,
		"cooldown_s" : 10,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false
	},
	"2" : {
		"name" : "SPREAD FAKE NEWS",
		"thumbnail" : load("res://Graphics/UI/shop/shop9.png"),
		"desc" : "SPREAD FAKE NEWS TO TEMPORARILY LIFT STOCK PRICE\nDURATION AND AMOUNT VARIES",
		"price" : 99,
		"sellprice" : 9,
		"cooldown_s" : 30,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false
	},
	"3" : {
		"name" : "ITEM 3",
		"thumbnail" : load("res://Graphics/UI/shop/shop12.png"),
		"desc" : "SKILL SLOT + 1",
		"price" : 10,
		"sellprice" : 1,
		"cooldown_s" : 15,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false
	},
	"4" : {
		"name" : "ITEM 4",
		"thumbnail" : load("res://Graphics/UI/shop/shop11.png"),
		"desc" : "+$100 EVERY NEW GREEN BAR, LASTING FOR NEXT TWO HOURS",
		"price" : 5,
		"sellprice" : 1,
		"cooldown_s" : 10,
		"is_trigger" : true,
		"trigger_dur" : 24,
		"char_skill" : false
	},
	"5" : {
		"name" : "ITEM 5 - TRIGGER TYPE",
		"thumbnail" : load("res://Graphics/UI/Buttons/togglebutton1.png"),
		"desc" : "NEXT SHOP PRICES HALVED",
		"price" : 100,
		"sellprice" : 100,
		"cooldown_s" : 240,
		"is_trigger" : true,
		"trigger_dur" : 99999,
		"char_skill" : false
	},
	"6" : {
		"name" : "ORACLE",
		"thumbnail" : load("res://Graphics/UI/skills/orcale.png"),
		"desc" : "PREDICT NEXT HOUR'S STOCK PRICE",
		"price" : 100,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : true
	},
	
	"1000" : {
		"name" : "LOOP ITEM",
		"thumbnail" : load("res://Graphics/UI/skills/meditate1.png"),
		"desc" : "NO MORE AVAILABLE ITEMS",
		"price" : 10000,
		"sellprice" : 100,
		"cooldown_s" : 10,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false
	},
}

func active_item_0(mainscreen:main, mybutton = null):
	mainscreen.kill_stock(mainscreen.selected_stock)
	mainscreen.add_new_stock()
	
func active_item_1(mainscreen:main, mybutton = null):
	mainscreen.balance += 9999

func active_item_2(mainscreen:main, mybutton = null):
	mainscreen.modify_stock_price(mainscreen.selected_stock, 1.1, 10)

func active_item_3(mainscreen:main, mybutton = null):
	mainscreen.skill_slot += 1

func active_item_4(mainscreen:main, mybutton = null):
	if mybutton.remaining_trigger_time == norm_items["4"]["trigger_dur"]:
		pass
	else:
		if mainscreen.selected_stock.my_data[str(mainscreen.selected_stock.day+ 1)]["Close"] > mainscreen.selected_stock.my_data[str(mainscreen.selected_stock.day + 1)]["Open"]:
			mainscreen.balance += 100
			mybutton.animation_player.play("bounce")

func active_item_5(mainscreen:main, mybutton = null):
	if mybutton.remaining_trigger_time == norm_items["5"]["trigger_dur"]:
		
		mybutton.remaining_trigger_time = ((((mainscreen.day_end_hour - mainscreen.today_hour) * 60) - (mainscreen.today_minute))/5) + 2
		
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/Buttons/togglebutton3.png")
		mainscreen.shop_price_mult /= 2
	elif mybutton.remaining_trigger_time == 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/Buttons/togglebutton1.png")
		mainscreen.shop_price_mult *= 2


func active_item_6(mainscreen:main, mybutton = null):
	var current_stock : stock = mainscreen.selected_stock
	
	if current_stock.my_data.has(str(current_stock.day + 1)) == true:
		var bars_until_day_end = ((mainscreen.day_end_hour*60) - ((mainscreen.today_hour * 60) + mainscreen.today_minute))/5
		current_stock.check_data(bars_until_day_end)
		
		
		var gain = snapped(((current_stock.my_data[str(current_stock.day + bars_until_day_end)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day)]["Close"]) * 100, 1)
		
		

		var message
		if gain >= 0:
			message = "TODAY'S CLOSING PRICE FOR [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] WILL BE [color=green]$" + str(snappedf(current_stock.my_data[str(current_stock.day + bars_until_day_end)]["Close"] * current_stock.price_multiplier , 0.1)) + "(+" + str(gain) + "%)[/color]\n(MARKET WILL CLOSE AT " + str(mainscreen.day_end_hour) + ":00)"
			var tooltipmessage = "TODAY'S CLOSING PRICE FOR [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] WILL BE [color=green]$" + str(snappedf(current_stock.my_data[str(current_stock.day + bars_until_day_end)]["Close"] * current_stock.price_multiplier , 0.1)) + "[/color]."
			current_stock.my_connected_button.add_tooltip_text("ORACLE", tooltipmessage,bars_until_day_end)
			
		
		else:
			message = "TODAY'S CLOSING PRICE FOR [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] WILL BE [color=firebrick]$" + str(snappedf(current_stock.my_data[str(current_stock.day + bars_until_day_end)]["Close"] * current_stock.price_multiplier , 0.1)) + "(" + str(gain) + "%)[/color]\n(MARKET WILL CLOSE AT " + str(mainscreen.day_end_hour) + ":00)"
			var tooltipmessage = "TODAY'S CLOSING PRICE FOR [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] WILL BE [color=firebrick]$" + str(snappedf(current_stock.my_data[str(current_stock.day + bars_until_day_end)]["Close"] * current_stock.price_multiplier , 0.1)) + "[/color]."
			current_stock.my_connected_button.add_tooltip_text("ORACLE", tooltipmessage,bars_until_day_end)
		
		
		mainscreen.show_message("ORACLE" , message, "THE ORACLE", load("res://Graphics/UI/skills/orcale.png"))

func active_item_1000(mainscreen:main, mybutton = null):
	pass
	
