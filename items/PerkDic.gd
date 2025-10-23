extends Node

class_name perkdic



var norm_items : Dictionary = {
	"0" : {
		"name" : "UNLUCKY",
		"thumbnail" : load("res://Graphics/UI/Buttons/steam.png"),
		"desc" : "STOCK PRICE FALLS AT DAY START",
	},
	"1" : {
		"name" : "ADDICT",
		"thumbnail" : load("res://Graphics/UI/Buttons/steam.png"),
		"desc" : "STARTING LEVERAGE -90% IF CONSUMABLE SLOT IS EMPTY",
	},
	"2" : {
		"name" : "WASTEFUL",
		"thumbnail" : load("res://Graphics/UI/Buttons/steam.png"),
		"desc" : "SHOP PRICE *2",
	},
	"3" : {
		"name" : "CAUTIOUS",
		"thumbnail" : load("res://Graphics/UI/Buttons/steam.png"),
		"desc" : "-10% LEVERAGE EVERY TIME A COMMAND IS PLAYED",
	},
	"4" : {
		"name" : "STINGY",
		"thumbnail" : load("res://Graphics/UI/Buttons/steam.png"),
		"desc" : "SHARES DOES NOT INCREASE MORE THAN 1, IF PRICE IS HIGHER THAN $50",
	},

}



func on_perk_0(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_started_complete" , mybutton.trigger)
	
	if mainscreen.saveload_finished == true:
		mainscreen.start_tick += 2
	
func active_perk_0(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	mainscreen.temp_tick += 1

	mainscreen.new_stock.check_data(1, 9)
	mainscreen.new_day_for(1)
	
	mybutton.wiggle()

func setup_desc_0(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+2 [color=gold]TICKS⧗[/color]\n\n-10% PRICE AT THE START OF EVERY DAY."
	
	return mainscreen.format_text(desc)



func on_perk_1(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger)
	
	if mainscreen.saveload_finished == true:
		mainscreen.start_tick += 2
	
func active_perk_1(mainscreen:main, mybutton = null):
	if mainscreen.all_pill_indexes.size() < 1:
		mainscreen.lev_stack *= 0.1
	mybutton.wiggle()

func setup_desc_1(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+2 [color=gold]TICKS⧗[/color]\n\nIF NO CONSUMABLES ARE OWNED AT DAY START, -90% LEVERAGE RATIO"
	
	return mainscreen.format_text(desc)



func on_perk_2(mainscreen:main, mybutton = null):
	#mainscreen.connect("new_day_signal" , mybutton.trigger)
	
	if mainscreen.saveload_finished == true:
		mainscreen.start_tick += 2
		mainscreen.shop_price_mult *= 2
	
func active_perk_2(mainscreen:main, mybutton = null):
	mybutton.wiggle()

func setup_desc_2(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+2 [color=gold]TICKS⧗[/color]\n\nEVERYTHING IN SHOP COSTS [color=firebrick]+100%[/color] MORE"
	
	return mainscreen.format_text(desc)
	
	

func on_perk_3(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_use_finished" , mybutton.trigger)
	
	if mainscreen.saveload_finished == true:
		mainscreen.start_tick += 2
	
func active_perk_3(mainscreen:main, mybutton = null):
	mainscreen.lev_stack *= 0.9
	mybutton.wiggle()

func setup_desc_3(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+2 [color=gold]TICKS⧗[/color]\n\n-10% LEVERAGE RATIO, EVERY TIME A COMMAND IS PLAYED."
	
	return mainscreen.format_text(desc)


func on_perk_4(mainscreen:main, mybutton = null):
	mainscreen.connect("share_changed" , mybutton.trigger)
	
	if mainscreen.saveload_finished == true:
		mainscreen.start_tick += 2
	
func active_perk_4(mainscreen:main, mybutton = null):
	if mainscreen.current_price > 50:
		if mainscreen.share_stack > 1:
			mainscreen.share_stack = 1
		mybutton.wiggle()

func setup_desc_4(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+2 [color=gold]TICKS⧗[/color]\n\nIF CURRENT PRICE IS OVER $50, SHARES CANNOT AMOUNT HIGHER THAN 1."
	
	return mainscreen.format_text(desc)

