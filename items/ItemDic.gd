extends Node

class_name itemdic

var norm_pool : Array = ["101", "102", "103","104", "111", "112", "113"]
var rare_pool : Array = ["105","121", "122"]

var norm_posi_pool : Array = ["103","1001","1002","1003","1004","1005","1008","1011"]
#var norm_posi_pool : Array = ["1011","1012","1013","1014","1015","1016","1017","1018","1019","1020","1021","1022","1006"]
var rare_posi_pool : Array = ["1006","1007","1014","1015"]
var legend_posi_pool : Array = ["1010","1019","1021","1022"]
var norm_nega_pool : Array = ["113","2001","2002","2003","2004","2005","2011"]
#var norm_nega_pool : Array = ["2011","2012","2013","2014","2015","2016","2017","2018","2019","2020","2021","2022","2009"]
var rare_nega_pool : Array = ["2007","2008","2014","2016","2018"]
var legend_nega_pool : Array = ["2009","2010","2019","2021",]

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
		"id": [999999999999],
		"brand": ["null"]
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
		"name" : tr("BULL: 0"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull00.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"101" : {
		"name" : tr("BULL: I"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull01.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"102" : {
		"name" : tr("BULL: II"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull02.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"103" : {
		"name" : tr("BULL: III"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull03.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	"104" : {
		"name" : tr("BULL: IV"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull04.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"105" : {
		"name" : tr("BULL: V"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull05.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"106" : {
		"name" : tr("BULL: VI"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull06.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"107" : {
		"name" : tr("BULL: VII"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull07.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"108" : {
		"name" : tr("BULL: VIII"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull08.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"109" : {
		"name" : tr("BULL: IX"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull09.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	
	"110" : {
		"name" : tr("BEAR: 0"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear00.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"111" : {
		"name" : tr("BEAR: I"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear01.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"112" : {
		"name" : tr("BEAR: II"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear02.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"113" : {
		"name" : tr("BEAR: III"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear03.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	"114" : {
		"name" : tr("BEAR: IV"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear04.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	"115" : {
		"name" : tr("BEAR: V"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear05.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"116" : {
		"name" : tr("BEAR: VI"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear06.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"117" : {
		"name" : tr("BEAR: VII"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear07.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"118" : {
		"name" : tr("BEAR: VIII"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear08.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"119" : {
		"name" : tr("BEAR: IX"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear09.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"121" : {
		"name" : tr("REPEATER"),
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
		"id" : [121],
		"brand": [tr("REPEATER")],
		"start_stack": 0
	},	
	
	"122" : {
		"name" : tr("20: ADAPTIVE"),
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
		"id" : 20,
		"start_stack": 0
	},	
	
	
	"1000" : {
		"name" : tr("NULL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/null2.png"),
		"desc" : "placeholder, when not enough cards in deck",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :0,
		"id" : [99999],
		"brand": [tr("NULL")],
		"start_stack": 0
	},		
	
	
	"1001" : {
		"name" : tr("EARLY BIRD"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/earlybird2.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},		
	
	"1002" : {
		"name" : tr("DOVE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/dove2.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},		
	
	"1003" : {
		"name" : tr("THE EXPERT"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/retail_investor.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},		
	
	"1004" : {
		"name" : tr("DEMAND SHOCK"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/dshock.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 3
	},	
	
	"1005" : {
		"name" : tr("CALF"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/calf.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},			
	
	"1006" : {
		"name" : tr("THE WHALE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/whale.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"1007" : {
		"name" : tr("THE FLOCK"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/flock.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},	
	"1008" : {
		"name" : tr("BEARTRAP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/beartrap.png"),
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
		"id" : [6],
		"brand": [tr("TRAP")],
		"start_stack": 0
	},	
	
	"1009" : {
		"name" : tr("COWBOY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/cowboy.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	"1010" : {
		"name" : tr("REPEATER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/repeat.png"),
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
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 0
	},	
	
	"1011" : {
		"name" : tr("CHAMP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/champ.png"),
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
		"id" : [8],
		"brand": [tr("MONKEY")],
		"start_stack": 0
	},	
	
	"1012" : {
		"name" : tr("OPTIMIST"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/optimist.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"1013" : {
		"name" : tr("Q/E"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/qe.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 0
	},	
	
	"1014" : {
		"name" : tr("BIRDMAN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/birdman.png"),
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
		"id" : [3,4],
		"brand": [tr("BIRD"), tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"1015" : {
		"name" : tr("THE TRIBE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/tribe.png"),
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
		"id" : [8],
		"brand": [tr("MONKEY")],
		"start_stack": 0
	},	
	
	"1016" : {
		"name" : tr("THE MINOTAUR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/minotaur.png"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"1017" : {
		"name" : tr("PHISHING"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/phishing.png"),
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
		"id" : [6],
		"brand": [tr("TRAP")],
		"start_stack": 0
	},	
	
	
	"1018" : {
		"name" : tr("GHOST TRADES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/ghost.png"),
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
		"id" : [],
		"brand": [tr("NONE")],
		"start_stack": 0
	},	
	
	"1019" : {
		"name" : tr("PANIC BUY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/panicbuy.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 0
	},	
	
	"1020" : {
		"name" : tr("THE ORACLE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/oracle.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"1021" : {
		"name" : tr("OVERCHARGE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/charger.png"),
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
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 5
	},	
	
	"1022" : {
		"name" : tr("SWAN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/swan.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},	
	
	"2001" : {
		"name" : tr("SLEEPING OWL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/sleeping_owl2.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},	
	
	"2002" : {
		"name" : tr("HAWK"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/hawk.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
	},	
	"2003" : {
		"name" : tr("BULLTRAP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bulltrap.png"),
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
		"id" : [6],
		"brand": [tr("TRAP")],
		"start_stack": 0
	},	
	"2004" : {
		"name" : tr("SUPPLY SHOCK"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/sshock.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 3
	},	
	
	"2005" : {
		"name" : tr("CUB"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/cub.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"2006" : {
		"name" : tr("BAGHOLDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bagholder.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"2007" : {
		"name" : tr("INFLATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/inflation.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 0
	},	
	
	"2008" : {
		"name" : tr("NEW NORMAL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/newnorm.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": -10
	},	
	"2009" : {
		"name" : tr("APES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/ape.png"),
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
		"id" : [4, 8],
		"brand": [tr("INVESTOR"), tr("MONKEY")],
		"start_stack": 0
	},	
	"2010" : {
		"name" : tr("RESET"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/reset.png"),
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
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 0
	},	
	
	"2011" : {
		"name" : tr("CHIMP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/chimp.png"),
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
		"id" : [8],
		"brand": [tr("MONKEY")],
		"start_stack": 0
	},	
	
	"2012" : {
		"name" : tr("PESSIMIST"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/pessimist.png"),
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
		"id" : [4],
		"brand": [tr("INVESTOR")],
		"start_stack": 0
	},	
	
	"2013" : {
		"name" : tr("Q/T"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/QT.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 0
	},	
	
	"2014" : {
		"name" : tr("TRADE GURU"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/guru.png"),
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
		"id" : [4,6],
		"brand": [tr("INVESTOR"),tr("TRAP")],
		"start_stack": 0
	},	
	
	"2015" : {
		"name" : tr("MOTHER BEAR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/motherbear.png"),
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
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},	
	
	"2016" : {
		"name" : tr("MONKEY BUSINESS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/monkeybusiness.png"),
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
		"id" : [8],
		"brand": [tr("MONKEY")],
		"start_stack": 0
	},	
	
	"2017" : {
		"name" : tr("SPAM CALLS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/spam.png"),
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
		"id" : [6],
		"brand": [tr("TRAP")],
		"start_stack": 0
	},	
	
	
	"2018" : {
		"name" : tr("CHAOS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/chaos.png"),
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
		"id" : [0,1,2,3,4,5,6,7,8],
		"brand": [tr("ALL")],
		"start_stack": 0
	},	
	
	"2019" : {
		"name" : tr("PANIC SELL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/panicsell.png"),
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
		"id" : [2],
		"brand": [tr("DISRUPTION")],
		"start_stack": 0
	},	
	
	"2020" : {
		"name" : tr("LEVEL UP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/levelup.png"),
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
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 5
	},	
	
	"2021" : {
		"name" : tr("THE MIRROR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/mirror.png"),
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
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 0
	},	
	
	"2022" : {
		"name" : tr("BLACK SWAN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/blackswan.png"),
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
		"id" : [3],
		"brand": [tr("BIRD")],
		"start_stack": 0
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
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_100(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+0% PRICE")
	if mybutton != null:
		var modif_final : float = (0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		desc = desc.replace("0", str(modif_final))
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
		
	return mainscreen.format_text(desc)

func on_visible_trigger_100(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_101(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_101(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+1% PRICE")
	if mybutton != null:
		var modif_final : float = (1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+1", str(modif_final))
		else:
			desc = desc.replace("1", str(modif_final))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)

func on_visible_trigger_101(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_102(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_102(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+2% PRICE")
	if mybutton != null:
		var modif_final : float = (2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+2", str(modif_final))
		else:
			desc = desc.replace("2", str(modif_final))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_102(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_103(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_103(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+3% PRICE")
	if mybutton != null:
		var modif_final : float = (3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+3", str(modif_final))
		else:
			desc = desc.replace("3", str(modif_final))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_103(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		
	
	#mybutton.show_effect()
	
func active_item_104(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_104(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+4% PRICE")
	if mybutton != null:
		var modif_final : float = (4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		
		if modif_final < 0:
			desc.replace("+4", str(modif_final))
		else:
			desc.replace("4", str(modif_final))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_104(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_105(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_105(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+5% PRICE")
	if mybutton != null:
		var modif_final : float = (5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		desc.replace("5", str(modif_final))
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_105(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_106(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_106(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+6% PRICE")
	if mybutton != null:
		var modif_final : float = (6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		if modif_final < 0:
			desc.replace("+6", str(modif_final))
		else:
			desc.replace("6", str(modif_final))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_106(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_107(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_107(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+7% PRICE")
	if mybutton != null:
		var modif_final : float = (7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		if modif_final < 0:
			desc.replace("+7", str(modif_final))
		else:
			desc.replace("7", str(modif_final))
			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_107(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_108(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_108(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+8% PRICE")
	if mybutton != null:
		var modif_final : float = (8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc.replace("+8", str(modif_final))
		else:
			desc.replace("8", str(modif_final))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
	
	
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_108(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_109(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_109(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+9% PRICE")
	if mybutton != null:
		var modif_final : float = (9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("+9", str(modif_final))
		else:
			desc.replace("9", str(modif_final))
#		desc = "+" + str(modif_final) + tr("% PRICE")

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_109(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_110(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_110(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-0% PRICE")
	if mybutton != null:
		var modif_final : float = (-0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-0", str(modif_final))
		else:
			desc.replace("-0", "+" + str(modif_final))
#		desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_110(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_111(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_111(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-1% PRICE")
	if mybutton != null:
		var modif_final : float = (-1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-1", str(modif_final))
		else:
			desc = desc.replace("-1", "+" + str(modif_final))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_111(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_112(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_112(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-2% PRICE")
	if mybutton != null:
		var modif_final : float = (-2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-2", str(modif_final))
		else:
			desc = desc.replace("-2", "+" + str(modif_final))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_112(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_113(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_113(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-3% PRICE")
	if mybutton != null:
		var modif_final : float = (-3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-3", str(modif_final))
		else:
			desc = desc.replace("-3", "+" + str(modif_final))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_113(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_114(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_114(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-4% PRICE")
	if mybutton != null:
		var modif_final : float = (-4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-4", str(modif_final))
		else:
			desc.replace("-4", "+" + str(modif_final))
		
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_114(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_115(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_115(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-5% PRICE")
	if mybutton != null:
		var modif_final : float = (-5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-5", str(modif_final))
		else:
			desc.replace("-5", "+" + str(modif_final))
		#desc = str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_115(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		
			
func active_item_116(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_116(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-6% PRICE")
	if mybutton != null:
		var modif_final : float = (-6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-6", str(modif_final))
		else:
			desc.replace("-6", "+" + str(modif_final))
		#desc = str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_116(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_117(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_117(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-7% PRICE")
	if mybutton != null:
		var modif_final : float = (-7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-7", str(modif_final))
		else:
			desc.replace("-7", "+" + str(modif_final))
		
		#desc = str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_117(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_118(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_118(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-8% PRICE")
	if mybutton != null:
		var modif_final : float = (-8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-8", str(modif_final))
		else:
			desc.replace("-8", "+" + str(modif_final))
		#desc = str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_118(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		
			
func active_item_119(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_119(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-9% PRICE")
	if mybutton != null:
		var modif_final : float = (-9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc.replace("-9", str(modif_final))
		else:
			desc.replace("-9", "+" + str(modif_final))
		#desc = str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_119(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1			
		
	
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
	var desc = "REPEATS ALL PREVIOUS CARDS"
	
	return mainscreen.format_text(desc)

func on_visible_trigger_121(mainscreen:main, mybutton:MySkillButton):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
			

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





func active_item_1000(mainscreen:main, mybutton = null):
	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1000(mainscreen:main, mybutton = null) -> String:
	var desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1000(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		
	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	
	mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
	
	


func active_item_1001(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.get_index() == 0:
			mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
	else:
		print("1001 TRIGGERING 10% - 3")
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1001(mainscreen:main, mybutton = null) -> String:
	
	var desc_text = tr("+10% PRICE IF QUEUED IN FIRST SLOT.\n\nOTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc_text)
	
func on_visible_trigger_1001(mainscreen:main, mybutton:MySkillButton):
	

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
func active_item_1002(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1002(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+5% PRICE")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+5", str(vol*100))
		else:
			desc = desc.replace("5", str(vol*100))

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1002(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
func active_item_1003(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1003(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+5% PRICE")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+5", str(vol*100))
		else:
			desc = desc.replace("5", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1003(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	


func active_item_1004(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1004(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+7% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGERS")
	
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+7", str(vol*100))
			desc = desc.replace("3", str(mybutton.stack))
		else:
			desc = desc.replace("7", str(vol*100))
			desc = desc.replace("3", str(mybutton.stack))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1004(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.stack > 0:
			mybutton.stack -= 1
			
		if mybutton.stack <= 0:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_1005(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(0):
					vol += 0.01
					
			n += 1
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1005(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +1% FOR EVERY BULL CARD QUEUED.")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(0):
					vol += 0.01
					
			n += 1
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+xxx", str(vol*100))
		else:
			desc = desc.replace("xxx", str(vol*100))

	else:
		desc = desc.replace("+xxx", str(1))

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1005(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1006(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var temp_stack:float = 0.0
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#				temp_stack += 1
#
#		if mainscreen.queued_skills.get_child_count() > index+1:	
#			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#				temp_stack += 1
#
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.id.has(4) and target.remove_queued == false:
					temp_stack += 1
					target.deactivate = true
			n += 1
				
		mainscreen.new_stock.base_volatility =((mybutton.stack+temp_stack)/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1006(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n+0% PRICE.\n\nDELETE ALL INVESTORS IN QUEUE.\nFOR EACH CARD DELETED THIS WAY, PERMANENTLY INCREASE THIS CARD'S EFFECT BY +1%.")
	
	if mybutton != null:
		var vol = ((mybutton.stack)/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+0", str(vol*100))
		else:
			desc = desc.replace("0", str(vol*100))
		

		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1006(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#					mainscreen.removed_card.emit()
#					#mainscreen.play_stop_audio.play()
#
#				mainscreen.queued_skills.get_child(index-1).remove_queued = true
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
#				mybutton.stack += 1
#
#
#		if mainscreen.queued_skills.get_child_count() > index+1:
#			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#					mainscreen.removed_card.emit()
#					#mainscreen.play_stop_audio.play()
#
#				mainscreen.queued_skills.get_child(index+1).remove_queued = true
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
#				mybutton.stack += 1
#
				
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.id.has(4) and target.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					target.remove_queued = true
					mainscreen.full_deck.erase(str(target.mydictkey))
				
					target.animation_player.play("inactive_bounce")
					mybutton.stack += 1
					
			n += 1
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1007(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var tempstack:float = 0.0
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
				tempstack += 1
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				tempstack += 1
		
		var finvol : float = floori((mybutton.stack+tempstack) / 5) * 10
		
		mainscreen.new_stock.base_volatility =(finvol/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1007(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n+xxx% PRICE.\n\nIF ADJACENT TO A BIRD, DELETE IT.\nFOR EVERY 5 CARDS DELETED THIS WAY, EFFECT INCREASES BY +10%")
	if mybutton != null:
		var finvol : float = floori(mybutton.stack / 5) * 10
		
		finvol = (finvol/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if finvol < 0:
			desc = desc.replace("+xxx", str(finvol*100))
		else:
			desc = desc.replace("xxx", str(finvol*100))
	else:
		desc = desc.replace("xxx", str(0))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
	
func on_visible_trigger_1007(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				mybutton.stack += 1
				
				
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				mybutton.stack += 1
				
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	

func active_item_1008(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(1) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(1) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1008(mainscreen:main, mybutton = null) -> String:
	var desc = tr("IF ADJACENT TO A BEAR, DELETE IT, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1008(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(1) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				if mybutton.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mybutton.remove_queued = true
				mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(1) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				
				
				if mybutton.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					
				mybutton.remove_queued = true
				mainscreen.full_deck.erase(str(mybutton.mydictkey))
				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1009(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(0):
#				if mainscreen.queued_skills.get_child(index-1).myindex < 109:
#					mainscreen.queued_skills.get_child(index-1).myindex += 1
#
#
#					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
#					var randomnewkey = randi_range(1,10000)
#
#					while mainscreen.full_deck.has(str(randomnewkey)):
#						randomnewkey = randi_range(1,10000)
#
#					mainscreen.full_deck[str(randomnewkey)] = {
#						"index": int(mainscreen.queued_skills.get_child(index-1).myindex),
#						"stack": mainscreen.queued_skills.get_child(index-1).stack,
#						"tags": {},
#						"level": mainscreen.queued_skills.get_child(index-1).level
#					}
#
#		if mainscreen.queued_skills.get_child_count() > index+1:
#			if mainscreen.queued_skills.get_child(index+1).id.has(0):
#				if mainscreen.queued_skills.get_child(index+1).myindex < 109:
#					mainscreen.queued_skills.get_child(index+1).myindex += 1
#
#
#					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
#					var randomnewkey = randi_range(1,10000)
#
#					while mainscreen.full_deck.has(str(randomnewkey)):
#						randomnewkey = randi_range(1,10000)
#
#					mainscreen.full_deck[str(randomnewkey)] = {
#						"index": int(mainscreen.queued_skills.get_child(index+1).myindex),
#						"stack": mainscreen.queued_skills.get_child(index+1).stack,
#						"tags": {},
#						"level": mainscreen.queued_skills.get_child(index+1).level,
#					}
				
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1009(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\nDOES NOT AFFECT THE PRICE.\n\nIF ADJACENT TO A NUMBERED BULL CARD, UPGRADE ITS EFFECT BY +1% (MAX 9)")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1009(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(0):
				if mainscreen.queued_skills.get_child(index+1).myindex < 109:
					mainscreen.queued_skills.get_child(index+1).myindex += 1
				
					
					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
					var randomnewkey = randi_range(1,10000)
					
					while mainscreen.full_deck.has(str(randomnewkey)):
						randomnewkey = randi_range(1,10000)
					
					mainscreen.full_deck[str(randomnewkey)] = {
						"index": int(mainscreen.queued_skills.get_child(index+1).myindex),
						"stack": mainscreen.queued_skills.get_child(index+1).stack,
						"tags": {},
						"level": mainscreen.queued_skills.get_child(index+1).level,
					}
					
					mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
					
				mainscreen.queued_skills.get_child(index+1).setup_button()
				#mainscreen.play_stop_audio.play()
		
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0):
				
				if mainscreen.queued_skills.get_child(index-1).myindex < 109:
					mainscreen.queued_skills.get_child(index-1).myindex += 1
					
					
					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
					var randomnewkey = randi_range(1,10000)
					
					while mainscreen.full_deck.has(str(randomnewkey)):
						randomnewkey = randi_range(1,10000)
					
					mainscreen.full_deck[str(randomnewkey)] = {
						"index": int(mainscreen.queued_skills.get_child(index-1).myindex),
						"stack": mainscreen.queued_skills.get_child(index-1).stack,
						"tags": {},
						"level": mainscreen.queued_skills.get_child(index-1).level
					}
				
					mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
					
				mainscreen.queued_skills.get_child(index-1).setup_button()
				#mainscreen.play_stop_audio.play()
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_1010(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.new_stock.base_volatility = 0
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(121)]["cost"], ItemDic.norm_items[str(121)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
				
		
func setup_desc_1010(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\nREPEATS ALL CARDS ON THE LEFT OF THIS CARD.\n80% CHANCE TO BE DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)

func on_visible_trigger_1010(mainscreen:main, mybutton:MySkillButton):
	if mybutton.skill_triggered == false and mybutton.remove_queued == false:
		mybutton.skill_triggered = true
		mainscreen.current_queue_skill = mainscreen.queued_skills.get_child(0)
		mainscreen.current_queue_skill.remaining_repeat_count += 1
		#mainscreen.queued_tick += mainscreen.queued_skills.get_child_count()
		
		
		var tickstoadd = 0
		var n = 0
		
		
		for x in mainscreen.queued_skills.get_child_count():
			var target : MySkillButton = mainscreen.queued_skills.get_child(n)
			tickstoadd += ItemDic.norm_items[str(target.myindex)]["cost"]
			n += 1
		
		mainscreen.queued_tick += mybutton.get_index()
		
		
		n = 0
		for x in mainscreen.queued_skills.get_child_count():
			mainscreen.queued_skills.get_child(n).has_repeated = false
			if mainscreen.queued_skills.get_child(n) != mybutton and n <= mybutton.myindex:
				mainscreen.queued_skills.get_child(n).skill_triggered = false
			
			n+= 1
		
		if randi_range(1,5) != 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1




	
func setup_on_draw_1011(mainscreen:main, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(0.01, 0.10)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	
func active_item_1011(mainscreen:main, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1011(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN +0% TO +10% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+?", str(vol*100))
		else:
			desc = desc.replace("?", str(vol*100))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1011(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	



func active_item_1012(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.current_price < 100:
			mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1012(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+10% PRICE IF PRICE IS UNDER $100.\n\nDOES NOTHING OTHERWISE.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc = desc.replace("+10%", str(vol*100) + "%")
		else:
			desc = desc.replace("10%", str(vol*100) + "%")
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1012(mainscreen:main, mybutton:MySkillButton):
	

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1	
	

func active_item_1013(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var target_price : float = mainscreen.current_price + 5
		var vol = ((target_price/mainscreen.current_price)-1)
		
		if mainscreen.current_price > 10:
			mainscreen.new_stock.base_volatility =vol

			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
	
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		
func setup_desc_1013(mainscreen:main, mybutton = null) -> String:
	var desc = tr("+$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $10.")
	if mybutton != null:
		desc =  tr("+$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $10.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1013(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	





func active_item_1014(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var vol = 0.03
		if index != 0:
			if (mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false) or (mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false):

				vol = 0.07
		
		if mainscreen.queued_skills.get_child_count() > index+1:	
			if (mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false) or (mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false):
				
				vol = 0.07
			
				
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1014(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n+3% PRICE.\n\nIF ADJACENT TO AN INVESTOR OR A BIRD, PRICE +7% INSTEAD.")
	
	if mybutton != null:
		var vol = ((0.03) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		var vol2 = ((0.07) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+3", str(vol*100))
			desc = desc.replace("+7", str(vol2*100))
		else:
			desc = desc.replace("3", str(vol*100))
			desc = desc.replace("7", str(vol2*100))

		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1014(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1




func active_item_1015(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var vol = 0.00
		var temp_counter = 0
		
		
		var ind = 0
		for x in mainscreen.full_deck.keys().size():
			var targetkey = mainscreen.full_deck.keys()[ind]
			var targetindex = mainscreen.full_deck[targetkey]["index"]
			if ItemDic.norm_items[str(targetindex)]["id"].has(8) == true:
				temp_counter += 0.01
			ind += 1
		
		vol = vol + temp_counter
	
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1015(mainscreen:main, mybutton = null) -> String:
	
	var vol = 0.00
	var temp_counter = 0

	
	var ind = 0
	for x in mainscreen.full_deck.keys().size():
		var targetkey = mainscreen.full_deck.keys()[ind]
		var targetindex = mainscreen.full_deck[targetkey]["index"]
		if ItemDic.norm_items[str(targetindex)]["id"].has(8) == true:
			temp_counter += 0.01
		ind += 1
	
	vol = vol + temp_counter
	
	
	var desc = tr("UNCOMMON\n\n+xxx% PRICE.\n\nEFFECT INCREASES BY +1% FOR EACH MONKEY CARD IN DECK.")
	
	
		
	if mybutton != null:
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+xxx", str(vol*100))
		else:
			desc = desc.replace("xxx", str(vol*100))

		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
	
	else:
		
		if vol < 0:
			desc = desc.replace("+xxx", str(vol*100))
		else:
			desc = desc.replace("xxx", str(vol*100))
		
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1015(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1







func active_item_1016(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(4):
#				mainscreen.queued_skills.get_child(index-1).myindex = 105
#
#
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": 105,
#					"stack": 0,
#					"tags": {},
#					"level": mainscreen.queued_skills.get_child(index-1).level
#				}
#
#		if mainscreen.queued_skills.get_child_count() > index+1:
#			if mainscreen.queued_skills.get_child(index+1).id.has(4):
#				mainscreen.queued_skills.get_child(index+1).myindex = 105
#
#
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": 105,
#					"stack": 0,
#					"tags": {},
#					"level": mainscreen.queued_skills.get_child(index+1).level,
#				}
			
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1016(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\nDOES NOT AFFECT THE PRICE.\n\nTRANSFORM ADJACENT INVESTORS INTO BULL[color=green]:V[/color] CARDS.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
	
	
func on_visible_trigger_1016(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(4):
				mainscreen.queued_skills.get_child(index+1).myindex = 105
				
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": 105,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index+1).level
				}
				mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
				
				mainscreen.queued_skills.get_child(index+1).deactivate = false
				mainscreen.queued_skills.get_child(index+1).remove_queued = false
				mainscreen.queued_skills.get_child(index+1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index+1).price_modifier_add = 0
				
				mainscreen.queued_skills.get_child(index+1).setup_button()
				#mainscreen.play_stop_audio.play()
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(4):
				mainscreen.queued_skills.get_child(index-1).myindex = 105
			
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": 105,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index-1).level,
				}
				
				mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
				
				mainscreen.queued_skills.get_child(index-1).deactivate = false
				mainscreen.queued_skills.get_child(index-1).remove_queued = false
				mainscreen.queued_skills.get_child(index-1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index-1).price_modifier_add = 0
				
				mainscreen.queued_skills.get_child(index-1).setup_button()
				#mainscreen.play_stop_audio.play()
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	


func active_item_1017(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.03
		
		if mybutton.effect_already_triggered == false:
			for x in mainscreen.queued_skills.get_child_count():
				var target = mainscreen.queued_skills.get_child(n)
				if target is MySkillButton:
					if target.id.has(2):
						mybutton.remaining_repeat_count += 1
						
				n += 1
				
			mybutton.effect_already_triggered = true
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1017(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n+3% PRICE.\n\nGAIN +1 TRIGGER COUNT FOR EACH DISRUPTION CARD QUEUED")
	if mybutton != null:
		var n = 0
		var vol : float = 0.03
		var effect_numb = 0
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(2):
					effect_numb += 1
					
			n += 1
		
		
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+3", str(vol*100))
		else:
			desc = desc.replace("3", str(vol*100))

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1017(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
	if mybutton.remaining_repeat_count == 0:
		mybutton.effect_already_triggered = false
	

	
func active_item_1018(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1018(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\n+7% PRICE. THIS CARD HAS NO TYPE.")
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+7", str(vol*100))
		else:
			desc = desc.replace("7", str(vol*100))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1018(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	



func active_item_1019(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1019(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n+20% PRICE.\n\nHAS 1 IN 2 CHANCE TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+20", str(vol*100))
		else:
			desc = desc.replace("20", str(vol*100))
		

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1019(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if randi_range(1,2) == 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	


func active_item_1020(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		if mainscreen.current_price < 50:
			var vol = 0.05
			
			for x in mybutton.stack:
				vol *= 2
			
			mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
			
		else:
			
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1020(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nIF CURRENT PRICE IS BELOW $50, +5% PRICE.\n\nEFFECT IS PERMENANTLY DOUBLED EVERYTIME THIS CARD IS TRIGGERED.")
	
	if mybutton != null:
		
		var vol = 0.05
		
		for x in mybutton.stack:
			vol *= 2
				
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+5", str(vol*100))
		else:
			desc = desc.replace("5", str(vol*100))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1020(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1







func active_item_1021(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1021(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\nGRANT +2 TRIGGER COUNTS TO THE CARD ON THE RIGHT.\n\nTHIS CARD IS DELETED AFTER 5 TRIGGERS.")
	
	if mybutton != null:
		desc = desc.replace("5", str(mybutton.stack))

			
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
	
	
func on_visible_trigger_1021(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.stack > 0:
			mybutton.stack -= 1
			
		if mybutton.stack <= 0:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			mainscreen.queued_skills.get_child(index+1).remaining_repeat_count += 2

				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
	


func active_item_1022(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = 0.1
		
		if randi_range(1,5) == 1 and mybutton.temp_stack == 0:
			vol = -0.3
			
			mybutton.temp_stack = 1

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1022(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n+10% PRICE.\n\nHAS 1 IN 5 CHANCE TO TRANSFORM INTO BLACK SWAN BEFORE TRIGGERING.\nBLACK SWAN MODIFIES PRICE BY -30%")
	
	if mybutton != null:
		

		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+10", str(vol*100))
		else:
			desc = desc.replace("10", str(vol*100))
		
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
	
func on_visible_trigger_1022(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.temp_stack == 1:
			mybutton.temp_stack = -1
			mainscreen.full_deck.erase(mybutton.mydictkey)
			
			var randomnewkey = randi_range(1,10000)
						
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": 2022,
				"stack": 0,
				"tags": {},
				"level": mybutton.level,
			}
			
			mybutton.mydictkey = str(randomnewkey)
			mybutton.myindex = 2022
			mybutton.setup_button(false, true)
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2001(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.get_index() == 0:
			mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
		else:
			mainscreen.new_stock.base_volatility = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		



func setup_desc_2001(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-10% PRICE.\n\nDOES NOTHING IF QUEUED IN FIRST SLOT.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))

		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2001(mainscreen:main, mybutton:MySkillButton):

	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_2002(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2002(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-5% PRICE")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2002(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2003(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(0) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
			

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2003(mainscreen:main, mybutton = null) -> String:
	var desc = tr("IF ADJACENT TO A BULL, DELETE IT, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2003(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				if mybutton.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mybutton.remove_queued = true
				mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(0) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				
				
				if mybutton.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					
				mybutton.remove_queued = true
				mainscreen.full_deck.erase(str(mybutton.mydictkey))
				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2004(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2004(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-7% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S)")
	if mybutton != null:
		var vol = (-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-7", str(vol*100))
			desc = desc.replace("3", str(mybutton.stack))
		else:
			desc = desc.replace("-7", "+" + str(vol*100))
			desc = desc.replace("3", str(mybutton.stack))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2004(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.stack > 0:
			mybutton.stack -= 1
			
		if mybutton.stack <= 0:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true

			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1	



func active_item_2005(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = -0.00
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(1):
					vol -= 0.01
					
			n += 1
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2005(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-xxx% PRICE.\n\nEFFECT MODIFIED BY -1% FOR EVERY BEAR CARD QUEUED.")
	if mybutton != null:
		var n = 0
		var vol : float = -0.00
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(1):
					vol -= 0.01
					
			n += 1
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-xxx", str(vol*100))
		else:
			desc = desc.replace("-xxx", "+" + str(vol*100))
		
	else:
		desc = desc.replace("-xxx", "-1")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2005(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2006(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		mainscreen.rare_shop_chance += 1
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2006(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-5% PRICE.\n\nPERMANENTLY INCREASE CHANCE TO FIND UNCOMMON AND RARE CARDS ON TRIGGER.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
		
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2006(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2007(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var temp : float = mainscreen.tokens
		var vol = -(temp / 2)/100
		
		if vol < -0.2:
			vol = -0.2
		elif vol > 0.2:
			vol = 0.2
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2007(mainscreen:main, mybutton = null) -> String:

	var temp : float = mainscreen.tokens
	var vol = -(temp / 2)/100
		
	if vol < -0.2:
		vol = -0.2
	elif vol > 0.2:
		vol = 0.2
		
	
	
	var desc = tr("UNCOMMON\n\n-xxx% PRICE.\n\nEFFECT MODIFIED BY -0.5% PER OWNED TOKEN.\n(MAX -20%)\n\nGAIN A TOKEN ON TRIGGER.")
	if mybutton != null:
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-xxx", str(vol*100))
		else:
			desc = desc.replace("-xxx", "+" + str(vol*100))

	else:
		desc = desc.replace("-xxx", str(vol*100))

	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2007(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func setup_on_draw_2008(mainscreen:main, mybutton: MySkillButton = null):
	if mybutton.stack > 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/newnorm_green.png")

func active_item_2008(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2008(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-10% PRICE.\n\nEFFECT PERMANENTLY MODIFIED BY +1% AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2008(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += 1
		if mybutton.stack > 0:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/newnorm_green.png")
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2009(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
#		if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
		if mybutton.get_index() != 0:
			print("APES STRONG")
			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
			
#			target.myindex = 2009
#			target.stack = mybutton.stack
#
#			target.setup_button(true)
#
#			mainscreen.full_deck.erase(str(target.mydictkey))
#
#			var randomnewkey = randi_range(1,10000)
#
#			while mainscreen.full_deck.has(str(randomnewkey)):
#				randomnewkey = randi_range(1,10000)
#
#			mainscreen.full_deck[str(randomnewkey)] = {
#				"index": 2009,
#				"stack": mybutton.stack,
#				"tags": {},
#				"level": mybutton.level
#			}
		

		mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2009(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\n-3% PRICE.\n\nTRANSFORM THE CARD TO THE LEFT INTO A COPY OF THIS CARD")
	if mybutton != null:
		var vol = (-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-3", str(vol*100))
		else:
			desc = desc.replace("-3", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2009(mainscreen:main, mybutton:MySkillButton):
#	if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
#		var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()+1)
#		target.setup_button()
#
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.get_index() != 0:
			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
			
			target.myindex = 2009
			target.stack = mybutton.stack
			
			target.setup_button(true)
			
			mainscreen.full_deck.erase(str(target.mydictkey))
			
			var randomnewkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": 2009,
				"stack": mybutton.stack,
				"tags": {},
				"level": mybutton.level
			}
		
			
			#if target.skill_thumbnail.texture != mybutton.skill_thumbnail.texture:
				#mainscreen.play_stop_audio.play()
			
			target.mydictkey = str(randomnewkey)
			
			target.setup_button()
			target.remove_queued = false
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



	

func active_item_2010(mainscreen:main, mybutton = null):
	print("LOG: RESET CARD PRE-TRIGGER")
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol : float = ((100/mainscreen.current_price)-1)
		mainscreen.new_stock.base_volatility = vol
		print("LOG: RESET CARD VOL ", vol)
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		print("LOG: RESET CARD REMOVE QUEUED ", mybutton.remove_queued)
		print("LOG: RESET CARD deactivate ", mybutton.deactivate)
		print("LOG: RESET CARD long_deactivate ", mybutton.long_deactivate)
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2010(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		desc = tr("RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2010(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	

	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
		
	mybutton.remove_queued = true
	
	

func setup_on_draw_2011(mainscreen:main, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(-0.00, -0.10)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	
func active_item_2011(mainscreen:main, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
	
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2011(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("-?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN -0% TO -10% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc = desc.replace("-?", str(vol*100))
		else:
			desc = desc.replace("-?", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2011(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	



func active_item_2012(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.current_price > 150:
			mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2012(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("-10% PRICE IF PRICE IS OVER $150.\n\nDOES NOTHING OTHERWISE.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2012(mainscreen:main, mybutton:MySkillButton):
	

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1	
	
	
	




func active_item_2013(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var target_price : float = mainscreen.current_price - 5
		var vol = ((target_price/mainscreen.current_price)-1)
		
		if mainscreen.current_price > 20:
			mainscreen.new_stock.base_volatility =vol

			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
	
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2013(mainscreen:main, mybutton = null) -> String:
	var desc = tr("-$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $20.")
	if mybutton != null:
		desc =  tr("-$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $20.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2013(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1




func active_item_2014(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var index = mybutton.get_index()
		var vol:float = -0.05
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(8):
				mainscreen.queued_skills.get_child(index-1).deactivate = true
				vol = 0.1
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(8):
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				vol = 0.1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2014(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-5% PRICE.\n\nIF ADJACENT TO A MONKEY, DELETE IT, AND MODIFY PRICE BY +10% INSTEAD.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2014(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(8) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(8) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				

				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	






func active_item_2015(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var index = mybutton.get_index()
		var vol:float = -0.15
		var noadj = true
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(1):
				mainscreen.queued_skills.get_child(index-1).deactivate = true
				noadj = false
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(1):
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				noadj = false
				

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
		
func setup_desc_2015(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-15% PRICE.\n\nDELETE ADJACENT BEAR CARDS FROM DECK.\nIF THERE ARE NO ADJACENT BEAR CARDS, DELETE ITSELF.")
	if mybutton != null:
		var vol = (-0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
	
		if vol < 0:
			desc = desc.replace("-15", str(vol*100))
		else:
			desc = desc.replace("-15", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2015(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var noadj = true
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(1) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				noadj = false
			

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(1) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				noadj = false
				

		if noadj == true:
			if mybutton.remove_queued == false:
				mybutton.remove_queued = true
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	







func active_item_2016(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = -0.05
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(8):
					target.price_modifier_mult += 0.5
					
			n += 1
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2016(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-7.5% PRICE.\n\nON EVERY TRIGGER, ALL MONKEYS IN QUEUE RECEIVE A TEMPORARY +1.5X BOOST TO THEIR EFFECTS.")
	
	if mybutton != null:
		var n = 0
		var vol : float = -0.05
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2016(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(8):
					target.animation_player.play("inactive_bounce")
					
			n += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1






func active_item_2017(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var index = mybutton.get_index()
		var vol:float = -0

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
		
func setup_desc_2017(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\nIF ADJACENT TO AN INVESTOR, ADD A COPY OF THIS CARD INTO THE DECK.\n\nOTHERWISE, DO NOTHING.")

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2017(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var noadj = false
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:

				noadj = true
			

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				noadj = true
			


		if noadj == true:
			var newkey = randi_range(1,10000)
			
			while mainscreen.full_deck.keys().has(str(newkey)):
				newkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(newkey)] = {
				"index": 2017,
				"stack": mybutton.stack,
				"tags": {},
				"level": mybutton.level
			}	
			
			mainscreen.current_remaining_deck[str(newkey)] = {
				"index": 2017,
				"stack": mybutton.stack,
				"tags": {},
				"level": mybutton.level
			}	
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	




func active_item_2018(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2018(mainscreen:main, mybutton = null) -> String:
	var desc = tr("UNCOMMON\n\n-5% PRICE.\n\nTHIS CARD HAS ALL TYPES.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2018(mainscreen:main, mybutton:MySkillButton):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1





func active_item_2019(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
func setup_desc_2019(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n-20% PRICE.\n\nHAS 1 IN 2 CHANCE TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-20", str(vol*100))
		else:
			desc = desc.replace("-20", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2019(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if randi_range(1,2) == 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	




func active_item_2020(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
func setup_desc_2020(mainscreen:main, mybutton = null) -> String:
	var desc = tr("RARE\n\n-10% PRICE.\n\nON 5TH TRIGGER, DELETE THIS CARD AND DUPLICATE A RANDOM PERK.")
	if mybutton != null:
		var vol = (-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		tr("RARE\n\n-10% PRICE.\n\nON 5TH TRIGGER, DELETE THIS CARD AND DUPLICATE A RANDOM PERK.(WILL ACTIVATE IN xxx TRIGGERS)")

		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
			desc = desc.replace("xxx", str(mybutton.stack))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
			desc = desc.replace("xxx", str(mybutton.stack))
			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2020(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.stack > 0:
			mybutton.stack -= 1
			
		if mybutton.stack <= 0:
			
			var has_other_passives = false
			var n = 0
			
			for x in mainscreen.all_passive_indexes.size():
				if mainscreen.all_passive_indexes[n] < 10000:
					has_other_passives = true
				n += 1
				
			if has_other_passives == true:
				var target = mainscreen.all_passive_indexes.pick_random()
				while target >= 10000:
					target = mainscreen.all_passive_indexes.pick_random()
			
		
				#mybutton.applied_nodes += [mainscreen.current_queue_skill]

				mainscreen.add_new_passive_button(target, true)
			
			
			
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true

			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1	





func active_item_2021(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		

		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2021(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nAFTER TRIGGERING, PERMENANTLY TRANSFORM INTO THE CARD ON THE LEFT")

	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
	
func on_visible_trigger_2021(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.full_deck.erase(mybutton.mydictkey)
		
		if mybutton.get_index() != 0:
			var index = mybutton.get_index()
			
			var randomnewkey = randi_range(1,10000)
						
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			#var new_stack = mainscreen.queued_skills.get_child(index-1).stack
			
	
			var target_skill: MySkillButton = mainscreen.queued_skills.get_child(index-1)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": target_skill.myindex,
				"stack": target_skill.stack,
				"tags": {},
				"level": target_skill.level,
			}
			
			mybutton.mydictkey = str(randomnewkey)
			mybutton.myindex = target_skill.myindex
			mybutton.stack = target_skill.stack
			mybutton.level = target_skill.level
			
			mybutton.setup_button()
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1









func active_item_2022(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = -0.3
		
		if randi_range(1,3) == 1 and mybutton.temp_stack == 0:
			vol = 0.1
			
			mybutton.temp_stack = 1

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2022(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n-30% PRICE.\n\nHAS 1 IN 3 CHANCE TO TRANSFORM INTO SWAN BEFORE TRIGGERING.\nSWAN MODIFIES PRICE BY +10%")
	
	if mybutton != null:
		

		var vol = (-0.3 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-30", str(vol*100))
		else:
			desc = desc.replace("-30", "+" + str(vol*100))
	
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
	
func on_visible_trigger_2022(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.temp_stack == 1:
			mybutton.temp_stack = -1
			mainscreen.full_deck.erase(mybutton.mydictkey)
			
			var randomnewkey = randi_range(1,10000)
						
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": 1022,
				"stack": 0,
				"tags": {},
				"level": mybutton.level,
			}
			
			mybutton.mydictkey = str(randomnewkey)
			mybutton.myindex = 1022
			mybutton.setup_button(false, true)
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

