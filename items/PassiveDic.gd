extends Node

class_name passivedic


var norm_pool : Array = ["2001","2002","2003","2004","2005"]
var rare_pool : Array = ["2006", "2007", "2008"]
var legendary_pool : Array = ["2009", "2010"]

var event_pool : Array = ["10001", "10003","10004",]

var norm_items : Dictionary = {
	"0" : {
		"name" : "PAWN",
		"thumbnail" : load("res://Graphics/UI/advisors/pawn.png"),
		"desc" : "*1.5 LEVERAGE ON SELL",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1" : {
		"name" : "SHAREHOLDER",
		"thumbnail" : load("res://Graphics/UI/advisors/shareholder.png"),
		"desc" : "+4 SHARES ON SELL",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"2" : {
		"name" : "ACTIVIST",
		"thumbnail" : load("res://Graphics/UI/advisors/activist.png"),
		"desc" : "+5% EVERY TIME A COMMAND IS PLAYED",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	
	"3" : {
		"name" : "GAMBLER",
		"thumbnail" : load("res://Graphics/UI/advisors/gambler.png"),
		"desc" : "50% CHANCE FOR SHOP REROLL TO BE FREE",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},

	"4" : {
		"name" : "DEALER",
		"thumbnail" : load("res://Graphics/UI/advisors/dealer.png"),
		"desc" : "IF TARGET BEATEN BY +100%, GAIN RANDOM CONSUMABLE",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},

	"5" : {
		"name" : "LOANSHARK",
		"thumbnail" : load("res://Graphics/UI/advisors/loanshark.png"),
		"desc" : "BASE REWARD GOLD +2, MAX INTEREST INCREASED TO 7",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	"6" : {
		"name" : "A BEAR",
		"thumbnail" : load("res://Graphics/UI/advisors/bear.png"),
		"desc" : "EVERY TIME THE PRICE FALLS, 1.2X LEVERAGE",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	"7" : {
		"name" : "CLERK",
		"thumbnail" : load("res://Graphics/UI/advisors/clerk.png"),
		"desc" : "2 SHARES EVERY TIME A CARD IS DRAWN",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	"8" : {
		"name" : "ASTRONAUT",
		"thumbnail" : load("res://Graphics/UI/advisors/astronaut.png"),
		"desc" : "GAIN 0.2X LEVERAGE PER DIFFERENT COMMAND PLAYED CONSECUTIVELY",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	
	"9" : {
		"name" : "PROSPECT",
		"thumbnail" : load("res://Graphics/UI/advisors/prospect.png"),
		"desc" : "GAIN 0.2X LEVERAGE PER EVERY 5 COMMANDS PLAYED",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	"10" : {
		"name" : "PRODIGY",
		"thumbnail" : load("res://Graphics/UI/advisors/prodigy.png"),
		"desc" : "30 SHARES.  AMOUNT FALLS BY 1 EVERY TIME A COMMAND IS PLAYED",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	"11" : {
		"name" : "BANKER",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	"12" : {
		"name" : "MANAGER",
		"thumbnail" : load("res://Graphics/UI/advisors/manager.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	"13" : {
		"name" : "FRAUD",
		"thumbnail" : load("res://Graphics/UI/advisors/fraud.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	"14" : {
		"name" : "SNOWMAN",
		"thumbnail" : load("res://Graphics/UI/advisors/snowman.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	"15" : {
		"name" : "LIBRARIAN",
		"thumbnail" : load("res://Graphics/UI/advisors/librarian.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},	
	
	
	"100" : {
		"name" : "SHARE +1",
		"thumbnail" : load("res://Graphics/UI/advisors/librarian.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"101" : {
		"name" : "+10% ON 1",
		"thumbnail" : load("res://Graphics/UI/advisors/snowman.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"102" : {
		"name" : "DISCARD +99",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"103" : {
		"name" : "BUBBLE",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"104" : {
		"name" : "GOLDEN AGE",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"105" : {
		"name" : "CHART PATTERNS",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	"106" : {
		"name" : "EXTENSION",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"107" : {
		"name" : "JACKPOT",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	"108" : {
		"name" : "EXCHANGE",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	"109" : {
		"name" : "NOISY MARKET",
		"thumbnail" : load("res://Graphics/UI/advisors/banker.png"),
		"desc" : "",
		"price" : 0,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"triggerable" : true
	},	
	
	"1001" : {
		"name" : "PARROT",
		"thumbnail" : load("res://Graphics/UI/advisors/PARROT.png"),
		"desc" : "",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1002" : {
		"name" : "SCRIBE",
		"thumbnail" : load("res://Graphics/UI/advisors/SCRIBE.png"),
		"desc" : "",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1003" : {
		"name" : "DOPER",
		"thumbnail" : load("res://Graphics/UI/advisors/DOPER.png"),
		"desc" : "",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1004" : {
		"name" : "MAGICIAN",
		"thumbnail" : load("res://Graphics/UI/advisors/SLOT MACHINE.png"),
		"desc" : "",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1005" : {
		"name" : "SQUIRE",
		"thumbnail" : load("res://Graphics/UI/advisors/squire.png"),
		"desc" : "+1 SHARES EVERY TIME AN ITEM HAS BEEN TRIGGERED",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	
	"2001" : {
		"name" : "RECYCLER",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/recycle.png"),
		"desc" : "EVERYTIME A QUEUED CARD IS REMOVED, PRICE +9%",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2002" : {
		"name" : "RAPIDFIRE",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rapidfire.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2003" : {
		"name" : "REBOUND",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rebound.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2004" : {
		"name" : "ON THE ROLL",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/on_a_roll.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2005" : {
		"name" : "CROWLIKE",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/crowlike.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2006" : {
		"name" : "POACHER",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/poacher.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2007" : {
		"name" : "FOMO",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/fomo.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2008" : {
		"name" : "RISK TAKER",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/risktaker.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2009" : {
		"name" : "ONE TRICK PONY",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/pony.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2010" : {
		"name" : "CONTRARIAN",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/CONTRARIAN.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"10000" : {
		"name" : "placeholder",
		"thumbnail" : load("res://Graphics/UI/skills/snail.png"),
		"desc" : "null",
		"price" : 1,
		"sellprice" : 1,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	
	
	"10001" : {
		"name" : "RECESSION",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_recession.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
	
	"10002" : {
		"name" : "UNUSUAL ACTIVITY",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_unusual.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
	
	"10003" : {
		"name" : "UNCERTAINTY",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_uncertainty.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
	
	"10004" : {
		"name" : "CORRECTIONS",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_correction.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
	
	"10005" : {
		"name" : "VOLATILE",
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_volatile.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
}

func signal_passive_0(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_0(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
	
func passive_item_0(mainscreen:main, mybutton = null):
#	if mybutton.queued_trigger == false:
#		mainscreen.queued_passive_list += [mybutton]
#		mainscreen.trigger_next_passive(mybutton)
#		if mybutton.trait_type == "OBSESSIVE":
#			mainscreen.trigger_next_passive(mybutton)
#	else:
#		mybutton.queued_trigger = false
		mainscreen.lev_stack *= 1.5
		#mybutton.animation_player.play("bounce")

func setup_desc_0(mainscreen:main, mybutton = null) -> String:
	var desc = "1.5x LEVERAGE RATIO ON DAY END"
	
	return mainscreen.format_text(desc)
	
#FORMAT FOR CONNECTING SIGNALS
func signal_passive_1(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1(mainscreen:main, mybutton = null):
#	if mybutton.queued_trigger == false:
#		mainscreen.queued_passive_list += [mybutton]
#		mainscreen.trigger_next_passive(mybutton)
#
#		if mybutton.trait_type == "OBSESSIVE":
#			mainscreen.trigger_next_passive(mybutton)
#	else:
#		mybutton.queued_trigger = false
		
		mainscreen.share_stack += 4
		
		#mybutton.animation_player.play("bounce")

func setup_desc_1(mainscreen:main, mybutton = null) -> String:
	var desc = "+4 SHARES ON DAY END"
	
	return mainscreen.format_text(desc)
		

#FORMAT FOR EDITING VARIABLES
func signal_passive_2(mainscreen:main, mybutton = null):
#	if mainscreen.saveload_finished == true:
#		mainscreen.balance += 1000000
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)

func disconnect_passive_2(mainscreen:main, mybutton = null):
#	mainscreen.balance -= 1000000
#	print("signal")
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_2(mainscreen:main, mybutton = null):
#	if mybutton.queued_trigger == false:
#		mainscreen.queued_passive_list += [mybutton]
#		mainscreen.trigger_next_passive(mybutton)
#		if mybutton.trait_type == "OBSESSIVE":
#			mainscreen.trigger_next_passive(mybutton)
#	else:
#		mybutton.queued_trigger = false

		mainscreen.new_stock.base_volatility = 0.05
		mainscreen.temp_tick += 1

		mainscreen.new_stock.check_data(1, 9)
		mainscreen.new_day_for(1)
		
		mybutton.animation_player.play("bounce")

func setup_desc_2(mainscreen:main, mybutton = null) -> String:
	var desc = "+5% PRICE ON DAY START"
	
	return mainscreen.format_text(desc)
	




func signal_passive_3(mainscreen:main, mybutton = null):
	mainscreen.connect("shop_rerolled" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_3(mainscreen:main, mybutton = null):
	mainscreen.disconnect("shop_rerolled" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_3(mainscreen:main, mybutton = null):
	if randi_range(1,5) == 1:
		mybutton.animation_player.process_mode = 0
		mainscreen.end_day_shop.reroll_cost = 0
	else:
		mybutton.animation_player.process_mode = 4

func setup_desc_3(mainscreen:main, mybutton = null) -> String:
	var desc = "WHEN REROLLING SHOP, 20% CHANCE FOR REROLL COST TO RESET TO 0"
	
	return mainscreen.format_text(desc)



func signal_passive_4(mainscreen:main, mybutton = null):
	mainscreen.connect("target_beaten_100" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_4(mainscreen:main, mybutton = null):
	mainscreen.disconnect("target_beaten_100" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_4(mainscreen:main, mybutton = null):
	if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
		mainscreen.add_new_pill(int(PillsDic.norm_items.keys().pick_random()))

func setup_desc_4(mainscreen:main, mybutton = null) -> String:
	var desc = "IF TARGET BEATEN BY AT LEAST 100%+, GAIN A RANDOM CONSUMABLE"
	
	return mainscreen.format_text(desc)
	


func signal_passive_5(mainscreen:main, mybutton = null):
	mainscreen.connect("day_over" , mybutton.trait_progress)
	if mainscreen.saveload_finished == true:
		mainscreen.base_token_reward += 2
		mainscreen.max_token_interest += 2
		
func disconnect_passive_5(mainscreen:main, mybutton = null):
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	if mainscreen.saveload_finished == true:
		mainscreen.base_token_reward -= 2
		mainscreen.max_token_interest -= 2
		
func passive_item_5(mainscreen:main, mybutton = null):
	if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
		mainscreen.add_new_pill(int(PillsDic.norm_items.keys().pick_random()))

func setup_desc_5(mainscreen:main, mybutton = null) -> String:
	var desc = " +2 DAILY REWARD GOLD, +2 MAX INTEREST"
	
	return mainscreen.format_text(desc)


func signal_passive_6(mainscreen:main, mybutton = null):
	mainscreen.connect("price_fall" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_6(mainscreen:main, mybutton = null):
	mainscreen.disconnect("price_fall" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_6(mainscreen:main, mybutton = null):
	mainscreen.lev_stack *= 1.2
	
func setup_desc_6(mainscreen:main, mybutton = null) -> String:
	var desc = "1.2X LEVERAGE RATIO EVERY TIME THE PRICE FALLS"
	
	return mainscreen.format_text(desc)
	

func signal_passive_7(mainscreen:main, mybutton = null):
	mainscreen.connect("drawn_command" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_7(mainscreen:main, mybutton = null):
	mainscreen.disconnect("drawn_command" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_7(mainscreen:main, mybutton = null):
	mainscreen.share_stack += 2
	
func setup_desc_7(mainscreen:main, mybutton = null) -> String:
	var desc = "+2 SHARES EVERY TIME A NEW COMMAND IS DRAWN"
	
	return mainscreen.format_text(desc)



func signal_passive_8(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0
	mainscreen.connect("new_skill_used" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("consecutive_skill_used" , mybutton.passive_queue_sell_3)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_8(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_skill_used" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("consecutive_skill_used" , mybutton.passive_queue_sell_3)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_8(mainscreen:main, mybutton = null):
	mybutton.stack += 1

func passive_item2_8(mainscreen:main, mybutton = null):
	var x = (1 + (mybutton.stack*0.2))
	mainscreen.lev_stack *= x

func passive_item3_8(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0

func setup_desc_8(mainscreen:main, mybutton = null) -> String:
	var xxx
	if mybutton is MyPassiveButton:
		xxx = str(1 + (0.2*mybutton.stack)) + "x "
	else:
		xxx = "1.0x "
	
	var desc = xxx + "LEVERAGE RATIO ON DAY END.\n\nAMOUNT IS INCREASED BY 0.2x PER DIFFERENT COMMAND PLAYED CONSECUTIVELY"
	
	return mainscreen.format_text(desc)
	
	
	

func signal_passive_9(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0
	mainscreen.connect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_9(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_9(mainscreen:main, mybutton = null):
	mybutton.stack += 1

func passive_item2_9(mainscreen:main, mybutton = null):
	var temp : float = mybutton.stack
	temp /= 5
	
	temp = floor(temp) * 0.2
	
	var x : float = (1 + temp)
	
	mainscreen.lev_stack *= x
	print("XXXXXXXXXX: ", x)
	
func setup_desc_9(mainscreen:main, mybutton = null) -> String:
	var xxx
	var temp  : float  = mybutton.stack
	temp /= 5
	temp = floor(temp) * 0.2
	
	if mybutton is MyPassiveButton:
		
		xxx = str(1 + temp) + "x "
	else:
		xxx = "1x "
		
	var desc =  xxx + "LEVERAGE RATIO ON DAY END.\n\nAMOUNT IS INCREASED BY 0.2x EVERY TIME 5 COMMANDS ARE PLAYED"
	
	return mainscreen.format_text(desc)





func signal_passive_10(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 30
	mainscreen.connect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_10(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_10(mainscreen:main, mybutton = null):
	if mybutton.stack > 0:
		mybutton.stack -= 1

func passive_item2_10(mainscreen:main, mybutton = null):
	mainscreen.share_stack += mybutton.stack
	
func setup_desc_10(mainscreen:main, mybutton = null) -> String:
	var xxx
	
	if mybutton is MyPassiveButton:
		xxx = str(mybutton.stack)
	else:
		xxx = "30"
		
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nAMOUNT DECREASES BY 1 EVERY TIME A COMMANDS IS PLAYED"
	
	return mainscreen.format_text(desc)


func signal_passive_11(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_11(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_11(mainscreen:main, mybutton = null):
	mainscreen.share_stack += mainscreen.tokens

func setup_desc_11(mainscreen:main, mybutton = null) -> String:
	var xxx = str(mainscreen.tokens)
	
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nGAIN AMOUNT EQUALS TO THE OWNED GOLD AMOUNT"
	
	return mainscreen.format_text(desc)



func signal_passive_12(mainscreen:main, mybutton = null):
	mainscreen.connect("share_changed" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_12(mainscreen:main, mybutton = null):
	mainscreen.disconnect("share_changed" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_12(mainscreen:main, mybutton = null):
	mainscreen.lev_stack *= 1.1

func setup_desc_12(mainscreen:main, mybutton = null) -> String:
	var xxx = str(mainscreen.tokens)
	
	var desc = "1.1x LEVERAGE, EVERYTIME THE SHARE AMOUNT CHANGES"
	
	return mainscreen.format_text(desc)
	
	

func signal_passive_13(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_13(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_13(mainscreen:main, mybutton = null):
	var x = (0.5 * floor((100 - mainscreen.current_price)/10))
	
	mainscreen.lev_stack *= (1.5 + x)


func setup_desc_13(mainscreen:main, mybutton = null) -> String:
	var x = (0.5 * floor((100 - mainscreen.current_price)/10))
	
	var xxx = str(1.5 + x)
	
	var desc = xxx + "x LEVERAGE ON DAY END.\n\nGAIN AMOUNT INCREASES BY 0.5x FOR EVERY $10 UNDER $100 OF CURRENT PRICE"
	
	return mainscreen.format_text(desc)
	
		
		
		
		
func signal_passive_14(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_14(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_14(mainscreen:main, mybutton = null):
	var x = floor(mainscreen.current_price/50) * 5
	
	mainscreen.share_stack += x


func setup_desc_14(mainscreen:main, mybutton = null) -> String:
	var x = floor(mainscreen.current_price/50) * 5
	
	var xxx = str(x)
	
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nGAIN AMOUNT INCREASES BY 5 FOR EVERY $50 OF CURRENT PRICE"
	
	return mainscreen.format_text(desc)



func signal_passive_15(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_15(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_15(mainscreen:main, mybutton = null):
	var x : float = mainscreen.full_deck.size()
	x /= 100
	
	
	mainscreen.new_stock.base_volatility = x
	mainscreen.temp_tick += 1

	mainscreen.new_stock.check_data(1, 9)
	mainscreen.new_day_for(1)

func setup_desc_15(mainscreen:main, mybutton = null) -> String:
	var x = mainscreen.full_deck.size()
	
	var xxx = str(x)
	
	
	var desc = "+" + xxx + "% PRICE ON DAY START.\n\nGAIN AMOUNT INCREASES BY 1% FOR EVERY COMMAND IN FULL DECK"
	
	return mainscreen.format_text(desc)



func signal_passive_100(mainscreen:main, mybutton = null):
	mainscreen.connect("hand_sequence_ended" , mybutton.reserve_passive)
	
func disconnect_passive_100(mainscreen:main, mybutton = null):
	mainscreen.disconnect("hand_sequence_ended" , mybutton.reserve_passive)

func reserve_passive_100(mainscreen:main, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
	

func passive_item_100(mainscreen:main, mybutton = null):
	mainscreen.share_stack += 1
	mainscreen.format_new_log("TRIGGERED '+5%'!")
	
	#DOES NOT GEN NEW DAY
	mainscreen.play_next_skill_is_no_new_day = true
	
	mybutton.queued_trigger = false

func setup_desc_100(mainscreen:main, mybutton = null) -> String:
	var desc = "+1 SHARE"
	
	return mainscreen.format_text(desc)



func signal_passive_101(mainscreen:main, mybutton = null):
	mainscreen.connect("p1_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_101(mainscreen:main, mybutton = null):
	mainscreen.disconnect("p1_card_used" , mybutton.reserve_passive)

func reserve_passive_101(mainscreen:main, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
	
func passive_item_101(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.1
	

	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	mainscreen.format_new_log("TRIGGERED '10 for 1'!")
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_101(mainscreen:main, mybutton = null) -> String:
	var desc = "+10% when '1' is used"
	
	return mainscreen.format_text(desc)





func signal_passive_102(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mainscreen.remaining_discards += 99
		mainscreen.base_remaining_discards += 99
	
	
func disconnect_passive_102(mainscreen:main, mybutton = null):
	if mainscreen.saveload_finished == true:
		mainscreen.remaining_discards -= 99
		mainscreen.base_remaining_discards -= 99

func reserve_passive_102(mainscreen:main, mybutton = null):
	pass
	
func passive_item_102(mainscreen:main, mybutton = null):
	pass
	
	
func setup_desc_102(mainscreen:main, mybutton = null) -> String:
	var desc = "+99 DISCARDS PER DAY"
	
	return mainscreen.format_text(desc)





func signal_passive_103(mainscreen:main, mybutton = null):
	mainscreen.connect("change_over_20p" , mybutton.reserve_passive)
	
func disconnect_passive_103(mainscreen:main, mybutton = null):
	mainscreen.disconnect("change_over_20p" , mybutton.reserve_passive)

func reserve_passive_103(mainscreen:main, mybutton = null):
	if mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
func passive_item_103(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	mybutton.queued_trigger = false
	mainscreen.format_new_log("TRIGGERED 'BUBBLE'!")
	
func setup_desc_103(mainscreen:main, mybutton = null) -> String:
	var desc = "IF TRIGGERED CARD EFFECT WAS BIGGER THAN +/-20%, RETRIGGER IT."
	
	return mainscreen.format_text(desc)



func signal_passive_104(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult *= 10
	mybutton.stack = 10
	mainscreen.connect("hand_sequence_ended" , mybutton.reserve_passive)
	
func disconnect_passive_104(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult -= mybutton.stack
	mainscreen.disconnect("hand_sequence_ended" , mybutton.reserve_passive)

func reserve_passive_104(mainscreen:main, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_104(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.card_modif_mult /= mybutton.stack
	mybutton.stack -= 0.2
	mainscreen.card_modif_mult *= mybutton.stack
	
	mybutton.queued_trigger = false
	mainscreen.format_new_log("TRIGGERED 'GOLDEN AGE'!")
	
func setup_desc_104(mainscreen:main, mybutton = null) -> String:
	var desc = "ALL CARD EFFECT X10.0.\nTHIS BONUS DECAYS BY 0.1 EVERY TIME A CARD HAS BEEN TRIGGERED."
	
	if mybutton is MyPassiveButton:
		var stacks = snappedf(mybutton.stack, 0.01)
		desc = "ALL CARD EFFECT X" + str(stacks) + ".\nTHIS BONUS DECAYS BY 0.2 EVERY TIME A CARD HAS BEEN TRIGGERED."
		
	return mainscreen.format_text(desc)



func signal_passive_105(mainscreen:main, mybutton = null):
	mainscreen.connect("five_row" , mybutton.reserve_passive)
	
func disconnect_passive_105(mainscreen:main, mybutton = null):
	mainscreen.disconnect("five_row" , mybutton.reserve_passive)

func reserve_passive_105(mainscreen:main, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_105(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	var target : MySkillButton = mainscreen.queued_skills.get_child(0)
	
	var index : int = int(target.myindex)
	var stack : int = target.stack
	var tags : Dictionary = target.tags
	
	var newid = randi_range(1,10000)
	
	while mainscreen.full_deck.keys().has(str(newid)):
		newid = randi_range(1,10000)
		
	mainscreen.full_deck[str(newid)] = {
		"index": index,
		"stack": stack,
		"tags" : tags,

	}
	
	mainscreen.current_remaining_deck[str(newid)] = {
		"index": index,
		"stack": stack,
		"tags" : tags,

	}

	
	mybutton.queued_trigger = false
	mainscreen.format_new_log("TRIGGERED 'CHART PATTERNS'!")
	
func setup_desc_105(mainscreen:main, mybutton = null) -> String:
	var desc = "IF FIVE IN A ROW HAS BEEN PLAYED, COPY THE FIRST CARD INTO THE DECK"

	return mainscreen.format_text(desc)



func signal_passive_106(mainscreen:main, mybutton = null):
	mainscreen.connect("one_card_played" , mybutton.reserve_passive)
	
func disconnect_passive_106(mainscreen:main, mybutton = null):
	mainscreen.disconnect("one_card_played" , mybutton.reserve_passive)

func reserve_passive_106(mainscreen:main, mybutton = null):
	if mainscreen.remaining_sells == 0 and mainscreen.phase_is_buy == false:
		if mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		
func passive_item_106(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.current_queue_skill.remaining_repeat_count += 3
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	mybutton.queued_trigger = false
	
	mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_106(mainscreen:main, mybutton = null) -> String:
	var desc = "IF ONLY ONE CARD IS PLAYED ON THE LAST SELL, RETRIGGER +3"
	
	return mainscreen.format_text(desc)
	


func signal_passive_107(mainscreen:main, mybutton = null):
	mybutton.stack = 0
	mainscreen.connect("p7_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_107(mainscreen:main, mybutton = null):
	mainscreen.disconnect("p7_card_used" , mybutton.reserve_passive)

func reserve_passive_107(mainscreen:main, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_107(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.balance += 77 + (mybutton.stack * 7)
	
	mybutton.stack += 1
	
	mybutton.queued_trigger = false
	
	mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_107(mainscreen:main, mybutton = null) -> String:
	var desc = "GAIN +$77 EVERYTIME CARD '7' IS TRIGGERED.\n INCREASE GAIN AMOUNT BY $7." 
	
	if mybutton is MyPassiveButton:
		var stack = 77 + (mybutton.stack * 7)
		desc = "BALANCE +$" + str(mainscreen.format_number_big_with_k(stack)) + " EVERYTIME CARD '7' IS TRIGGERED.\n INCREASE GAIN AMOUNT BY $7." 
	
	return mainscreen.format_text(desc)



func signal_passive_108(mainscreen:main, mybutton = null):
	mybutton.stack = 0
	mainscreen.connect("p1_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_108(mainscreen:main, mybutton = null):
	mainscreen.disconnect("p1_card_used" , mybutton.reserve_passive)

func reserve_passive_108(mainscreen:main, mybutton = null):
	if randi_range(1,100) <= 50:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		
func passive_item_108(mainscreen:main, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.tokens += 1
	
	mybutton.queued_trigger = false
	
	mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_108(mainscreen:main, mybutton = null) -> String:
	var desc = "EVERYTIME CARD '1' IS TRIGGERED, GAIN 1 TOKEN BY 50% CHANCE" 
	
	return mainscreen.format_text(desc)



func signal_passive_109(mainscreen:main, mybutton = null):
	mainscreen.upgrade_bonus_0 += 1
	mainscreen.upgrade_bonus_1 += 1
	mainscreen.upgrade_bonus_2 += 1
	mainscreen.upgrade_bonus_3 += 1
func disconnect_passive_109(mainscreen:main, mybutton = null):
	mainscreen.upgrade_bonus_0 -= 1
	mainscreen.upgrade_bonus_1 -= 1
	mainscreen.upgrade_bonus_2 -= 1
	mainscreen.upgrade_bonus_3 -= 1

func reserve_passive_109(mainscreen:main, mybutton = null):

	pass
		
func passive_item_109(mainscreen:main, mybutton = null):
	pass
	
func setup_desc_109(mainscreen:main, mybutton = null) -> String:
	var desc = "ALL CARDS NUMBERED '3' OR LESS GAINS +1 MAX UPGRADE" 
	
	return mainscreen.format_text(desc)




func signal_passive_1001(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1001(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1001(mainscreen:main, mybutton = null):
	var num = randi_range(1, mainscreen.all_skill_buttons.size()-1)
	var total_cost = 0

	var target = mainscreen.all_skill_buttons[num]
	total_cost = ItemDic.norm_items[str(target.myindex)]["cost"]

	
	mainscreen.temp_tick += total_cost
	
	target._on_pressed()

func setup_desc_1001(mainscreen:main, mybutton = null) -> String:
	
	var desc = "AT DAY END, TRIGGER ONE RANDOM COMMAND IN HAND"
	
	return mainscreen.format_text(desc)



func signal_passive_1002(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1002(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1002(mainscreen:main, mybutton = null):
	mainscreen.dup_next_skill = true

func setup_desc_1002(mainscreen:main, mybutton = null) -> String:
	
	var desc = "DUPLICATE THE FIRST PLAYED COMMAND EVERY DAY"
	
	return mainscreen.format_text(desc)



func signal_passive_1003(mainscreen:main, mybutton = null):
	mainscreen.connect("pill_used" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1003(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pill_used" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1003(mainscreen:main, mybutton = null):
	if mainscreen.shop_loaded == false:
		mainscreen.lev_stack *= 1.5

func setup_desc_1003(mainscreen:main, mybutton = null) -> String:
	
	var desc = "x1.5 LEVERAGE EVERY TIME A CONSUMABLE IS USED"
	
	return mainscreen.format_text(desc)


func signal_passive_1004(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1004(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1004(mainscreen:main, mybutton = null):
	if mainscreen.shop_loaded == false:
		mainscreen.share_stack += 77

func setup_desc_1004(mainscreen:main, mybutton = null) -> String:
	
	var desc = "+77 SHARES ON DAY END, IF PRICE IS BETWEEN $70 TO $80"
	
	return mainscreen.format_text(desc)



func signal_passive_1005(mainscreen:main, mybutton = null):
	mainscreen.connect("passive_triggered" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1005(mainscreen:main, mybutton = null):
	mainscreen.disconnect("passive_triggered" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1005(mainscreen:main, mybutton = null):
	
	if mainscreen.shop_loaded == false:
		mainscreen.share_stack += 1
		mybutton.animation_player.process_mode = 0
	else:
		mybutton.animation_player.process_mode = 4
		

func setup_desc_1005(mainscreen:main, mybutton = null) -> String:
	
	var desc = "+1 SHARE EVERY TIME AN ADVISOR HAS BEEN TRIGGERED"
	
	return mainscreen.format_text(desc)
	
	
	
	
	
func signal_passive_2001(mainscreen:main, mybutton = null):
	mainscreen.connect("removed_card" , mybutton.reserve_passive)

func disconnect_passive_2001(mainscreen:main, mybutton = null):
	mainscreen.disconnect("removed_card" , mybutton.reserve_passive)


func reserve_passive_2001(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		
		mainscreen.queued_passive_list += [mybutton]
		
		mainscreen.queued_passive_tick += 1
	

func passive_item_2001(mainscreen:main, mybutton = null):
	

	mainscreen.asset_modifier += mainscreen.share_stack * 0.09
	#mainscreen.queued_tick += 1

	mainscreen.format_new_log("TRIGGERED 'RECYCLER'!")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2001(mainscreen:main, mybutton = null) -> String:
	
	var desc = "EVERYTIME A QUEUED CARD IS DELETED FROM DECK, TOTAL ASSETS +9%"
	
	return mainscreen.format_text(desc)
		
	
	
	
func signal_passive_2002(mainscreen:main, mybutton = null):
	mainscreen.connect("first_card_finished_trigger" , mybutton.reserve_passive)

func disconnect_passive_2002(mainscreen:main, mybutton = null):
	mainscreen.disconnect("first_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_2002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2002(mainscreen:main, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 3
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2002(mainscreen:main, mybutton = null) -> String:
	
	var desc = "FIRST CARD IN QUEUE GETS +3 TRIGGERS"
	
	return mainscreen.format_text(desc)
		
	
	

func signal_passive_2003(mainscreen:main, mybutton = null):
	mainscreen.connect("drop_over_10p" , mybutton.reserve_passive)

func disconnect_passive_2003(mainscreen:main, mybutton = null):
	mainscreen.disconnect("drop_over_10p" , mybutton.reserve_passive)


func reserve_passive_2003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2003(mainscreen:main, mybutton = null):
	
	mainscreen.new_stock.base_volatility = 0.07
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	mainscreen.format_new_log("TRIGGERED 'REBOUND'!")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2003(mainscreen:main, mybutton = null) -> String:
	
	var desc = "IF PRICE DROPS -10% OR MORE IN A SINGLE TICK, PRICE +7%"
	
	return mainscreen.format_text(desc)
		
		
	
func signal_passive_2004(mainscreen:main, mybutton = null):
	mainscreen.connect("retriggered_3_times" , mybutton.reserve_passive)

func disconnect_passive_2004(mainscreen:main, mybutton = null):
	mainscreen.disconnect("retriggered_3_times" , mybutton.reserve_passive)


func reserve_passive_2004(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2004(mainscreen:main, mybutton = null):
	
	mainscreen.asset_modifier += mainscreen.share_stack * 0.05
	
	mainscreen.format_new_log("TRIGGERED 'ON THE ROLL'!")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2004(mainscreen:main, mybutton = null) -> String:
	
	var desc = "IF A SINGLE CARD TRIGGERED 3 TIMES IN THE SAME DAY, TOTAL ASSETS +5%"
	
	return mainscreen.format_text(desc)
		
		




func signal_passive_2005(mainscreen:main, mybutton = null):
	mainscreen.connect("bird_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2005(mainscreen:main, mybutton = null):
	mainscreen.disconnect("bird_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2005(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and randi_range(1,2) == 1:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2005(mainscreen:main, mybutton = null):
	
	mainscreen.tokens += 1
	mainscreen.format_new_log("TRIGGERED 'CROWLIKE'!")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2005(mainscreen:main, mybutton = null) -> String:
	
	var desc = "50% CHANCE TO GAIN A TOKEN WHEN A BIRD CARD TRIGGERS."
	
	return mainscreen.format_text(desc)	
	
	
	
func signal_passive_2006(mainscreen:main, mybutton = null):
	mainscreen.connect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.connect("bear_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2006(mainscreen:main, mybutton = null):
	mainscreen.disconnect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("bear_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2006(mainscreen:main, mybutton = null):

	
	if mybutton.temp_disabled == false and randi_range(1,5) == 1:# and (mainscreen.full_deck.size() - disabled) >= 10:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2006(mainscreen:main, mybutton = null):
	
	var target = mainscreen.current_queue_skill
	
	if target.remove_queued == false:
		mainscreen.full_deck.erase(str(target.mydictkey))
		target.remove_queued = true
	
	mainscreen.format_new_log("TRIGGERED 'POACHER'!")
	mybutton.queued_trigger = false
	
	
func setup_desc_2006(mainscreen:main, mybutton = null) -> String:
	
	var desc = "UNCOMMON\n\n20% CHANCE FOR BULL AND BEAR TYPE CARDS TO BE REMOVED UPON TRIGGERING."
	
	return mainscreen.format_text(desc)	
	
	
	
func signal_passive_2007(mainscreen:main, mybutton = null):
	mainscreen.connect("rise_over_5p" , mybutton.reserve_passive)

func disconnect_passive_2007(mainscreen:main, mybutton = null):
	mainscreen.disconnect("rise_over_5p" , mybutton.reserve_passive)


func reserve_passive_2007(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mainscreen.share_stack >= 1:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2007(mainscreen:main, mybutton = null):
	
	#SAVE TOTAL ASSETS TO USE FOR UPDATING AVG PRICE
	mainscreen.share_stack * mainscreen.buy_price
	var total = mainscreen.total_assets + (mainscreen.current_price*1)
	
	#BUY SHARES
	mainscreen.share_stack += 1
	mainscreen.balance -= mainscreen.current_price
	
	#UPDATE AVG PRICE
	mainscreen.buy_price = total / mainscreen.share_stack
	
	
	mainscreen.newday_animation.play("NewPhase")
	
	
	mainscreen.format_new_log("TRIGGERED 'FOMO'!")
	mybutton.queued_trigger = false
	
	
func setup_desc_2007(mainscreen:main, mybutton = null) -> String:
	
	var desc = "UNCOMMON\n\nIF PRICE RISES +5% OR MORE IN A SINGLE TICK, BUY +1 SHARE, EVEN IF BALANCE IS INSUFFICIENT"
	
	return mainscreen.format_text(desc)	
	
			
	
	
func signal_passive_2008(mainscreen:main, mybutton = null):
	mainscreen.negative_buy_limit += 1000

func disconnect_passive_2008(mainscreen:main, mybutton = null):
	mainscreen.negative_buy_limit -= 1000


func reserve_passive_2008(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2008(mainscreen:main, mybutton = null):
	
	mainscreen.format_new_log("TRIGGERED 'RISK TAKER'!")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2008(mainscreen:main, mybutton = null) -> String:
	
	var desc = "UNCOMMON\n\nBALANCE CAN GO EXTRA $1000 NEGATIVE WHEN BUYING SHARES"
	
	return mainscreen.format_text(desc)
		
	
	
	
func signal_passive_2009(mainscreen:main, mybutton = null):
	mainscreen.connect("retriggered_5_times" , mybutton.reserve_passive)

func disconnect_passive_2009(mainscreen:main, mybutton = null):
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)


func reserve_passive_2009(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	


func passive_item_2009(mainscreen:main, mybutton = null):
	
	var target
	
	var n = 0
	var has_other_passives = false
	for x in mainscreen.all_passive_indexes.size():
		if mainscreen.all_passive_indexes[n] != 2009 and mainscreen.all_passive_indexes[n] < 10000:
			has_other_passives = true
		n += 1
		
	if has_other_passives == true:
		target = mainscreen.all_passive_indexes.pick_random()
		while target == 2009 or target >= 10000:
			target = mainscreen.all_passive_indexes.pick_random()
	
	else:
		target = 2009
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	for x in 3:
		mainscreen.add_new_passive_button(target, true)
			

	mainscreen.format_new_log("TRIGGERED 'ONE TRICK PONY'!")
	mybutton.queued_trigger = false
	
	
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	mybutton.to_be_deleted = true
	
func setup_desc_2009(mainscreen:main, mybutton = null) -> String:
	
	var desc = "RARE\n\nIF A CARD TRIGGERS MORE THAN 5 TIMES IN A SINGLE DAY, REMOVE THIS PERK AND ADD THREE COPIES OF ANOTHER RANDOM PERK."
	
	return mainscreen.format_text(desc)	
		
	
	
	
	
	
func signal_passive_2010(mainscreen:main, mybutton = null):
	mainscreen.connect("price_dropped" , mybutton.reserve_passive)

func disconnect_passive_2010(mainscreen:main, mybutton = null):
	mainscreen.disconnect("price_dropped" , mybutton.reserve_passive)


func reserve_passive_2010(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	


func passive_item_2010(mainscreen:main, mybutton = null):
	
	mybutton.stack += 1
	
	if mybutton.stack == 50:
		if mainscreen.tokens <= 50:
			mainscreen.tokens *= 2
		else:
			mainscreen.tokens += 50
			
		mainscreen.skill_sel_audio.play()
		mainscreen.disconnect("price_dropped" , mybutton.reserve_passive)
		mybutton.to_be_deleted = true
		mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
		
		
	mybutton.queued_trigger = false
	
	
	
	
func setup_desc_2010(mainscreen:main, mybutton = null) -> String:
	
	var desc = "RARE\n\nGAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)"
	
	if mybutton is MyPassiveButton:
		desc = "RARE\n\nGAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)\n\n(CURRENT STACK IS " + str(mybutton.stack) + ")"
	
	return mainscreen.format_text(desc)	
	

	
#
##NULL SLOT FOR WHEN NO ITEMS ARE POSSIBLE TO APPEAR IN SHOP
#func signal_passive_10000(mainscreen:main, mybutton = null):
#	pass
#
#func disconnect_passive_10000(mainscreen:main, mybutton = null):
#	pass
#
#func passive_item_10000(mainscreen:main, mybutton = null):
#	pass
#
#func setup_desc_10000(mainscreen:main, mybutton = null) -> String:
#	var desc = "+5% [color=Royalblue]PRICE[/color] EVERY TIME A COMMAND IS PLAYED"
#
#	return "null"	
#



func signal_passive_10001(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.short_sell_is += 1
	
	mainscreen.short_sell_lev += 1
	
func disconnect_passive_10001(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.short_sell_is -= 1
	
	mainscreen.short_sell_lev -= 1
		
func passive_item_10001(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
	mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10001(mainscreen:main, mybutton = null) -> String:
	
	var desc = "SWITCH TO SHORT SELLING.\n\nYOU WILL NOW BENEFIT WHEN THE PRICE FALLS, AND BE PUNISHED WHEN THE PRICE RISES.\n\n(EFFECT REMOVED IN 5 DAYS)"
	
	if mybutton != null:
		desc = "SWITCH TO SHORT SELLING.\n\nYOU WILL NOW BENEFIT WHEN THE PRICE FALLS, AND BE PUNISHED WHEN THE PRICE RISES.\n\n(EFFECT REMOVED IN " + str(mybutton.stack) + " DAYS)"
	
	return mainscreen.format_text(desc)
		
	



	
func signal_passive_10002(mainscreen:main, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
func disconnect_passive_10002(mainscreen:main, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10002(mainscreen:main, mybutton = null):
	
	
	if mainscreen.current_queue_skill != null:
		if mainscreen.tokens >= 5:
			mainscreen.tokens -= 5
		else:
			mainscreen.tokens = 0
			
		mainscreen.format_new_log("TRIGGERED 'UNUSUAL ACTIVITY'!")
		mybutton.applied_nodes += [mainscreen.current_queue_skill]
		
	else:
		mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true

	mybutton.queued_trigger = false
	
	
func setup_desc_10002(mainscreen:main, mybutton = null) -> String:
	
	var desc = "-5 TOKENS EVERYTIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN 5 DAYS)"
	
	if mybutton != null:
		desc = "-5 TOKENS EVERYTIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN " + str(mybutton.stack) + " DAYS)"
	return mainscreen.format_text(desc)	
	




func signal_passive_10003(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
func disconnect_passive_10003(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10003(mainscreen:main, mybutton = null):
	
	
	if mainscreen.queued_skills.get_child(0).myindex == null:
		
		for x in 3:
			var newdictkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(newdictkey)):
				newdictkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(newdictkey)]= {
				"index": 1000,
				"stack": 0,
				"tags" : {},
				"level": 0
			}
			
			mainscreen.current_remaining_deck[str(newdictkey)]= {
				"index": 1000,
				"stack": 0,
				"tags" : {},
				"level": 0
			}
			
		
	else:
		mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true

	mybutton.queued_trigger = false
	
	
func setup_desc_10003(mainscreen:main, mybutton = null) -> String:
	
	var desc = "3 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING\n\n(EFFECT REMOVED IN 5 DAYS)"
	
	if mybutton != null:
		desc = "3 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING\n\n(EFFECT REMOVED IN " + str(mybutton.stack) + " DAYS)"
	return mainscreen.format_text(desc)	
	




func signal_passive_10004(mainscreen:main, mybutton = null):
	mainscreen.connect("change_over_10p" , mybutton.reserve_passive)
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
func disconnect_passive_10004(mainscreen:main, mybutton = null):
	mainscreen.disconnect("change_over_10p" , mybutton.reserve_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10004(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10004(mainscreen:main, mybutton = null):
	
	
	if mainscreen.current_queue_skill != null:
		
		if mainscreen.changeamount > 0:
			mainscreen.new_stock.base_volatility = -0.05
		else:
			mainscreen.new_stock.base_volatility = 0.05
		
		mainscreen.new_stock.check_data(1, 9)
		#mainscreen.queued_tick += 1
		
		mainscreen.new_day()
		mainscreen.format_new_log("TRIGGERED 'CORRECTIONS'!")
		
		
		
	else:
		mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true

	mybutton.queued_trigger = false
	
	
func setup_desc_10004(mainscreen:main, mybutton = null) -> String:
	
	var desc = "WHEN PRICE CHANGES FOR MORE THAN 10%, MODIFY PRICE BY 5% IN THE OPPOSITE DIRECTION.\n\n(EFFECT REMOVED IN 5 DAYS)"
	
	if mybutton != null:
		desc = "WHEN PRICE CHANGES FOR MORE THAN 10%, MODIFY PRICE BY 5% IN THE OPPOSITE DIRECTION.\n\n(EFFECT REMOVED IN " + str(mybutton.stack) + " DAYS)"
	return mainscreen.format_text(desc)	
	






func signal_passive_10005(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	

	
	if mainscreen.min_cards_for_combo >= 1:
		mainscreen.min_cards_for_combo -= 1
	
func disconnect_passive_10005(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.min_cards_for_combo += 1
		
func passive_item_10005(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
	mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10005(mainscreen:main, mybutton = null) -> String:
	
	var desc = "CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED IN 5 DAYS)"
	
	if mybutton != null:
		desc = "CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED IN " + str(mybutton.stack) + " DAYS)"
	
	return mainscreen.format_text(desc)
		
	

