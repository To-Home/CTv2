extends Node

class_name itemdic

var norm_pool : Array = ["101", "102", "103","111", "112", "113"]
var rare_pool : Array = ["105","121", "122"]
var norm_items : Dictionary = {
	"0": {
		"name" : "EMPTY",
		"thumbnail" : load("res://Graphics/UI/skills/hourglass1.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :1,
		"id" : 0
	},	
		
	"11" : {
		"name" : "SELL",
		"thumbnail" : load("res://Graphics/UI/shop/shop13.png"),
		"desc" : "INCREASE SHARE BY 1",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -3,
		"id": 999999999999,
		"brand": "null"
	},
	
	"12" : {
		"name" : "BET",
		"thumbnail" : load("res://Graphics/UI/shop/shop5.png"),
		"desc" : "INCREASE LEVERAGE BY x1.2",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -1
	},
	"13" : {
		"name" : "VALUES",
		"thumbnail" : load("res://Graphics/UI/shop/Skillicon1_07.png"),
		"desc" : "PRICE UP",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 3,
		"cost_dir" : 9,
		"modify" : 4,
		"id": 999999999999,
		"brand": "null"
	},
	"14" : {
		"name" : "BLOCK SALE",
		"thumbnail" : load("res://Graphics/UI/shop/shop1.png"),
		"desc" : "SELL 3 SHARES",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -10
	},
	"15" : {
		"name" : "BIG BET",
		"thumbnail" : load("res://Graphics/UI/shop/shop10.png"),
		"desc" : "LEV +50%",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -10
	},
	"16" : {
		"name" : "CONTEMPLATE",
		"thumbnail" : load("res://Graphics/UI/skills/excite+.png"),
		"desc" : "REROLL HAND",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -2
	},
	"17" : {
		"name" : "PASS TIME",
		"thumbnail" : load("res://Graphics/UI/skills/excite+.png"),
		"desc" : "REROLL 2 HAND",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : 2
	},
	
	"18" : {
		"name" : "CLEARANCE",
		"thumbnail" : load("res://Graphics/UI/shop/shop8.png"),
		"desc" : "+1 SHARE FOR EACH CARD IN DISCARD PILE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -6
	},

	"19" : {
		"name" : "BUY THE DIP",
		"thumbnail" : load("res://Graphics/UI/shop/shop4.png"),
		"desc" : "+SHARES, MORE WHEN PRICE IS LOW",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 2,
		"cost_dir" : 9,
		"modify" : 2
	},	

	"20" : {
		"name" : "T/P ORDER",
		"thumbnail" : load("res://Graphics/UI/shop/shop12.png"),
		"desc" : "+5 SHARES",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 3,
		"cost_dir" : 9,
		"modify" : -1
	},		

	"21" : {
		"name" : "SCOUT",
		"thumbnail" : load("res://Graphics/UI/shop/shop12.png"),
		"desc" : "+1 SHARE, -10% LEV",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 0,
		"cost_dir" : 9,
		"modify" : 0
	},		

	"22" : {
		"name" : "MISINFORM",
		"thumbnail" : load("res://Graphics/UI/shop/shop12.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 0,
		"modify" :0
	},	
	
	"100" : {
		"name" : "0: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull0.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :0,
		"id" : 0,
		"brand": "BULL"
	},	
	
	"101" : {
		"name" : "1: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull1.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :1,
		"id" : 1,
		"brand": "BULL"
	},	
	
	"102" : {
		"name" : "2: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull2.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :2,
		"id" : 2,
		"brand": "BULL"
	},	
	
	"103" : {
		"name" : "3: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull3.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :3,
		"id" : 3,
		"brand": "BULL"
	},	
	"104" : {
		"name" : "4: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull4.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :4,
		"id" : 4,
		"brand": "BULL"
	},	
	
	"105" : {
		"name" : "5: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull5.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :5,
		"id" : 5,
		"brand": "BULL"
	},	
	
	"106" : {
		"name" : "6: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull6.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :6,
		"id" : 6,
		"brand": "BULL"
	},	
	
	"107" : {
		"name" : "7: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull7.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :7,
		"id" : 7,
		"brand": "BULL"
	},	
	
	"108" : {
		"name" : "8: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull8.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :8,
		"id" : 8,
		"brand": "BULL"
	},	
	
	"109" : {
		"name" : "9: BULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull9.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :8,
		"id" : 9,
		"brand": "BULL"
	},	
	
	
	"110" : {
		"name" : "0: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear0.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :0,
		"id" : 0,
		"brand": "BEAR"
	},	
	
	"111" : {
		"name" : "1: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear1.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-1,
		"id" : 1,
		"brand": "BEAR"
	},	
	
	"112" : {
		"name" : "2: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear2.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-2,
		"id" : 2,
		"brand": "BEAR"
	},	
	
	"113" : {
		"name" : "3: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear3.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-3,
		"id" : 3,
		"brand": "BEAR"
	},	
	"114" : {
		"name" : "4: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear4.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-4,
		"id" : 4,
		"brand": "BEAR"
	},	
	"115" : {
		"name" : "5: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear5.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-5,
		"id" : 5,
		"brand": "BEAR"
	},	
	
	"116" : {
		"name" : "6: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear6.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-6,
		"id" : 6,
		"brand": "BEAR"
	},	
	
	"117" : {
		"name" : "7: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear7.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-7,
		"id" : 7,
		"brand": "BEAR"
	},	
	
	"118" : {
		"name" : "8: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear8.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-8,
		"id" : 8,
		"brand": "BEAR"
	},	
	
	"119" : {
		"name" : "9: BEAR",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear9.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-9,
		"id" : 9,
		"brand": "BEAR"
	},	
	
	"121" : {
		"name" : "REPEATER",
		"thumbnail" : load("res://Graphics/UI/shop/shop13.png"),
		"desc" : "REPEAT ALL PREVIOUS CARDS PLAYED",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :0,
		"id" : 121
	},	
	
	"122" : {
		"name" : "20: ADAPTIVE",
		"thumbnail" : load("res://Graphics/UI/assets/asset2.png"),
		"desc" : "ADAPTIVE BIG CHANGE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :20,
		"id" : 20
	},	
	
	"1001" : {
		"name" : "PANIC SELL",
		"thumbnail" : load("res://Graphics/UI/shop/shop13.png"),
		"desc" : "SELL LOT",
		"price" : 3,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 3,
		"cost_dir" : 9,
		"modify" : -10
	},	
	
	"1002" : {
		"name" : "MOMENTUM",
		"thumbnail" : load("res://Graphics/UI/shop/shop14.png"),
		"desc" : "CONSECUTIVE USE MORE EFFECTIVE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : 5
	},	
	
	"1003" : {
		"name" : "EXCHANGE",
		"thumbnail" : load("res://Graphics/UI/shop/shop15.png"),
		"desc" : "GAIN SHARE FOR EVERY 5 GOLD. LOSE 1 GOLD",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :1
	},	
	
	"1004" : {
		"name" : "WASH TRADE",
		"thumbnail" : load("res://Graphics/UI/shop/shop16.png"),
		"desc" : "GAIN SHARES FOR EVERY OTHER WASH TRADE COMMAND IN DECK",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -5
	},	
	
	"1005" : {
		"name" : "COMPOUND",
		"thumbnail" : load("res://Graphics/UI/skills/risk1.png"),
		"desc" : "INCREASE LEVERAGE FOR EVERY TIME THIS CARD HAS BEEN PLAYED.",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" : -1
	},	

}


func setup_desc_0(mainscreen:main, mybutton = null) -> String:
	var desc = "THERE USED TO BE A CARD HERE..."
	
	return mainscreen.format_text(desc)
func active_item_11(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.03
	mainscreen.share_stack += 1
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(11)]["cost"], ItemDic.norm_items[str(11)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(11)]["cost"])
	
	print("active 11")
	mainscreen.skill_used(mybutton)

func setup_desc_11(mainscreen:main, mybutton = null) -> String:
	
	
	var desc = "+1 SHARE"
	
	
	return mainscreen.format_text(desc)

func active_item_12(mainscreen:main, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -0.01
	mainscreen.lev_stack *= 1.2
	
	
	mainscreen.sell_stock(mainscreen.new_stock, 1)
	print("active 12")
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(12)]["cost"], ItemDic.norm_items[str(12)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(12)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_12(mainscreen:main, mybutton = null) -> String:
	var desc = "1.2x LEVERAGE RATIO"
	
	return mainscreen.format_text(desc)


func active_item_13(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.05
	
	mainscreen.last_used_skill = mybutton.myindex
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(13)]["cost"], ItemDic.norm_items[str(13)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(13)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_13(mainscreen:main, mybutton = null) -> String:
	var desc = "+4% PRICE FOR EACH TICK THIS COMMAND CONSUMES"
	
	return mainscreen.format_text(desc)
	

func active_item_14(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	mainscreen.share_stack += 3
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(14)]["cost"], ItemDic.norm_items[str(14)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(14)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_14(mainscreen:main, mybutton = null) -> String:
	var desc = "+3 SHARES"
	
	return mainscreen.format_text(desc)



func active_item_15(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	mainscreen.lev_stack *= 1.5
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(15)]["cost"], ItemDic.norm_items[str(15)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(15)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_15(mainscreen:main, mybutton = null) -> String:
	var desc = "1.5x LEVERAGE RATIO"
	
	return mainscreen.format_text(desc)



func active_item_16(mainscreen:main, mybutton = null):
	mainscreen.last_used_skill = mybutton.myindex
	
	mainscreen.new_stock.base_volatility = -0.04
	var buttonindex = mybutton.get_index()
	mainscreen.reroll_hand(4, buttonindex)
	
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(16)]["cost"], ItemDic.norm_items[str(16)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(16)]["cost"])
	
	mainscreen.skill_used(mybutton, false)

func setup_desc_16(mainscreen:main, mybutton = null) -> String:
	var desc = "REPLACE ALL COMMANDS IN HAND"
	
	return mainscreen.format_text(desc)


func active_item_17(mainscreen:main, mybutton = null):
	mainscreen.last_used_skill = mybutton.myindex
	
	
	mainscreen.new_stock.base_volatility = 0.02
	var buttonindex = mybutton.get_index()
	mainscreen.reroll_hand(2, buttonindex)
	
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(17)]["cost"], ItemDic.norm_items[str(17)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(17)]["cost"])
	
	mainscreen.skill_used(mybutton, false)

func setup_desc_17(mainscreen:main, mybutton = null) -> String:
	var desc = "REPLACE FIRST 2 COMMANDS IN HAND"
	
	return mainscreen.format_text(desc)
	

func active_item_18(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.06
	mainscreen.share_stack += mainscreen.current_trash_deck.size()
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(18)]["cost"], ItemDic.norm_items[str(18)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(18)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_18(mainscreen:main, mybutton = null) -> String:
	var desc = "GAIN SHARES EQUAL TO THE NUMBER OF DISCARDED COMMANDS\n\n(CURRENTLY +" + str(mainscreen.current_trash_deck.size()) + ")"
	
	return mainscreen.format_text(desc)
	

func active_item_19(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.02
	
	if mainscreen.current_price > 75:
		mainscreen.share_stack += 1
	elif mainscreen.current_price > 50:
		mainscreen.share_stack += 5
	else:
		mainscreen.share_stack += 10
		
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(19)]["cost"], ItemDic.norm_items[str(19)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(19)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_19(mainscreen:main, mybutton = null) -> String:
	var desc = "+1 SHARE \n\nIF PRICE IS UNDER $75,\n+5 SHARES \n\nIF PRICE IS UNDER $50,\n+10 SHARES"
	
	return mainscreen.format_text(desc)


func active_item_20(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.01
	
	mainscreen.share_stack += 5
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(20)]["cost"], ItemDic.norm_items[str(20)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(20)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_20(mainscreen:main, mybutton = null) -> String:
	var desc = "+5 SHARES"
	
	return mainscreen.format_text(desc)
	


func active_item_21(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.00
	
	mainscreen.share_stack += 1
	mainscreen.lev_stack *= 0.9
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(21)]["cost"], ItemDic.norm_items[str(21)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(21)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_21(mainscreen:main, mybutton = null) -> String:
	var desc = "+1 SHARE \n0.9x LEVERAGE RATIO"
	
	return mainscreen.format_text(desc)
	
	
	
func active_item_22(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.05
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(22)]["cost"], ItemDic.norm_items[str(22)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(22)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_22(mainscreen:main, mybutton = null) -> String:
	var desc = "MODIFY PRICE BY A RANDOM AMOUNT"
	
	return mainscreen.format_text(desc)
	


func active_item_100(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	



func setup_desc_100(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (0.0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	
	modif_final = snappedf(modif_final, 0.01)

	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_101(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(101)]["cost"], ItemDic.norm_items[str(101)]["cost_dir"])
	



func setup_desc_101(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_102(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(102)]["cost"], ItemDic.norm_items[str(102)]["cost_dir"])

	

func setup_desc_102(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	
func active_item_103(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(103)]["cost"], ItemDic.norm_items[str(103)]["cost_dir"])


func setup_desc_103(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_104(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(104)]["cost"], ItemDic.norm_items[str(104)]["cost_dir"])


func setup_desc_104(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	
func active_item_105(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	print("105 ADD: ", (0.05 + (mybutton.price_modifier_add/100)))
	print("105 MULT: ", mybutton.price_modifier_mult)
	print("105 VOL: ", mainscreen.new_stock.base_volatility)
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(105)]["cost"], ItemDic.norm_items[str(105)]["cost_dir"])


func setup_desc_105(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	


func active_item_106(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(106)]["cost"], ItemDic.norm_items[str(106)]["cost_dir"])
	



func setup_desc_106(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)



func active_item_107(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(107)]["cost"], ItemDic.norm_items[str(107)]["cost_dir"])
	



func setup_desc_107(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)



func active_item_108(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(108)]["cost"], ItemDic.norm_items[str(108)]["cost_dir"])
	



func setup_desc_108(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	


func active_item_109(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(109)]["cost"], ItemDic.norm_items[str(109)]["cost_dir"])
	



func setup_desc_109(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE +" + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)


func active_item_110(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(110)]["cost"], ItemDic.norm_items[str(110)]["cost_dir"])
	
func setup_desc_110(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (0.0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	
	
func active_item_111(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(111)]["cost"], ItemDic.norm_items[str(111)]["cost_dir"])
	
func setup_desc_111(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_112(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(112)]["cost"], ItemDic.norm_items[str(112)]["cost_dir"])


func setup_desc_112(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	
func active_item_113(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(113)]["cost"], ItemDic.norm_items[str(113)]["cost_dir"])


func setup_desc_113(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_114(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(114)]["cost"], ItemDic.norm_items[str(114)]["cost_dir"])


func setup_desc_114(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
func active_item_115(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(115)]["cost"], ItemDic.norm_items[str(115)]["cost_dir"])


func setup_desc_115(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)


func active_item_116(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(116)]["cost"], ItemDic.norm_items[str(116)]["cost_dir"])
	
func setup_desc_116(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)

func active_item_117(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(117)]["cost"], ItemDic.norm_items[str(117)]["cost_dir"])
	
func setup_desc_117(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)


func active_item_118(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(118)]["cost"], ItemDic.norm_items[str(118)]["cost_dir"])
	
func setup_desc_118(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)


func active_item_119(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility =(-0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(119)]["cost"], ItemDic.norm_items[str(119)]["cost_dir"])
	
func setup_desc_119(mainscreen:main, mybutton = null) -> String:
	var modif_final : float = (-9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
	modif_final = snappedf(modif_final, 0.01)
	var desc = "PRICE " + str(modif_final) + "%"
	
	return mainscreen.format_text(desc)
	
	
		
	
func active_item_121(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(121)]["cost"], ItemDic.norm_items[str(121)]["cost_dir"])

	if mybutton.skill_triggered == false:
		mainscreen.current_queue_skill = mainscreen.queued_skills.get_child(0)
		mainscreen.queued_tick += mainscreen.queued_skills.get_child_count()
		
		var tickstoadd = 0
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			var target : MySkillButton = mainscreen.queued_skills.get_child(n)
			tickstoadd += ItemDic.norm_items[str(target.myindex)]["cost"]
			n += 1
		
		mainscreen.queued_tick = tickstoadd
		
		
		n = 0
		for x in mainscreen.queued_skills.get_child_count():
			mainscreen.queued_skills.get_child(n).has_repeated = false
			n+= 1
		
		mybutton.skill_triggered = true
		
		
func setup_desc_121(mainscreen:main, mybutton = null) -> String:
	var desc = "REPEATS ALL PREVIOUS COMMANDS"
	
	return mainscreen.format_text(desc)


func active_item_122(mainscreen:main, mybutton = null):
	if mainscreen.phase_is_buy == true:
		mainscreen.new_stock.base_volatility = -0.2
	else:
		mainscreen.new_stock.base_volatility = 0.2
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(122)]["cost"], ItemDic.norm_items[str(112)]["cost_dir"])


func setup_desc_122(mainscreen:main, mybutton = null) -> String:
	var desc = "+20% PRICE WHEN SELLING, -20% PRICE WHEN BUYING"
	
	return mainscreen.format_text(desc)


func active_item_1001(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	
	mainscreen.share_stack += 30
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(1001)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_1001(mainscreen:main, mybutton = null) -> String:
	var desc = "+30 SHARES"
	
	return mainscreen.format_text(desc)
	





func active_item_1002(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.05

	if mainscreen.last_used_skill == 1002:
		mainscreen.new_stock.base_volatility = 0.2
	
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(1002)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_1002(mainscreen:main, mybutton = null) -> String:
	var x
	if mainscreen.last_used_skill == 1002:
		x = "(CURRENTLY ACTIVE)"
	else:
		x = "(CURRENTLY INACTIVE)"
	
	var desc = "+5% PRICE\n\nIF THIS COMMAND IS USED CONSECUTIVELY, +20% PRICE\n\n" + x
	
	return mainscreen.format_text(desc)



func active_item_1003(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.01

	mainscreen.share_stack += floori(mainscreen.tokens/3)
	
	#mainscreen.tokens -= 1
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1003)]["cost"], ItemDic.norm_items[str(1003)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(1003)]["cost"])
	
	mainscreen.skill_used(mybutton)


func setup_desc_1003(mainscreen:main, mybutton = null) -> String:
		
	var desc = "+1 SHARE FOR EVERY 3 GOLD OWNED\n\n(CURRENTLY +" + str(floori(mainscreen.tokens/3)) + ")"
	
	return mainscreen.format_text(desc)


func active_item_1004(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.05
	
	var counter = 0
	var repeater = 0
	for x in mainscreen.full_deck.keys().size():
		var key = mainscreen.full_deck.keys()[repeater]
		if mainscreen.full_deck[key]["index"] == 1004:
			counter += 1
			
		repeater += 1
		
	mainscreen.share_stack += counter * 2
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(1004)]["cost"])
	
	mainscreen.skill_used(mybutton)


func setup_desc_1004(mainscreen:main, mybutton = null) -> String:
	
	var counter = 0
	var repeater = 0
	for x in mainscreen.full_deck.keys().size():
		var key = mainscreen.full_deck.keys()[repeater]
		if mainscreen.full_deck[key]["index"] == 1004:
			counter += 1
			
		repeater += 1
		
	var desc = "+2 SHARES FOR EVERY OTHER 'WASH TRADE' COMMANDS IN DECK\n\n(CURRENTLY +" + str(counter*2) + ")"
	
	return mainscreen.format_text(desc)



func active_item_1005(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.01
	
	
	mainscreen.lev_stack *= 1.0 + (mybutton.stack/20)
	mybutton.stack += 1
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(1005)]["cost"])
	
	mainscreen.skill_used(mybutton)


func setup_desc_1005(mainscreen:main, mybutton = null) -> String:
	var amount
	if mybutton is MySkillButton:
		amount = (mybutton.stack * 5)
	else:
		amount = 0
			
	var desc = "+5% LEVERAGE RATIO FOR EVERY TIME THIS COMMAND HAS BEEN USED THIS GAME\n\n(CURRENTLY +" + str(amount) + "%)"
	
	return mainscreen.format_text(desc)
