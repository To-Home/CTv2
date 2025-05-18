extends Node

class_name itemdic

var norm_pool : Array = ["101", "102", "103","104", "111", "112", "113"]
var rare_pool : Array = ["105","121", "122"]

var norm_posi_pool : Array = ["103","1001","1002","1003","1004","1005"]
var rare_posi_pool : Array = ["1006","1007","1008"]
var legend_posi_pool : Array = ["1009","1010"]
var norm_nega_pool : Array = ["113","2001","2002","2003","2004","2005"]
var rare_nega_pool : Array = ["2006","2007","2008"]
var legend_nega_pool : Array = ["2009","2010"]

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
		"name" : "BULL: 0",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"101" : {
		"name" : "BULL: I",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"102" : {
		"name" : "BULL: II",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"103" : {
		"name" : "BULL: III",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	"104" : {
		"name" : "BULL: IV",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"105" : {
		"name" : "BULL: V",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"106" : {
		"name" : "BULL: VI",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"107" : {
		"name" : "BULL: VII",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"108" : {
		"name" : "BULL: VIII",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	"109" : {
		"name" : "BULL: IX",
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
		"brand": ["BULL"],
		"start_stack": 0
	},	
	
	
	"110" : {
		"name" : "BEAR: 0",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"111" : {
		"name" : "BEAR: I",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"112" : {
		"name" : "BEAR: II",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"113" : {
		"name" : "BEAR: III",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	"114" : {
		"name" : "BEAR: IV",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	"115" : {
		"name" : "BEAR: V",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"116" : {
		"name" : "BEAR: VI",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"117" : {
		"name" : "BEAR: VII",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"118" : {
		"name" : "BEAR: VIII",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"119" : {
		"name" : "BEAR: IX",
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
		"brand": ["BEAR"],
		"start_stack": 0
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
		"id" : [121],
		"brand": ["REPEATER"],
		"start_stack": 0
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
		"id" : 20,
		"start_stack": 0
	},	
	
	
	"1000" : {
		"name" : "NULL",
		"thumbnail" : load("res://Graphics/UI/skills/insider1.png"),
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
		"brand": ["NULL"],
		"start_stack": 0
	},		
	
	
	"1001" : {
		"name" : "EARLY BIRD",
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
		"brand": ["BIRD"],
		"start_stack": 0
	},		
	
	"1002" : {
		"name" : "DOVE",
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
		"brand": ["BIRD"],
		"start_stack": 0
	},		
	
	"1003" : {
		"name" : "THE EXPERT",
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
		"brand": ["INVESTOR"],
		"start_stack": 0
	},		
	
	"1004" : {
		"name" : "DEMAND SHOCK",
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
		"brand": ["DISRUPTION"],
		"start_stack": 3
	},	
	
	"1005" : {
		"name" : "CALF",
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
		"brand": ["BULL"],
		"start_stack": 0
	},			
	
	"1006" : {
		"name" : "THE WHALE",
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
		"brand": ["INVESTOR"],
		"start_stack": 0
	},	
	
	"1007" : {
		"name" : "THE FLOCK",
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
		"brand": ["BIRD"],
		"start_stack": 0
	},	
	"1008" : {
		"name" : "BEARTRAP",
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
		"brand": ["TRAP"],
		"start_stack": 0
	},	
	
	"1009" : {
		"name" : "COWBOY",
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
		"brand": ["INVESTOR"],
		"start_stack": 0
	},	
	"1010" : {
		"name" : "REPEATER",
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
		"brand": ["GLITCH"],
		"start_stack": 0
	},	
	
	
	
	"2001" : {
		"name" : "SLEEPING OWL",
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
		"brand": ["BIRD"],
		"start_stack": 0
	},	
	
	"2002" : {
		"name" : "HAWK",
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
		"brand": ["BIRD"],
		"start_stack": 0
	},	
	"2003" : {
		"name" : "BULLTRAP",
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
		"brand": ["TRAP"],
		"start_stack": 0
	},	
	"2004" : {
		"name" : "SUPPLY SHOCK",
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
		"brand": ["DISRUPTION"],
		"start_stack": 3
	},	
	
	"2005" : {
		"name" : "CUB",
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
		"brand": ["BEAR"],
		"start_stack": 0
	},	
	
	"2006" : {
		"name" : "BAGHOLDER",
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
		"brand": ["INVESTOR"],
		"start_stack": 0
	},	
	
	"2007" : {
		"name" : "INFLATION",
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
		"brand": ["DISRUPTION"],
		"start_stack": 0
	},	
	
	"2008" : {
		"name" : "NEW NORMAL",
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
		"brand": ["DISRUPTION"],
		"start_stack": -10
	},	
	"2009" : {
		"name" : "APES",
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
		"brand": ["INVESTOR", "MONKEY"],
		"start_stack": 0
	},	
	"2010" : {
		"name" : "RESET",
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
		"id" : [8],
		"brand": ["MONKEY"],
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
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_100(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +0%"
	if mybutton != null:
		var modif_final : float = (0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
		
	return mainscreen.format_text(desc)

func on_visible_trigger_100(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_101(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_101(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +1%"
	if mybutton != null:
		var modif_final : float = (1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
		
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)

func on_visible_trigger_101(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_102(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_102(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +2%"
	if mybutton != null:
		var modif_final : float = (2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_102(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_103(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_103(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +3%"
	if mybutton != null:
		var modif_final : float = (3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_103(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_104(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_104(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +4%"
	if mybutton != null:
		var modif_final : float = (4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_104(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_105(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_105(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +5%"
	if mybutton != null:
		var modif_final : float = (5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_105(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_106(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_106(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +6%"
	if mybutton != null:
		var modif_final : float = (6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_106(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_107(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_107(mainscreen:main, mybutton = null) -> String:
	var desc = "[color=Cyan][RARE][/color]\n\nPRICE +7%"
	if mybutton != null:
		var modif_final : float = (7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "[color=teal]RARE[/color]\nPRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_107(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_108(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_108(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +8%"
	if mybutton != null:
		var modif_final : float = (8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_108(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_109(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_109(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +9%"
	if mybutton != null:
		var modif_final : float = (9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE +" + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_109(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_110(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_110(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -0%"
	if mybutton != null:
		var modif_final : float = (-0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_110(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		


func active_item_111(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_111(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -1%"
	if mybutton != null:
		var modif_final : float = (-1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_111(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_112(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.012 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_112(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -2%"
	if mybutton != null:
		var modif_final : float = (-2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_112(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_113(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_113(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -3%"
	if mybutton != null:
		var modif_final : float = (-3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_113(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_114(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_114(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -4%"
	if mybutton != null:
		var modif_final : float = (-4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_114(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_115(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_115(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -5%"
	if mybutton != null:
		var modif_final : float = (-5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_115(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		
			
func active_item_116(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_116(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -6%"
	if mybutton != null:
		var modif_final : float = (-6 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_116(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_117(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_117(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -7%"
	if mybutton != null:
		var modif_final : float = (-7 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_117(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		

func active_item_118(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_118(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -8%"
	if mybutton != null:
		var modif_final : float = (-8 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)

func on_visible_trigger_118(mainscreen:main, mybutton:MySkillButton):
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1		
			
func active_item_119(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_119(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -9%"
	if mybutton != null:
		var modif_final : float = (-9 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		desc = "PRICE " + str(modif_final) + "%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_119(mainscreen:main, mybutton:MySkillButton):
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
	var desc = "DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING."
	if mybutton != null:
		desc = "DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1000(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		
	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	
	mybutton.remove_queued = true
	
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
	


func active_item_1001(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		if mybutton.get_index() == 0:
			print("1001 TRIGGERING 10%")
			mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
		else:
			print("1001 TRIGGERING 10% - 2")
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
	else:
		print("1001 TRIGGERING 10% - 3")
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1001(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +10% IF QUEUED IN FIRST SLOT.\n\nDOES NOTHING IF QUEUED ELSEWHERE."
	if mybutton != null:
		desc = "PRICE +10% IF QUEUED IN FIRST SLOT.\n\nDOES NOTHING IF QUEUED ELSEWHERE."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1001(mainscreen:main, mybutton:MySkillButton):
	

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
func active_item_1002(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1002(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +5%"
	if mybutton != null:
		desc = "PRICE +5%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1002(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	
func active_item_1003(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1003(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +5%"
	if mybutton != null:
		desc = "PRICE +5%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1003(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	


func active_item_1004(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1004(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE +7%.\n\nREMOVED FROM DECK AFTER 3 TRIGGERS"
	if mybutton != null:
		desc = "PRICE +7%.\n\nREMOVED FROM DECK AFTER " + str(mybutton.stack) + " TRIGGER(S)."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1004(mainscreen:main, mybutton:MySkillButton):
	if mybutton.stack > 0:
		mybutton.stack -= 1
		
	if mybutton.stack <= 0:
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true
		
		
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_1005(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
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
	var desc = "PRICE +1%.\n\nEFFECT INCREASES BY +1% FOR EVERY BULL CARD QUEUED."
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(0):
					vol += 0.01
					
			n += 1
			
		desc = "PRICE +" + str(vol*100) + "%.\n\nEFFECT INCREASES BY +1% FOR EVERY BULL CARD QUEUED."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1005(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1006(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		var temp_stack:float = 0.0
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
				temp_stack += 1
		
		if mainscreen.queued_skills.get_child_count() > index+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				temp_stack += 1
			
				
		mainscreen.new_stock.base_volatility =((mybutton.stack+temp_stack)/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1006(mainscreen:main, mybutton = null) -> String:
	var desc = "UNCOMMON\n\nPRICE +0%.\n\nIF ADJACENT TO A INVESTOR, DELETE IT, AND PERMANENTLY INCREASE THIS CARD'S EFFECT BY +1%."
	if mybutton != null:
		desc = "UNCOMMON\n\nPRICE +" + str(mybutton.stack) + "%.\n\nIF ADJACENT TO A INVESTOR, DELETE IT, AND PERMANENTLY INCREASE THIS CARD'S EFFECT BY +1%."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1006(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.play_stop_audio.play()
				
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				mybutton.stack += 1
				
				
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.play_stop_audio.play()
					
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				mybutton.stack += 1
				
				
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1007(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		var tempstack:float = 0.0
		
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
	var desc = "UNCOMMON\n\nPRICE +0%.\n\nIF ADJACENT TO A BIRD, DELETE IT.\nFOR EVERY 5 CARDS DELETED, EFFECT INCREASES BY +10%"
	if mybutton != null:
		var finvol = floori(mybutton.stack / 5) * 10
		
		desc = "UNCOMMON\n\nPRICE +" + str(finvol) + "%.\n\nIF ADJACENT TO A BIRD,\nDELETE IT. FOR EVERY 5 CARDS DELETED, EFFECT INCREASES BY +10%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1007(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				mybutton.stack += 1
				
				
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				mybutton.stack += 1
				
				
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	

func active_item_1008(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
		var index = mybutton.get_index()
		if mainscreen.queued_skills.get_child(index-1).id.has(1) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
			mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		if mainscreen.queued_skills.get_child(index+1).id.has(1) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
			mainscreen.queued_skills.get_child(index+1).deactivate = true

			
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1008(mainscreen:main, mybutton = null) -> String:
	var desc = "UNCOMMON\n\nIF ADJACENT TO A BEAR, DELETE IT, AND DELETE THIS CARD AS WELL."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1008(mainscreen:main, mybutton:MySkillButton):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		if mainscreen.queued_skills.get_child(index-1).id.has(1) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
			if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.removed_card.emit()
				mainscreen.play_stop_audio.play()
			mainscreen.queued_skills.get_child(index-1).remove_queued = true
			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
			
		if mainscreen.queued_skills.get_child(index+1).id.has(1) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
			if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.removed_card.emit()
				mainscreen.play_stop_audio.play()
			mainscreen.queued_skills.get_child(index+1).remove_queued = true
			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
			
			
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
			
			
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1009(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		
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
				
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1009(mainscreen:main, mybutton = null) -> String:
	var desc = "RARE\n\nDOES NOT AFFECT THE PRICE.\n\nIF ADJACENT TO A NUMBERED BULL CARD, UPGRADE ITS EFFECT BY +1% (MAX 9)"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_1009(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(0):
				mainscreen.queued_skills.get_child(index+1).setup_button()
				mainscreen.play_stop_audio.play()
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0):
				mainscreen.queued_skills.get_child(index-1).setup_button()
				mainscreen.play_stop_audio.play()
				
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_1010(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
		mainscreen.new_stock.base_volatility = 0
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(121)]["cost"], ItemDic.norm_items[str(121)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
				
		
func setup_desc_1010(mainscreen:main, mybutton = null) -> String:
	var desc = "RARE\n\nREPEATS ALL CARDS ON THE LEFT OF THIS CARD. 80% CHANCE TO BE DELETED ON TRIGGER."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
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
				mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
		
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2001(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		if mybutton.get_index() == 0:
			mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
		else:
			mainscreen.new_stock.base_volatility = -0.1
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2001(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -10%.\n\nDOES NOTHING IF QUEUED IN FIRST SLOT."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2001(mainscreen:main, mybutton:MySkillButton):

	
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1

func active_item_2002(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2002(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -5%"
	if mybutton != null:
		desc = "PRICE -5%"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2002(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2003(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:

		var index = mybutton.get_index()
		var vol:float = -0.00
		
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0):
				mainscreen.queued_skills.get_child(index-1).deactivate = true
				vol = -0.06
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(0):
				mainscreen.queued_skills.get_child(index+1).deactivate = true
				vol = -0.06
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2003(mainscreen:main, mybutton = null) -> String:
	var desc = "DOES NOTHING.\n\nIF ADJACENT TO A BULL, PRICE -6% INSTEAD"
	if mybutton != null:
		desc = "DOES NOTHING.\n\nIF ADJACENT TO A BULL, PRICE -6% INSTEAD"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2003(mainscreen:main, mybutton:MySkillButton):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false:

		var index = mybutton.get_index()

		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(0):
				mainscreen.play_stop_audio.play()
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:
			if mainscreen.queued_skills.get_child(index+1).id.has(0):
				mainscreen.play_stop_audio.play()
				
	
	
	
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	




func active_item_2004(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2004(mainscreen:main, mybutton = null) -> String:
	var desc = "PRICE -7%.\n\nREMOVED FROM DECK AFTER 3 TRIGGERS"
	if mybutton != null:
		desc = "PRICE -7%.\n\nREMOVED FROM DECK AFTER " + str(mybutton.stack) + " TRIGGER(S)."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2004(mainscreen:main, mybutton:MySkillButton):
	if mybutton.stack > 0:
		mybutton.stack -= 1
		
	if mybutton.stack <= 0:
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true

			
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1	



func active_item_2005(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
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
	var desc = "PRICE -1%.\n\nEFFECT MODIFIED BY -1% FOR EVERY BEAR CARD QUEUED."
	if mybutton != null:
		var n = 0
		var vol : float = -0.00
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(1):
					vol -= 0.01
					
			n += 1
			
		desc = "PRICE " + str(vol*100) + "%.\n\nEFFECT MODIFIED BY -1% FOR EVERY BEAR CARD QUEUED."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2005(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1



func active_item_2006(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		mainscreen.rare_shop_chance += 1
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2006(mainscreen:main, mybutton = null) -> String:
	var desc = "UNCOMMON\n\nPRICE -5%.\n\nPERMANENTLY INCREASE CHANCE TO FIND UNCOMMON AND RARE CARDS ON TRIGGER."
	if mybutton != null:
		desc = "UNCOMMON\n\nPRICE -5%.\n\nPERMANENTLY INCREASE CHANCE TO FIND UNCOMMON AND RARE CARDS ON TRIGGER."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2006(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2007(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
		var temp : float = mainscreen.tokens
		var vol = -(temp / 2)/100
		
		if vol < -0.2:
			vol = -0.2
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2007(mainscreen:main, mybutton = null) -> String:
	var new = snappedf(mainscreen.tokens/2, 0.1)
	
	if new > 20:
		new = 20
	
	var desc = "UNCOMMON\n\nPRICE " + str(-new) + "%.\n\nEFFECT MODIFIED BY -0.5% PER OWNED TOKEN.\n(MAX -20%)\n\nGAIN A TOKEN ON TRIGGER."
	if mybutton != null:
		desc = "UNCOMMON\n\nPRICE " + str(-new) + "%.\n\nEFFECT MODIFIED BY -0.5% PER OWNED TOKEN.\n(MAX -20%)\n\nGAIN A TOKEN ON TRIGGER."
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2007(mainscreen:main, mybutton:MySkillButton):
	mainscreen.tokens += 1
	
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2008(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2008(mainscreen:main, mybutton = null) -> String:
	var desc = "UNCOMMON\n\nPRICE -10%.\n\nEFFECT PERMANENTLY MODIFIED BY +1% ON TRIGGER."
	if mybutton != null:
		if mybutton.stack < 0:
			desc = "UNCOMMON\n\nPRICE " + str((mybutton.stack)) + "%.\n\nEFFECT PERMANENTLY MODIFIED BY +1% ON TRIGGER."
		else:
			desc = "UNCOMMON\n\nPRICE +" + str((mybutton.stack)) + "%.\n\nEFFECT PERMANENTLY MODIFIED BY +1% ON TRIGGER."
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
		
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2008(mainscreen:main, mybutton:MySkillButton):
	mybutton.stack += 1
	
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


func active_item_2009(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
#		if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
		if mybutton.get_index() != 0:
			print("APES STRONG")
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
		

		mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2009(mainscreen:main, mybutton = null) -> String:
	var desc = "RARE\n\nPRICE -3%.\n\nTRANSFORM THE CARD TO THE LEFT INTO A COPY OF THIS CARD"
	if mybutton != null:
		desc = "RARE\n\nPRICE -3%.\n\nTRANSFORM THE CARD TO THE LEFT INTO A COPY OF THIS CARD"
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2009(mainscreen:main, mybutton:MySkillButton):
#	if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
#		var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()+1)
#		target.setup_button()
#

	if mybutton.get_index() != 0:
		var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
		if target.skill_thumbnail.texture != mybutton.skill_thumbnail.texture:
			mainscreen.play_stop_audio.play()
		
		target.setup_button()
		target.remove_queued = false
		
		
	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1


	
func setup_on_draw_2010(mainscreen:main, mybutton: MySkillButton = null):
	mybutton.immovable = true
	

func active_item_2010(mainscreen:main, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false:
		
		var vol = ((100/mainscreen.current_price)-1)
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2010(mainscreen:main, mybutton = null) -> String:
	var desc = "RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED ON TRIGGER."
	if mybutton != null:
		desc = "RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED ON TRIGGER."
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
			
	return mainscreen.format_text(desc)
	
func on_visible_trigger_2010(mainscreen:main, mybutton:MySkillButton):

	mybutton.scale *= 1.1
	mybutton.animation_player.play("bounce")
	mybutton.has_triggered_for += 1
	

	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		mainscreen.play_stop_audio.play()
		
	mybutton.remove_queued = true
