extends Node

class_name itemdic

var skill_dummy = load("res://MySkills/my_skill_0.tscn")
var main_dummy = load("res://MainScreen.tscn")

var norm_pool : Array = ["101", "102", "103","104", "111", "112", "113"]
var rare_pool : Array = ["105","121", "122"]


func loc_numbers(target: String) -> String:
	
	if TranslationServer.get_locale() == "pl" or TranslationServer.get_locale() == "fr" or TranslationServer.get_locale() == "de" or TranslationServer.get_locale() == "ru":
		target = target.replace(",", " ")
		target = target.replace(".", ",")
	
	elif TranslationServer.get_locale() == "pt_BR" or TranslationServer.get_locale() == "it":
		# star(*) is temp
		target = target.replace(".", "*")
		target = target.replace(",", ".")
		target = target.replace("*", ",")
	
	
	return target
	
	
var norm_posi_pool : Array = []
#var norm_posi_pool : Array = ["1011","1012","1013","1014","1015","1016","1017","1018","1019","1020","1021","1022","1006"]
var rare_posi_pool : Array = []
var legend_posi_pool : Array = []
var norm_nega_pool : Array = []
#var norm_nega_pool : Array = ["2011","2012","2013","2014","2015","2016","2017","2018","2019","2020","2021","2022","2009"]
var rare_nega_pool : Array = []
var legend_nega_pool : Array = []


var bullbear_pool : Array[int] = [113,112,111,110,103,102,101,  213,212,211,210,203,202,201,]
var investor_pool : Array[int] = [1101,1158,1105,2104,1104,1103,1102,  2101,2156,1106,2105,2103,2131,2102]
var system_pool : Array[int] = [1131,1159,1111,2109,1110,1109,1108,  2106,2157,2112,2110,2111,2108,2107]
var monkey_pool : Array[int] = [1117, 1160, 1116, 1115, 1114,1113,   1112,2158,2116,2115,2114,2132,2113]
var bird_pool : Array[int] = [1154,1161,1155,1122,1121,1119,1118,  2153,2159,2120,2119,1120,2118,2117]
var junk_pool : Array[int] = [1167,2127,1162,1127,2124,1125,1124,  2165,2126,2160,2125,1126,2123,2122]
var glitch_pool : Array[int] = [1130,1129,1128,1132,  2130,2129,2128,2018]
var pharma_pool : Array[int] = [1153,1163,1137,1136,1135,1134,1133,  2137,2161,2136,2154,2134,2133]
var ideology_pool : Array[int] = [1169,1142,1164,1141,2140,1139,1138,  2142,2162,2141,1140,2139,2138]
var tool_pool : Array[int] = [1156,1165,1147,1146,1145,1144,1143,  2147,2163,2146,2145,2144,2143]
var authority_pool : Array[int] = [1168,1152,1166,1151,1149,1150,1148,  2152,2164,2151,2150,2149,2148,]



var type_pool : Array = ["0", "1", "2", "3", "4", "6", "8", "9","11","12","13"]
var glitch_type_pool : Array = ["1000","1011","1013"]
var type_data : Dictionary = {
	
	"999": {
		"name" : tr("UNKNOWN"),
		"short_name" : tr("UNKNOWN"),
		"thumbnail" : load("res://Graphics/UI/pool/unknown_pool.png"),
		"specialty" : tr("NOTHING")
	},
	
	"1000": {
		"name" : tr("WHITE POWDER"),
		"short_name" : tr("WHITE POWDER"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_whitepowder.png"),
		"specialty" : tr("IF USED WHEN MARKET IS OPEN, PERMANENTLY DELETE FIRST FIVE CARDS IN QUEUE AND REDRAW THEM.")
	},
	
	"1011": {
		"name" : tr("ICE"),
		"short_name" : tr("ICE"),
		"thumbnail" : load("res://Graphics/UI/consumable/ice.png"),
		"specialty" : tr("IF USED WHEN MARKET IS OPEN, ALL CARDS' PRICE MODIFYING EFFECTS ARE TEMPORARILY BUFFED BY +1.00X FOR THE DAY.")
	},
	
	"1012": {
		"name" : tr("PANACEA"),
		"short_name" : tr("PANACEA"),
		"thumbnail" : load("res://Graphics/UI/consumable/panacea.png"),
		"specialty" : tr("+20 TOKENS.")
	},
	
	"1013": {
		"name" : tr("POISON PILL"),
		"short_name" : tr("POISON PILL"),
		"thumbnail" : load("res://Graphics/UI/consumable/poison_pill.png"),
		"specialty" : tr("ADD A STACK ON A RANDOM NON-CURSED PERK.")
	},
	
	
	"0": {
		"name" : tr("THE BULL"),
		"short_name" : tr("BULL"),
		"thumbnail" : load("res://Graphics/UI/pool/bull_pool.png"),
		"specialty" : tr("BULL CARDS SPECIALIZE IN:\nLIFTING STOCK PRICES")
	},
	
	"1": {
		"name" : tr("THE BEAR"),
		"short_name" : tr("BEAR"),
		"thumbnail" : load("res://Graphics/UI/pool/bear_pool.png"),
		"specialty" : tr("BEAR CARDS SPECIALIZE IN:\n\nLOWERING STOCK PRICES")
	},
	
	"2": {
		"name" : tr("HAND"),
		"short_name" : tr("SYSTEM"),
		"thumbnail" : load("res://Graphics/UI/pool/system_pool.png"),
		"specialty" : tr("SYSTEM CARDS SPECIALIZE IN:\n\n+ORDER BASED CARDS\n+BUFFS")
	},
	
	"3": {
		"name" : tr("BLACK SWAN"),
		"short_name" : tr("BIRD"),
		"thumbnail" : load("res://Graphics/UI/pool/bird_pool.png"),
		"specialty" : tr("BIRD CARDS SPECIALIZE IN:\n\n+TOKEN MANIPULATION")
	},
	
	"4": {
		"name" : tr("INSIDER"),
		"short_name" : tr("INVESTOR"),
		"thumbnail" : load("res://Graphics/UI/pool/insider_pool.png"),
		"specialty" : tr("INVESTOR CARDS SPECIALIZE IN:\n\n+PRICE CONTROL")
	},
	
	"6": {
		"name" : tr("BIG PHARMA"),
		"short_name" : tr("PHARMA"),
		"thumbnail" : load("res://Graphics/UI/pool/pharma_pool.png"),
		"specialty" : tr("PHARMA CARDS SPECIALIZE IN:\n\n+PILLS")
	},
	
	"8": {
		"name" : tr("APE"),
		"short_name" : tr("MONKEY"),
		"thumbnail" : load("res://Graphics/UI/pool/monkey_pool.png"),
		"specialty" : tr("MONKEY CARDS SPECIALIZE IN:\n\n+DECK THICKENING\n+MONKEY DUPLICATION")
	},
	
	"9": {
		"name" : tr("FLY"),
		"short_name" : tr("JUNK"),
		"thumbnail" : load("res://Graphics/UI/pool/junk_pool.png"),
		"specialty" : tr("JUNK CARDS SPECIALIZE IN:\n\n+LIMITED-USE CARDS\n+CARD DELETES")
	},
	
	"7": {
		"name" : tr("VIRUS"),
		"short_name" : tr("GLITCH"),
		"thumbnail" : load("res://Graphics/UI/pool/glitch_pool.png"),
		"specialty" : tr("GLITCH CARDS SPECIALIZE IN:\n\n+RARE CARDS")
	},
	
	"11": {
		"name" : tr("THE CROWD"),
		"short_name" : tr("IDEOLOGY"),
		"thumbnail" : load("res://Graphics/UI/pool/ideology_pool.png"),
		"specialty" : tr("IDEOLOGY CARDS SPECIALIZE IN:\n\n+DISCARDING CARDS\n+DRAWING CARDS")
	},
	
	"12": {
		"name" : tr("FALLING KNIFE"),
		"short_name" : tr("TOOL"),
		"thumbnail" : load("res://Graphics/UI/pool/tool_pool.png"),
		"specialty" : tr("TOOL CARDS SPECIALIZE IN:\n\n+RETRIGGERS")
	},
	
	"13": {
		"name" : tr("PLUTOCRAT"),
		"short_name" : tr("AUTHORITY"),
		"thumbnail" : load("res://Graphics/UI/pool/authority_pool.png"),
		"specialty" : tr("AUTHORITY CARDS SPECIALIZE IN:\n\n+LOCKING CARDS IN QUEUE")
	},
	
}



var norm_items : Dictionary = {
	"0": {
		"name" : "NULL",
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/null2.png"),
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
		"id" : [999]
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
		"name" : tr("BULL: X"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull10.png"),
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
	
	"111" : {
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
		"modify" :8,
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	
	"112" : {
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
		"modify" :8,
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},
	
	"113" : {
		"name" : tr("BULL STATUE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bull_statue.png"),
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
	
	
	"200" : {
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
	
	"201" : {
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
	
	"202" : {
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
	
	"203" : {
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
	"204" : {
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
	"205" : {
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
	
	"206" : {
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
	
	"207" : {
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
	
	"208" : {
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
	
	"209" : {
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
	
	"210" : {
		"name" : tr("BEAR: X"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear10.png"),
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
	
	"211" : {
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
		"modify" :-9,
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},
	
	"212" : {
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
		"modify" :-9,
		"id" : [1],
		"brand": [tr("BEAR")],
		"start_stack": 0
	},
	
	"213" : {
		"name" : tr("BEAR STATUE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bear_statue.png"),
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
	
	
	"999" : {
		"name" : tr("LOCKED"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/lock.png"),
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
		"name" : ("EARLY BIRD"),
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
		"name" : ("DOVE"),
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
		"name" : ("THE EXPERT"),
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
		"name" : ("DEMAND SHOCK"),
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
		"name" : ("COWBOY"),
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
		"name" : ("Q/E"),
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
		"name" : ("BIRDMAN"),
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
		"name" : ("THE MINOTAUR"),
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
		"name" : ("PHISHING"),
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
		"name" : ("GHOST TRADES"),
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
		"name" : ("PANIC BUY"),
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
		"name" : tr("WHITE SWAN"),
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
	
	
	"1101" : {
		"name" : tr("THE INSIDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/insider.png"),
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
		"start_stack": 3
	},	
	
	"1102" : {
		"name" : tr("THE GREEDY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/greed.png"),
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
	
	"1103" : {
		"name" : tr("THE OPPORTUNIST"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/opportunist.png"),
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
	
	
	
	"1104" : {
		"name" : tr("SURFER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/surfer.png"),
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
		"start_stack": 10
	},	
	
	
	"1105" : {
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
		"start_stack": 1
	},	
	
	"1106" : {
		"name" : tr("THE DOOMSAYER"),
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
	
	
	"1107" : {
		"name" : tr("BUY LIMIT ORDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/buy_limit.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"1108" : {
		"name" : tr("OPENING TRADE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/opening_trade.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"1109" : {
		"name" : tr("1.1X LEVERAGE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/1.1X_LEVERAGE.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"1110" : {
		"name" : tr("HIGH FREQUENCY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/frequency.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"1111" : {
		"name" : tr("2X LEVERAGE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/2x_leverage.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"1112" : {
		"name" : tr("THE APE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/ape_green.png"),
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
	
	
	"1113" : {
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
	
	
	"1114" : {
		"name" : tr("MATING SEASON"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/mating_season.png"),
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
	
	
	"1115" : {
		"name" : tr("CLONE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/clone.png"),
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
	
	
	"1116" : {
		"name" : tr("TRIBE"),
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
	
	"1117" : {
		"name" : tr("DEVOLUTION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/devolution.png"),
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
	
	"1118" : {
		"name" : tr("CROW"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/crow.png"),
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
	
	
	"1119" : {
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
	
	"1120" : {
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
	
	"1121" : {
		"name" : tr("PELICAN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/pelican.png"),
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
	
	"1122" : {
		"name" : tr("DINOSAUR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/dinosaur.png"),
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
	
	
	"1123" : {
		"name" : tr("RECYCLER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/recycle.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},
	
	
	"1124" : {
		"name" : tr("NEW MEDIA"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/newmedia.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 3
	},
	
	"1125" : {
		"name" : tr("LOTTERY TICKET"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/lotto_ticket.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},
	
	
	"1126" : {
		"name" : tr("FUEL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/fuel.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},
	
	
	"1127" : {
		"name" : tr("BUBBLES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bubble.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 20
	},
	
	
	"1128" : {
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
	
	"1129" : {
		"name" : tr("VIRUS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/new_norm_rare.png"),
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
	
	"1130" : {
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
		"start_stack": 0
	},
	
	
	"1131" : {
		"name" : tr("INVISIBLE HAND"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/invisi_hand.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"2001" : {
		"name" : ("SLEEPING OWL"),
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
		"name" : ("HAWK"),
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
		"name" : ("BULLTRAP"),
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
		"id" : [0],
		"brand": [tr("BULL")],
		"start_stack": 0
	},	
	"2004" : {
		"name" : ("SUPPLY SHOCK"),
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
		"name" : ("CUB"),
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
		"name" : ("BAGHOLDER"),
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
		"name" : ("INFLATION"),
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
		"name" : ("NEW NORMAL"),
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
		"name" : ("Q/T"),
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
		"name" : ("MOTHER BEAR"),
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
		"name" : ("SPAM CALLS"),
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
		"id" : [0,1,2,3,4,5,6,7,8,9,10,11,12,13],
		"brand": [tr("GLITCH"), tr("ALL")],
		"start_stack": 0
	},	
	
	"2019" : {
		"name" : ("PANIC SELL"),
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
	
	
	
	"2101" : {
		"name" : tr("THE OUTSIDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/outsider.png"),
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
		"start_stack": 3
	},	
	
	"2102" : {
		"name" : tr("THE FEARFUL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/fear.png"),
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
	
	"2103" : {
		"name" : tr("BOTTOM FISHER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bottom_fisher.png"),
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
		"start_stack": -6
	},	
	
	"2104" : {
		"name" : tr("THE POLICE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/police.png"),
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
	
	"2105" : {
		"name" : tr("THE REBEL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/rebel.png"),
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
	
	"2106" : {
		"name" : tr("LIMIT ORDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/sell_limit.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"2107" : {
		"name" : tr("CLOSING TRADE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/closing_trade.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"2108" : {
		"name" : tr("NOISE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/noise.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"2109" : {
		"name" : tr("REVALUATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/revaluation.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"2110" : {
		"name" : tr("SCALE IN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/scale_in.png"),
		"desc" : "DRAMATICALLY CHANGE STOCK PRICE",
		"price" : 1,
		"sellprice" : 100,
		"cooldown_s" : 0,
		"is_trigger" : false,
		"trigger_dur" : 0,
		"char_skill" : false,
		"cost" : 1,
		"cost_dir" : 9,
		"modify" :-10,
		"id" : [2],
		"brand": [tr("SYSTEM")],
		"start_stack": -10
	},	
	
	"2111" : {
		"name" : tr("BUG"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bug.png"),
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
		"id" : [2,7],
		"brand": [tr("SYSTEM"), tr("GLITCH")],
		"start_stack": 0
	},	
	
	
	"2112" : {
		"name" : tr("FLATTENING"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/flattening.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	
	"2113" : {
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
	
	"2114" : {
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
	
	"2115" : {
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
		"id" : [8],
		"brand": [tr("MONKEY")],
		"start_stack": 0
	},	
	
	"2116" : {
		"name" : tr("MONKEY'S PAW"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/monkeypaw.png"),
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
	
	"2117" : {
		"name" : tr("RAVEN"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/raven.png"),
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
	
	"2118" : {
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
	
	
	"2119" : {
		"name" : tr("EGG"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/egg.png"),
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
	
	"2120" : {
		"name" : tr("GOOSE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/goose.png"),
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
	
	"2121" : {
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
	
	"2122" : {
		"name" : tr("OLD MEDIA"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/oldmedia.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 3
	},	
	
	"2123" : {
		"name" : tr("COUNTERFEIT BILL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/counterfeit.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"2124" : {
		"name" : tr("PLASTIC BOTTLES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/plastic.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"2125" : {
		"name" : tr("FLIES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/flies.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"2126" : {
		"name" : tr("LOOTBOX"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/lootbox_perk.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	
	"2127" : {
		"name" : tr("TAXIDERMY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/tax_bird.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 3
	},	
	
	"2128" : {
		"name" : tr("MIRROR"),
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
	
	"2129" : {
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
		"cost_dir" : 10,
		"modify" :0,
		"id" : [7],
		"brand": [tr("GLITCH")],
		"start_stack": 0
	},	
	
	"2130" : {
		"name" : tr("NEGATE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/negate.png"),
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
	
	
	"2131" : {
		"name" : tr("THE CONTROLLER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/controller.png"),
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
	
	
	"2132" : {
		"name" : tr("LONER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/loner.png"),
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
	
	
	"1132" : {
		"name" : tr("DUMMY DATA"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/dummy.png"),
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
	
	
	"1133" : {
		"name" : tr("CLINICAL SUCCESS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/clinical_success.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1134" : {
		"name" : tr("HEALTH INSURANCE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/health_insurance.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1135" : {
		"name" : tr("PUBLIC HEALTHCARE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/public_healthcare.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1136" : {
		"name" : tr("PANDEMIC"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/pandemic.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1137" : {
		"name" : tr("EVERGREENING"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/evergreening.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 3
	},	
	
	"1138" : {
		"name" : tr("OPTIMISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/optimism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1139" : {
		"name" : tr("CORPORATISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/corporatism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1140" : {
		"name" : tr("POPULISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/populism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1141" : {
		"name" : tr("TRANSHUMANISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/transhumanism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1142" : {
		"name" : tr("CAPITALISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/capitalism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1143" : {
		"name" : tr("LADDER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/ladder.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1144" : {
		"name" : tr("METRONOME"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/metronome.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1145" : {
		"name" : tr("SLEDGEHAMMER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/sledgehammer.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1146" : {
		"name" : tr("CLOCKWORK"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/clockwork.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1147" : {
		"name" : tr("THE CUP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/cup.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1148" : {
		"name" : tr("MISINFORMATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/misinformation.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1149" : {
		"name" : tr("ENFORCEMENT"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/enforcement.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1150" : {
		"name" : tr("CURFEW"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/curfew.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1151" : {
		"name" : tr("BRAINWASH"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/brainwash.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1152" : {
		"name" : tr("FANATICS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/fanatic.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1153" : {
		"name" : tr("SYNTHESIZE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/synthesize.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1154" : {
		"name" : tr("WHITE SWAN"),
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
	
	"1155" : {
		"name" : tr("OSTRICH"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/ostrich.png"),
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
	
	"1156" : {
		"name" : tr("STITCH"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/stitch.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1157" : {
		"name" : tr("RANDOM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/randomgreen.png"),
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
	
	"1158" : {
		"name" : tr("BANKER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/banker.png"),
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
	
	"1159" : {
		"name" : tr("ALPHA"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/alpha.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 1
	},	
	
	"1160" : {
		"name" : tr("THE KONG"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/kong.png"),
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
		"brand": [tr("APE")],
		"start_stack": 2
	},	
	
	"1161" : {
		"name" : tr("ICARUS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/icarus.png"),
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
	
	"1162" : {
		"name" : tr("THIRD WHEEL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/third_wheel.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"1163" : {
		"name" : tr("BREAKTHROUGH"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/breakthrough.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"1164" : {
		"name" : tr("REFORMISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/reformism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"1165" : {
		"name" : tr("CHAINS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/chains.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"1166" : {
		"name" : tr("EXTORTION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/extortion.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2133" : {
		"name" : tr("CLINICAL FAILURE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/clinical_failure.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2134" : {
		"name" : tr("SIDE-EFFECTS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/side_effects.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2135" : {
		"name" : tr("TRIAL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/trials.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2136" : {
		"name" : tr("VACCINE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/vaccine.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2137" : {
		"name" : tr("OFF-LABEL"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/offlabel.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2138" : {
		"name" : tr("PESSIMISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/pessimism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2139" : {
		"name" : tr("UTILITARIANISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/utilitarianism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2140" : {
		"name" : tr("ABSOLUTISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/absolutism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2141" : {
		"name" : tr("COMMUNISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/communism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2142" : {
		"name" : tr("ANARCHISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/anarchism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2143" : {
		"name" : tr("ROPE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/rope.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2144" : {
		"name" : tr("DYNAMITE"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/dynamite.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2145" : {
		"name" : tr("ANCHOR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/anchor.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2146" : {
		"name" : tr("CATALYST"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/catalyst.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2147" : {
		"name" : tr("REVOLVING DOOR"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/revolving_door.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2148" : {
		"name" : tr("DISINFORMATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/disinformation.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2149" : {
		"name" : tr("SECURITY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/security.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2150" : {
		"name" : tr("CONSCRIPTION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/conscription.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2151" : {
		"name" : tr("TARIFFS"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/tariffs.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2152" : {
		"name" : tr("CENSORSHIP"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/censorship.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"2153" : {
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
	
	"2154" : {
		"name" : tr("PRESCRIPTION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/prescription.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2155" : {
		"name" : tr("RANDOM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/randomred.png"),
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
	
	"2156" : {
		"name" : tr("REAPER"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/reaper.png"),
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
	
	"2157" : {
		"name" : tr("SINGULARITY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/singularity.png"),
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
		"brand": [tr("SYSTEM")],
		"start_stack": 0
	},	
	
	"2158" : {
		"name" : tr("WUKONG"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/wukong.png"),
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
	
	"2159" : {
		"name" : tr("PHOENIX"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/phoenix.png"),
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
	
	"2160" : {
		"name" : tr("FUTURES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/futures.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"2161" : {
		"name" : tr("PEAK SEASON"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/peak_season.png"),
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
		"brand": [tr("PHARMA")],
		"start_stack": 0
	},	
	
	"2162" : {
		"name" : tr("HUMANISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/humanism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
	"2163" : {
		"name" : tr("FACTORY"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/factory.png"),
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
		"id" : [12],
		"brand": [tr("TOOL")],
		"start_stack": 0
	},	
	
	"2164" : {
		"name" : tr("MARTIAL LAW"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/martial_law.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1167" : {
		"name" : tr("REHABILIATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/rebirth_green.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},	
	
	"2165" : {
		"name" : tr("REHABILIATION"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/rebirth_red.png"),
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
		"id" : [9],
		"brand": [tr("JUNK")],
		"start_stack": 0
	},
	
	"1168" : {
		"name" : tr("BRIBES"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/bribe.png"),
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
		"id" : [13],
		"brand": [tr("AUTHORITY")],
		"start_stack": 0
	},	
	
	"1169" : {
		"name" : tr("REVOLUTIONISM"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/revolutionism.png"),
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
		"id" : [11],
		"brand": [tr("IDEOLOGY")],
		"start_stack": 0
	},	
	
}

func is_mybutton_active(mybutton: MySkillButton) -> bool:
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		return true
	else:
		return false

func check_signal(mainscreen : main, mybutton: MySkillButton):
	#print("########", mybutton.myindex, "ddd ", typeof(mybutton.myindex))
	
	if is_mybutton_active(mybutton) == true:
		if mybutton.get_index() == 0:
			mainscreen.pre_first_card_trigger.emit()
		
		if mybutton.get_index() == 1:
			mainscreen.pre_second_card_trigger.emit()
			
		if mybutton.get_index() == mainscreen.queued_skills.get_child_count() - 1:
			mainscreen.pre_last_card_trigger.emit()
		
		if int(mybutton.myindex) == 2104:
			#print("######## police ", mybutton.myindex)
			mainscreen.pre_card_the_police_trigger.emit()

func check_skill_color(mainscreen: main, index : String):
	var checker = int(index)
	var result : String
	#SETUP BASIC
	if checker > 1000:
		if checker <= 1999:
			result = "GREEN"
		else:
			result = "RED"
			
	else:
		if checker <= 199:
			result = "GREEN"
		else:
			result = "RED"
	
	#OTHER SPECIAL CARDS THAT HAVE WRONG ID OR ADAPTIVE COLOR
	
	if checker == 1000:
		result = "BLACK"
	
#	if checker == 1112:
#		result = "RED"
	
	if checker == 1140:
		result = "RED"
	
	if checker == 2140:
		result = "GREEN"
	
	if checker == 2124:
		result = "GREEN"
		
	if checker == 2104:
		result = "GREEN"
		
	if checker == 2109:
		result = "GREEN"
	
	if checker == 1106:
		result = "RED"
	
	if checker == 2127:
		result = "GREEN"
	
	if checker == 1126:
		result = "RED"
	
		
	if checker == 1120:
		result = "RED"
	
	
	return result

func check_condition(mainscreen: main, mybutton : MySkillButton) -> bool :
	var index: int 
	var toreturn = false
	
	if mybutton.myindex != null:
		index = int(mybutton.myindex)
		var pos = mybutton.get_index()
		var prevskill : MySkillButton
		var nextskill : MySkillButton
		
		
		
		if pos > 0:
			if mainscreen.queued_skills.get_child(pos-1) is MySkillButton:
				prevskill = mainscreen.queued_skills.get_child(pos-1)
	
		if pos != mainscreen.queued_skills.get_child_count() - 1:
			if mainscreen.queued_skills.get_child(pos+1) is MySkillButton:
				nextskill = mainscreen.queued_skills.get_child(pos+1)
	
		if index == 111:
			if prevskill != null:
				if prevskill.id.has(0):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(0):
					toreturn = true
		
		elif index == 211:
			if prevskill != null:
				if prevskill.id.has(1):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(1):
					toreturn = true
		
		elif index == 1104:
			if mainscreen.current_price > 100:
				toreturn = true
				
		
		elif index == 2103:
			if mainscreen.current_price < 100:
				toreturn = true
			
		
		elif index == 2104:
			if prevskill != null:
				if prevskill.id.has(4):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(4):
					toreturn = true
					
		
		elif index == 1110:
			if mybutton.get_index() <= 2:
				toreturn = true
#			if prevskill != null:
#				if prevskill.id.has(2):
#					toreturn = true
#			if nextskill != null:
#				if nextskill.id.has(2):
#					toreturn = true
					
		elif index == 1106:
			if mainscreen.current_price < 10:
				toreturn = true
		
		elif index == 1108:
			if pos == 0:
				toreturn = true
		
		elif index == 2107:
			if pos == mainscreen.queued_skills.get_child_count()-1:
				toreturn = true
		
		
		elif index == 2109:
			if pos >= 3:
				toreturn = true
		
		elif index == 2110:
			if prevskill != null:
				if prevskill.id.has(2):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(2):
					toreturn = true
					
		elif index == 2111:
			if prevskill != null:
				if prevskill.id.has(2):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(2):
					toreturn = true
		
		elif index == 1114:
			if prevskill != null:
				if prevskill.id.has(8):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(8):
					toreturn = true
		
		elif index == 2132:
			if prevskill != null:
				if prevskill.id.has(8):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(8):
					toreturn = true
		
		elif index == 2115:
			if prevskill != null:
				if prevskill.id.has(8):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(8):
					toreturn = true
		
		
		
		elif index == 1119:
			if mainscreen.tokens >= 10:
				toreturn = true
		
		elif index == 2118:
			if mainscreen.tokens >= 10:
				toreturn = true
		
		elif index == 1121:
			if prevskill != null:
				if prevskill.id.has(3):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(3):
					toreturn = true
		
		
		elif index == 2121:
			if mainscreen.tokens < 10:
				toreturn = true
		
		
		elif index == 1133 or index == 2133 or index == 1137:
			if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
				toreturn = true
		

		
		elif index == 2134 or index == 1135:
			if prevskill != null:
				if prevskill.id.has(6):
					toreturn = true
			if nextskill != null:
				if nextskill.id.has(6):
					toreturn = true
		
		
		elif index == 1144:
			if nextskill != null:
				if nextskill.id.has(12):
					toreturn = true
		
		elif index == 1147:
			var all_red = true
		
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x.get_index() < mybutton.get_index():
					if x.mycolor != "RED":
						all_red = false
						
			if all_red == true:
				toreturn = true
		
		elif index == 1148 or index == 2148 or index == 1152 or index == 1166 or index == 1168:
			if mybutton.tags.has("last_trigger_day"):
				if mybutton.tags["last_trigger_day"] == mainscreen.today_rework_day - 1:
					toreturn = true
		
		elif index == 2149:
			if prevskill != null:
				if prevskill.is_locked == true:
					toreturn = true
			if nextskill != null:
				if nextskill.is_locked == true:
					toreturn = true
		
		
		elif index == 1158:
			if mainscreen.current_price < 100:
				toreturn = true
		
		elif index == 2156:
			if mainscreen.current_price > 10:
				toreturn = true
		
		elif index == 1159:
			if mybutton.get_index() == mybutton.stack - 1:
				toreturn = true
		
		elif index == 2157:
			var all_system = true
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					if x.id.has(2) == false:
						all_system = false
			
			if all_system == true:
				toreturn = true
			
		elif index == 1160:
			var no_null = true
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					if x.myindex == 1000:
						no_null = false
			
			if no_null == true:
				toreturn = true
		
		elif index == 2159:
			if mainscreen.tokens <= 10:
				toreturn = true
		
		elif index == 1164:
			if int(mybutton.stack + 1) % 10 == 0:
				toreturn = true
		
		elif index == 2164:
			if mybutton.stack >= 10:
				toreturn = true
				
		
	return toreturn

func set_skill_color(mainscreen: main, mybutton: MySkillButton):
	#SETUP BASIC
	if mybutton.myindex > 1000:
		if mybutton.myindex <= 1999:
			mybutton.mycolor = "GREEN"
		else:
			mybutton.mycolor = "RED"
	else:
		if mybutton.myindex <= 199:
			mybutton.mycolor = "GREEN"
		else:
			mybutton.mycolor = "RED"
	
	#OTHER SPECIAL CARDS THAT HAVE WRONG ID OR ADAPTIVE COLOR
	
	if mybutton.myindex == 1000:
		mybutton.mycolor = "BLACK"
	
#	if mybutton.myindex == 1112:

		if mybutton.stack > 0:
			mybutton.mycolor = "GREEN"
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/bottom_fisher_green.png")
			
	if mybutton.myindex == 2110:
		if mybutton.stack > 0:
			mybutton.mycolor = "GREEN"
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/scale_in_pos.png")
	
	if mybutton.myindex == 2103:
		if mybutton.stack > 0:
			mybutton.mycolor = "GREEN"
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/bottom_fisher_green.png")
	
	if mybutton.myindex == 1104:
		if mybutton.stack < 0:
			mybutton.mycolor = "RED"
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/surfer_nega.png")
	
	
	#RENEWED COLORS
	
	if mybutton.myindex == 1140:
		mybutton.mycolor = "RED"
	
	if mybutton.myindex == 2140:
		mybutton.mycolor = "GREEN"
	
	if mybutton.myindex == 2124:
		mybutton.mycolor = "GREEN"
			
	if mybutton.myindex == 2104:
		mybutton.mycolor = "GREEN"
		
#	if mybutton.myindex == 2111:
#		mybutton.mycolor = "GREEN"
	
	if mybutton.myindex == 1106:
		mybutton.mycolor = "RED"
	
	if mybutton.myindex == 2127:
		mybutton.mycolor = "GREEN"
	

	
	if mybutton.myindex == 2109:
		mybutton.mycolor = "GREEN"
		
	if mybutton.myindex == 1120:
		mybutton.mycolor = "RED"
	
	if mybutton.myindex == 1126:
		mybutton.mycolor = "RED"

func active_item_0(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_0(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
func on_visible_trigger_0(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		
	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	
	mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	



func active_item_11(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.03
	mainscreen.share_stack += 1
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(11)]["cost"], ItemDic.norm_items[str(11)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(11)]["cost"])
	
	print("active 11")
	mainscreen.skill_used(mybutton)

func setup_desc_11(mainscreen: main = null, mybutton = null) -> String:
	
	
	var desc = "+1 SHARE"
	
	
	return desc

func active_item_12(mainscreen: main = null, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -0.01
	mainscreen.lev_stack *= 1.2
	
	
	mainscreen.sell_stock(mainscreen.new_stock, 1)
	print("active 12")
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(12)]["cost"], ItemDic.norm_items[str(12)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(12)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_12(mainscreen: main = null, mybutton = null) -> String:
	var desc = "1.2x LEVERAGE RATIO"
	
	return desc


func active_item_13(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.05
	
	mainscreen.last_used_skill = mybutton.myindex
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(13)]["cost"], ItemDic.norm_items[str(13)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(13)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_13(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+4% PRICE FOR EACH TICK THIS COMMAND CONSUMES"
	
	return desc
	

func active_item_14(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	mainscreen.share_stack += 3
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(14)]["cost"], ItemDic.norm_items[str(14)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(14)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_14(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+3 SHARES"
	
	return desc



func active_item_15(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.1
	mainscreen.lev_stack *= 1.5
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(15)]["cost"], ItemDic.norm_items[str(15)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(15)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_15(mainscreen: main = null, mybutton = null) -> String:
	var desc = "1.5x LEVERAGE RATIO"
	
	return desc



func active_item_16(mainscreen: main = null, mybutton = null):
	mainscreen.last_used_skill = mybutton.myindex
	
	mainscreen.new_stock.base_volatility = -0.04
	var buttonindex = mybutton.get_index()
	mainscreen.reroll_hand(4, buttonindex)
	
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(16)]["cost"], ItemDic.norm_items[str(16)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(16)]["cost"])
	
	mainscreen.skill_used(mybutton, false)

func setup_desc_16(mainscreen: main = null, mybutton = null) -> String:
	var desc = "REPLACE ALL COMMANDS IN HAND"
	
	return desc


func active_item_17(mainscreen: main = null, mybutton = null):
	mainscreen.last_used_skill = mybutton.myindex
	
	
	mainscreen.new_stock.base_volatility = 0.02
	var buttonindex = mybutton.get_index()
	mainscreen.reroll_hand(2, buttonindex)
	
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(17)]["cost"], ItemDic.norm_items[str(17)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(17)]["cost"])
	
	mainscreen.skill_used(mybutton, false)

func setup_desc_17(mainscreen: main = null, mybutton = null) -> String:
	var desc = "REPLACE FIRST 2 COMMANDS IN HAND"
	
	return desc
	

func active_item_18(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.06
	mainscreen.share_stack += mainscreen.current_trash_deck.size()
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(18)]["cost"], ItemDic.norm_items[str(18)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(18)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_18(mainscreen: main = null, mybutton = null) -> String:
	var desc = "GAIN SHARES EQUAL TO THE NUMBER OF DISCARDED COMMANDS\n\n(CURRENTLY +" + str(mainscreen.current_trash_deck.size()) + ")"
	
	return desc
	

func active_item_19(mainscreen: main = null, mybutton = null):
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

func setup_desc_19(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+1 SHARE \n\nIF PRICE IS UNDER $75,\n+5 SHARES \n\nIF PRICE IS UNDER $50,\n+10 SHARES"
	
	return desc


func active_item_20(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.01
	
	mainscreen.share_stack += 5
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(20)]["cost"], ItemDic.norm_items[str(20)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(20)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_20(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+5 SHARES"
	
	return desc
	


func active_item_21(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = -0.00
	
	mainscreen.share_stack += 1
	mainscreen.lev_stack *= 0.9
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(21)]["cost"], ItemDic.norm_items[str(21)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(21)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_21(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+1 SHARE \n0.9x LEVERAGE RATIO"
	
	return desc
	
	
	
func active_item_22(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.05
	
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(22)]["cost"], ItemDic.norm_items[str(22)]["cost_dir"])
	mainscreen.new_day_for(ItemDic.norm_items[str(22)]["cost"])
	
	mainscreen.skill_used(mybutton)

func setup_desc_22(mainscreen: main = null, mybutton = null) -> String:
	var desc = "MODIFY PRICE BY A RANDOM AMOUNT"
	
	return desc
	


func active_item_100(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_100(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+0% PRICE")
	if mybutton != null:
		var modif_final : float = (0 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		desc = desc.replace("0", loc_numbers(str(modif_final)))
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
		
	return desc

func on_visible_trigger_100(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		


func active_item_101(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_101(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+1% PRICE")
	if mybutton != null:
		var modif_final : float = (1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+1", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("1", loc_numbers(str(modif_final)))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
	return desc

func on_visible_trigger_101(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1

func active_item_102(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_102(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+2% PRICE")
	if mybutton != null:
		var modif_final : float = (2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+2", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("2", loc_numbers(str(modif_final)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_102(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_103(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_103(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+3% PRICE")
	if mybutton != null:
		var modif_final : float = (3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		if modif_final < 0:
			desc = desc.replace("+3", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("3", loc_numbers(str(modif_final)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_103(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		
	
	#mybutton.show_effect()
	
func active_item_104(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_104(mainscreen: main = null, mybutton = null) -> String:
#	var desc = tr("+4% PRICE")
#	if mybutton != null:
#		var modif_final : float = (4 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
#		modif_final = snappedf(modif_final, 0.01)
#		#desc = "+" + str(modif_final) + tr("% PRICE")
#
#
#		if modif_final < 0:
#			desc.replace("+4", str(modif_final))
#		else:
#			desc.replace("4", str(modif_final))
#
#	if mybutton != null:
#		if mybutton.level > 0:
#			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
#
#	return desc
	

	var desc = tr("+4% PRICE.")
	if mybutton != null:
		var vol = (0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+4", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("4", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_104(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_105(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_105(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+5% PRICE.")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("5", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_105(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_106(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_106(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+6% PRICE.")
	if mybutton != null:
		var vol = (0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+6", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("6", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_106(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_107(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])



func setup_desc_107(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+7% PRICE.")
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+7", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("7", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_107(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_108(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_108(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+8% PRICE.")
	if mybutton != null:
		var vol = (0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+8", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("8", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
		
	return desc
	
func on_visible_trigger_108(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_109(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_109(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+9% PRICE.")
	if mybutton != null:
		var vol = (0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+9", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("9", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_109(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		



func active_item_110(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])




func setup_desc_110(mainscreen: main = null, mybutton = null) -> String:
	
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+10% PRICE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.0001)

		if vol < 0:
			desc = desc.replace("+10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("10", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	

func on_visible_trigger_110(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))

	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		



func active_item_111(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_111(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("IF ADJACENT TO BULL CARD(S), DELETE THEM, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_111(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_112(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_112(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +1% FOR EACH BULL CARD QUEUED.")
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
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(1))

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_112(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_113(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_113(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("TRANSFORM ADJACENT CARDS INTO RANDOM NUMBERED BULL CARDS.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_113(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			if mainscreen.queued_skills.get_child(index+1).is_eternal == false:
				var new_target = randi_range(100, 110)
				mainscreen.queued_skills.get_child(index+1).myindex = new_target
				
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": new_target,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index+1).level
				}
				mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
				
				mainscreen.queued_skills.get_child(index+1).deactivate = false
				mainscreen.queued_skills.get_child(index+1).remove_queued = false
				mainscreen.queued_skills.get_child(index+1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index+1).price_modifier_add = 0
				mainscreen.queued_skills.get_child(index+1).stack = 0
				mainscreen.queued_skills.get_child(index+1).setup_button()
				#mainscreen.play_stop_audio.play()
		
		if index != 0:
			var new_target = randi_range(100, 110)
			
			if mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				mainscreen.queued_skills.get_child(index-1).myindex = new_target
			
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": new_target,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index-1).level,
				}
				
				mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
				
				mainscreen.queued_skills.get_child(index-1).deactivate = false
				mainscreen.queued_skills.get_child(index-1).remove_queued = false
				mainscreen.queued_skills.get_child(index-1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index-1).price_modifier_add = 0
				mainscreen.queued_skills.get_child(index-1).stack = 0
				mainscreen.queued_skills.get_child(index-1).setup_button()
				#mainscreen.play_stop_audio.play()
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	

func active_item_200(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_200(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-0% PRICE")
	if mybutton != null:
		var modif_final : float = (-1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-0", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("-0", "+" + loc_numbers(str(modif_final)))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_200(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1			
	

func active_item_201(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_201(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-1% PRICE")
	if mybutton != null:
		var modif_final : float = (-1 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-1", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("-1", "+" + loc_numbers(str(modif_final)))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_201(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_202(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_202(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-2% PRICE.")
	if mybutton != null:
		var modif_final : float = (-2 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-2", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("-2", "+" + loc_numbers(str(modif_final)))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_202(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_203(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_203(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-3% PRICE")
	if mybutton != null:
		var modif_final : float = (-3 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-3", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("-3", "+" + loc_numbers(str(modif_final)))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_203(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_204(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_204(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-4% PRICE.")
	if mybutton != null:
		var vol = (-0.04 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-4", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-4", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_204(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_205(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_205(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-5% PRICE.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_205(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		
			
func active_item_206(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_206(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-6% PRICE.")
	if mybutton != null:
		var vol = (-0.06 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-6", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-6", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_206(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_207(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_207(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-7% PRICE.")
	if mybutton != null:
		var vol = (-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-7", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-7", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_207(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

func active_item_208(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_208(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-8% PRICE.")
	if mybutton != null:
		var vol = (-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-8", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-8", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_208(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		
			
func active_item_209(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_209(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-9% PRICE.")
	if mybutton != null:
		var vol = (-0.09 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-9", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-9", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_209(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1			
	


func active_item_210(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])

func setup_desc_210(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-10% PRICE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")

	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_210(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))



	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1			
	
	


func active_item_211(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_211(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("IF ADJACENT TO BEAR CARD(S), DELETE THEM, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
	return desc
	
func on_visible_trigger_211(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1

	
	


func active_item_212(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_212(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-xxx% PRICE.\n\nEFFECT MODIFIED BY -1% FOR EACH BEAR CARD QUEUED.")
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
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-xxx", "+" + loc_numbers(str(vol*100)))
		
	else:
		desc = desc.replace("-xxx", "-1")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_212(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_213(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_213(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("TRANSFORM ADJACENT CARDS INTO RANDOM NUMBERED BEAR CARDS.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
	return desc
	
	
	
func on_visible_trigger_213(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			var new_target = randi_range(200, 210)
			if mainscreen.queued_skills.get_child(index+1).is_eternal == false:
				
				mainscreen.queued_skills.get_child(index+1).myindex = new_target
				
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": new_target,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index+1).level
				}
				mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
				mainscreen.queued_skills.get_child(index+1).stack = false
				mainscreen.queued_skills.get_child(index+1).deactivate = false
				mainscreen.queued_skills.get_child(index+1).remove_queued = false
				mainscreen.queued_skills.get_child(index+1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index+1).price_modifier_add = 0
				
				mainscreen.queued_skills.get_child(index+1).setup_button()
				#mainscreen.play_stop_audio.play()
		
		if index != 0:
			var new_target = randi_range(200, 210)
			
			if mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				mainscreen.queued_skills.get_child(index-1).myindex = new_target
			
				
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				var randomnewkey = randi_range(1,10000)
				
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": new_target,
					"stack": 0,
					"tags": {},
					"level": mainscreen.queued_skills.get_child(index-1).level,
				}
				
				mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
				mainscreen.queued_skills.get_child(index-1).stack = 0
				mainscreen.queued_skills.get_child(index-1).deactivate = false
				mainscreen.queued_skills.get_child(index-1).remove_queued = false
				mainscreen.queued_skills.get_child(index-1).price_modifier_mult = 1
				mainscreen.queued_skills.get_child(index-1).price_modifier_add = 0
				
				mainscreen.queued_skills.get_child(index-1).setup_button()
				#mainscreen.play_stop_audio.play()
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


		
	
func active_item_121(mainscreen: main = null, mybutton = null):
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
		
		
		
		
func setup_desc_121(mainscreen: main = null, mybutton = null) -> String:
	var desc = "REPEATS ALL PREVIOUS CARDS"
	
	return desc

func on_visible_trigger_121(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
			

func active_item_122(mainscreen: main = null, mybutton = null):
	if mainscreen.phase_is_buy == true:
		mainscreen.new_stock.base_volatility = -0.2
	else:
		mainscreen.new_stock.base_volatility = 0.2
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(122)]["cost"], ItemDic.norm_items[str(112)]["cost_dir"])


func setup_desc_122(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+20% PRICE WHEN SELLING, -20% PRICE WHEN BUYING"
	
	return desc





func setup_desc_999(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("CARD NOT FOUND YET.")

	return desc
	


func active_item_1000(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1000(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		desc = tr("DOES NOTHING.\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
func on_visible_trigger_1000(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		
	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	
	mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	


func active_item_1001(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = ("+10% PRICE IF QUEUED IN FIRST SLOT.\n\nOTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	
func on_visible_trigger_1001(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1

func active_item_1002(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+5% PRICE")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("5", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", loc_numbers(str(mybutton.level)))
			
	return desc
	
func on_visible_trigger_1002(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
func active_item_1003(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+5% PRICE")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("5", loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_1003(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


func active_item_1004(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+7% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGERS")
	
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+7", loc_numbers(str(vol*100)))
			desc = desc.replace("3", loc_numbers(str(mybutton.stack)))
		else:
			desc = desc.replace("7", str(vol*100))
			desc = desc.replace("3", str(mybutton.stack))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_1004(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1

func active_item_1005(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1005(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("+xxx% PRICE.\n\nEFFECT INCREASES BY +1% FOR EACH BULL CARD QUEUED.")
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
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1005(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func active_item_1006(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1006(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n+0% PRICE.\n\nDELETE ALL INVESTORS IN QUEUE.\nFOR EACH CARD DELETED THIS WAY, PERMANENTLY INCREASE THIS CARD'S EFFECT BY +1%.")
	
	if mybutton != null:
		var vol = ((mybutton.stack)/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+0", str(vol*100))
		else:
			desc = desc.replace("0", str(vol*100))
		

		if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1006(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func active_item_1007(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1007(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n+xxx% PRICE.\n\nIF ADJACENT TO A BIRD, DELETE IT.\nFOR EVERY 5 CARDS DELETED THIS WAY, EFFECT INCREASES BY +10%")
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
		
	return desc
	
	
func on_visible_trigger_1007(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	

func active_item_1008(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1008(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("IF ADJACENT TO A BEAR, DELETE IT, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1008(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func active_item_1009(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1009(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\nDOES NOT AFFECT THE PRICE.\n\nIF ADJACENT TO A NUMBERED BULL CARD, UPGRADE ITS EFFECT BY +1% (MAX 9)")
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1009(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_1010(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.new_stock.base_volatility = 0
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(121)]["cost"], ItemDic.norm_items[str(121)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
				
		
func setup_desc_1010(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\nREPEATS ALL CARDS ON THE LEFT OF THIS CARD.\n80% CHANCE TO BE DELETED AFTER TRIGGERING.")
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_1010(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




	
func setup_on_draw_1011(mainscreen: main = null, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(0.01, 0.10)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	
func active_item_1011(mainscreen: main = null, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1011(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN +0% TO +10% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+?", str(vol*100))
		else:
			desc = desc.replace("?", str(vol*100))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
func on_visible_trigger_1011(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	



func active_item_1012(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1012(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+10% PRICE IF PRICE IS UNDER $100.\n\nDOES NOTHING OTHERWISE.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc = desc.replace("+10%", str(vol*100) + "%")
		else:
			desc = desc.replace("10%", str(vol*100) + "%")
			
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1012(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	
	

func active_item_1013(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1013(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("+$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $10.")
	if mybutton != null:
		desc =  ("+$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $10.")
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_1013(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	





func active_item_1014(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1014(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n+3% PRICE.\n\nIF ADJACENT TO AN INVESTOR OR A BIRD, PRICE +7% INSTEAD.")
	
	if mybutton != null:
		var vol = ((0.03) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		var vol2 = ((0.07) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+3", str(vol*100))
			desc = desc.replace("+7", str(vol2*100))
		else:
			desc = desc.replace("3", str(vol*100))
			desc = desc.replace("7", str(vol2*100))

		if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1014(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1015(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1015(mainscreen: main = null, mybutton = null) -> String:
	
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
	
	
	var desc = ("UNCOMMON\n\n+xxx% PRICE.\n\nEFFECT INCREASES BY +1% FOR EACH MONKEY CARD IN DECK.")
	
	
		
	if mybutton != null:
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+xxx", str(vol*100))
		else:
			desc = desc.replace("xxx", str(vol*100))

		if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	
	else:
		
		if vol < 0:
			desc = desc.replace("+xxx", str(vol*100))
		else:
			desc = desc.replace("xxx", str(vol*100))
		
		
	return desc
	
func on_visible_trigger_1015(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1016(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1016(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\nDOES NOT AFFECT THE PRICE.\n\nTRANSFORM ADJACENT INVESTORS INTO BULL[color=green]:V[/color] CARDS.")
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1016(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


func active_item_1017(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1017(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n+3% PRICE.\n\nGAIN +1 TRIGGER COUNT FOR EACH DISRUPTION CARD QUEUED")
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1017(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	if mybutton.remaining_repeat_count == 0:
		mybutton.effect_already_triggered = false
	

	
func active_item_1018(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1018(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("UNCOMMON\n\n+7% PRICE. THIS CARD HAS NO TYPE.")
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+7", str(vol*100))
		else:
			desc = desc.replace("7", str(vol*100))
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))		
	return desc
	
func on_visible_trigger_1018(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	



func active_item_1019(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1019(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\n+20% PRICE.\n\nHAS 1 IN 2 CHANCE TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("+20", str(vol*100))
		else:
			desc = desc.replace("20", str(vol*100))
		

	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
	return desc
	
func on_visible_trigger_1019(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if randi_range(1,2) == 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


func active_item_1020(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1020(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\nIF CURRENT PRICE IS BELOW $50, +5% PRICE.\n\nEFFECT IS PERMENANTLY DOUBLED EVERY TIME THIS CARD IS TRIGGERED.")
	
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1020(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1021(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1021(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\nGRANT +2 TRIGGER COUNTS TO THE CARD ON THE RIGHT.\n\nTHIS CARD IS DELETED AFTER 5 TRIGGERS.")
	
	if mybutton != null:
		desc = desc.replace("5", str(mybutton.stack))

			
		if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1021(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	


func active_item_1022(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = 0.1

		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1022(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\n+10% PRICE.")
	
	if mybutton != null:
		

		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("+10", str(vol*100))
		else:
			desc = desc.replace("10", str(vol*100))
		
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_1022(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2001(mainscreen: main = null, mybutton = null):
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
		



func setup_desc_2001(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("-10% PRICE.\n\nDOES NOTHING IF QUEUED IN FIRST SLOT.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))

		if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2001(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1

func active_item_2002(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2002(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("-5% PRICE")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
			
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))		
	return desc
	
func on_visible_trigger_2002(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2003(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2003(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("IF ADJACENT TO A BULL, DELETE IT, AND DELETE THIS CARD AS WELL.")
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2003(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2004(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2004(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("-7% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S)")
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
	return desc
	
func on_visible_trigger_2004(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	



func active_item_2005(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2005(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("-xxx% PRICE.\n\nEFFECT MODIFIED BY -1% FOR EACH BEAR CARD QUEUED.")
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2005(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2006(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		mainscreen.rare_shop_chance += 1
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2006(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n-5% PRICE.\n\nPERMANENTLY INCREASE CHANCE TO FIND UNCOMMON AND RARE CARDS ON TRIGGER.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
		
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
	return desc
	
func on_visible_trigger_2006(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func active_item_2007(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2007(mainscreen: main = null, mybutton = null) -> String:

	var temp : float = mainscreen.tokens
	var vol = -(temp / 2)/100
		
	if vol < -0.2:
		vol = -0.2
	elif vol > 0.2:
		vol = 0.2
		
	
	
	var desc = ("UNCOMMON\n\n-xxx% PRICE.\n\nEFFECT MODIFIED BY -0.5% PER OWNED TOKEN.\n(MAX -20%)\n\nGAIN A TOKEN ON TRIGGER.")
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
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
	return desc
	
func on_visible_trigger_2007(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func setup_on_draw_2008(mainscreen: main = null, mybutton: MySkillButton = null):
	if mybutton.stack > 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/newnorm_green.png")

func active_item_2008(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2008(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n-10% PRICE.\n\nEFFECT PERMANENTLY MODIFIED BY +1% AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
			
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2008(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += 1
		if mybutton.stack > 0:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/newnorm_green.png")
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func active_item_2009(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2009(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\n-3% PRICE.\n\nTRANSFORM THE CARD TO THE LEFT INTO A COPY OF THIS CARD")
	if mybutton != null:
		var vol = (-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-3", str(vol*100))
		else:
			desc = desc.replace("-3", "+" + str(vol*100))
			
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))	
	return desc
	
func on_visible_trigger_2009(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



	

func active_item_2010(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2010(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		desc = ("RARE\n\nSET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
			if mybutton.level > 0:
				desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
				desc = desc.replace("aaa", str(mybutton.level))		
			
	return desc
	
func on_visible_trigger_2010(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	

func setup_on_draw_2011(mainscreen: main = null, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(-0.00, -0.10)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	
func active_item_2011(mainscreen: main = null, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
	
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2011(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("-?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN -0% TO -10% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		if vol < 0:
			desc = desc.replace("-?", str(vol*100))
		else:
			desc = desc.replace("-?", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2011(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	



func active_item_2012(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2012(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("-10% PRICE IF PRICE IS OVER $150.\n\nDOES NOTHING OTHERWISE.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2012(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	
	
	
	




func active_item_2013(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2013(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("-$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $20.")
	if mybutton != null:
		desc =  ("-$5 TO PRICE.\n\nTHIS CARD HAS NO EFFECT IF PRICE IS UNDER $20.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
			
	return desc
	
func on_visible_trigger_2013(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2014(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2014(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n-5% PRICE.\n\nIF ADJACENT TO A MONKEY, DELETE IT, AND MODIFY PRICE BY +10% INSTEAD.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
	
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2014(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	






func active_item_2015(mainscreen: main = null, mybutton = null):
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
		
		
		
func setup_desc_2015(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n-15% PRICE.\n\nDELETE ADJACENT BEAR CARDS FROM DECK.\nIF THERE ARE NO ADJACENT BEAR CARDS, DELETE ITSELF.")
	if mybutton != null:
		var vol = (-0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
	
		if vol < 0:
			desc = desc.replace("-15", str(vol*100))
		else:
			desc = desc.replace("-15", "+" + str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2015(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	







func active_item_2016(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2016(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\n-7.5% PRICE.\n\nON EVERY TRIGGER, ALL MONKEYS IN QUEUE RECEIVE A TEMPORARY +1.5X BUFF TO THEIR EFFECTS.")
	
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
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2016(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2017(mainscreen: main = null, mybutton = null):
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
		
		
		
func setup_desc_2017(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("UNCOMMON\n\nIF ADJACENT TO AN INVESTOR, ADD A COPY OF THIS CARD INTO THE DECK.\n\nOTHERWISE, DO NOTHING.")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2017(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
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
			
			mainscreen.current_trash_deck[str(newkey)] = {
				"index": 2017,
				"stack": mybutton.stack,
				"tags": {},
				"level": mybutton.level
			}	
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2018(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2018(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-5% PRICE.\n\nTHIS CARD IS CONSIDERED TO HAVE ALL TYPES.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("-5", "+" + str(vol*100))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2018(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2019(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
func setup_desc_2019(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\n-20% PRICE.\n\nHAS 1 IN 2 CHANCE TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		if vol < 0:
			desc = desc.replace("-20", str(vol*100))
		else:
			desc = desc.replace("-20", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2019(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if randi_range(1,2) == 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2020(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
func setup_desc_2020(mainscreen: main = null, mybutton = null) -> String:
	var desc = ("RARE\n\n-10% PRICE.\n\nON 5TH TRIGGER, DELETE THIS CARD AND DUPLICATE A RANDOM PERK.")
	if mybutton != null:
		var vol = (-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		("RARE\n\n-10% PRICE.\n\nON 5TH TRIGGER, DELETE THIS CARD AND DUPLICATE A RANDOM PERK.(WILL ACTIVATE IN xxx TRIGGERS)")

		if vol < 0:
			desc = desc.replace("-10", str(vol*100))
			desc = desc.replace("xxx", str(mybutton.stack))
		else:
			desc = desc.replace("-10", "+" + str(vol*100))
			desc = desc.replace("xxx", str(mybutton.stack))
			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
func on_visible_trigger_2020(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	





func active_item_2021(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		

		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2021(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\nAFTER TRIGGERING, PERMENANTLY TRANSFORM INTO THE CARD ON THE LEFT")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
	
func on_visible_trigger_2021(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1









func active_item_2022(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_2022(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("RARE\n\n-30% PRICE.\n\nHAS 1 IN 3 CHANCE TO TRANSFORM INTO SWAN BEFORE TRIGGERING.\nSWAN MODIFIES PRICE BY +10%")
	
	if mybutton != null:
		

		var vol = (-0.3 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if vol < 0:
			desc = desc.replace("-30", str(vol*100))
		else:
			desc = desc.replace("-30", "+" + str(vol*100))
	
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			
	return desc
	
	
func on_visible_trigger_2022(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_1101(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
#		var target_price : float = mainscreen.current_price + (10 * mainscreen.card_modif_mult)
#		var vol = ((target_price/mainscreen.current_price)-1)
#
#		mainscreen.new_stock.base_volatility =vol
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
#
		mainscreen.new_stock.base_volatility = mainscreen.current_price + 10
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2129)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		
func setup_desc_1101(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("MODIFY PRICE BY +$10.\n\nTHIS CARD IS DELETED AFTER 3 TRIGGER(S).")
	if mybutton != null:
		desc =  tr("MODIFY PRICE BY +$10.\n\nTHIS CARD IS DELETED AFTER 3 TRIGGER(S).")
		
		
		var vol = (10 * mybutton.price_modifier_mult)
		vol = snappedf(vol, 0.01)
		
		if vol >= 0:
			desc = desc.replace("10", loc_numbers(str(vol)))
		else:
			desc = desc.replace("10", loc_numbers(str(abs(vol))))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	if mainscreen != null:
		return desc
	else:
		return desc
	
func on_visible_trigger_1101(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


func active_item_1102(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1102(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+5% PRICE.")
	if mybutton != null:
		var vol = (0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+5", loc_numbers(str(vol*100)))
			#desc = desc.replace("+6", loc_numbers(str(vol*200)) + "%")
		else:
			desc = desc.replace("5", loc_numbers(str(vol*100)))
			#desc = desc.replace("6%", loc_numbers(str(vol*200)) + "%")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1102(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	




func active_item_1103(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.current_price <= 100:
			mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
		else:
			#mainscreen.new_stock.base_volatility = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			mainscreen.new_stock.base_volatility = (-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1103(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IF PRICE IS UNDER $100, +10% PRICE.\n\nOTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)

		desc = desc.replace("+10", "+" + loc_numbers(str(abs(vol*100))))
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1103(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	



func setup_on_draw_1104(mainscreen: main = null, mybutton: MySkillButton = null):
	if mybutton.stack < 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/surfer_nega.png")


func active_item_1104(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var vol = (mybutton.stack)/100

		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1104(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+10% PRICE.\n\nIF PRICE IS OVER $100 AFTER TRIGGERING, PERMANENTLY MODIFY THIS CARD'S EFFECT BY -2%.\n(MAX: -30%)")
	if mybutton != null:
		
		var vol = (mybutton.stack)/100
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+10%", loc_numbers(str(vol*100)) + "%")
		else:
			desc = desc.replace("10%", loc_numbers(str(vol*100)) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1104(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		if mainscreen.current_price >= 100:
			if mybutton.stack > -30:
				mybutton.stack -= 2
#		else:
#			mybutton.stack -= 1
		
		if mybutton.stack < 0:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/surfer_nega.png")
			mybutton.mycolor = "RED"
		else:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/surfer.png")
			mybutton.mycolor = "GREEN"
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	




func active_item_1105(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		#var index = mybutton.get_index()
		#var temp_stack:float = 0.0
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
#		var n = 0
#		for x in mainscreen.queued_skills.get_child_count():
#			if n != mybutton.get_index():
#				var target = mainscreen.queued_skills.get_child(n)
#				if target.id.has(4) and target.remove_queued == false:
#					temp_stack += 1
#					target.deactivate = true
#			n += 1
		
		
		var ori = 0.04
		
		for x in mybutton.stack:
			ori *= 2
			
		var basevol : float =(ori + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
				
		mainscreen.new_stock.base_volatility = basevol
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1105(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+4% PRICE.\n\nIF THERE IS AT LEAST xxx OTHER INVESTOR IN QUEUE, DELETE ALL INVESTORS AND PERMANENTLY DOUBLE THIS CARD'S EFFECT.\nTHEN, INCREASE THE AMOUNT OF INVESTOR CARDS NEEDED TO UPGRADE THIS CARD BY +1.")
	
	if mybutton != null:
		var ori = 0.04
		
		for x in mybutton.stack - 1:
			ori *= 2
		
		var vol : float = (ori + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+4", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("4", loc_numbers(str(vol*100)))
		
		desc = desc.replace("xxx", loc_numbers(str(mybutton.stack)))

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	else:
		desc = desc.replace("xxx", loc_numbers(str(1)))
		
	return desc
	
	
func on_visible_trigger_1105(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var n = 0
		
		
		var investor_count = 0
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton and x != mybutton:
				var target = x
				if target.is_eternal == false and target.id.has(4) and target.remove_queued == false:
					
					investor_count += 1
					
		
		if investor_count >= mybutton.stack:
			mybutton.stack += 1
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x != mybutton:
					var target = x
					if target.is_eternal == false and target.id.has(4) and target.remove_queued == false:
						
						mainscreen.removed_card.emit()
						target.remove_queued = true
						mainscreen.full_deck.erase(str(target.mydictkey))
					
						target.animation_player.play("inactive_bounce")
					
		
		

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1106(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		var vol = -0.15
			
#		for x in mybutton.stack:
#			vol *= 2
		
#		if mainscreen.current_price < 10:		
#			var n = 0
#
#
#			for x in mainscreen.queued_skills.get_child_count():
#				var target = mainscreen.queued_skills.get_child(n)
#				if target is MySkillButton:
#					target.price_modifier_mult += 0.5
#
#				n += 1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1106(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("-15% PRICE.")
	
	if mybutton != null:
		
		var vol : float = -0.15
		
#		for x in mybutton.stack:
#			vol *= 2
				
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		
		if vol < 0:
			desc = desc.replace("-15", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-15", "+" + loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1106(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		if mainscreen.current_price < 10:
#			mybutton.stack += 2
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func setup_on_draw_1107(mainscreen: main = null, mybutton: MySkillButton = null):
	mybutton.is_eternal = true
	

func active_item_1107(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1107(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("BUY MAXIMUM AMOUNT OF SHARES POSSIBLE. IF OWNING NEGATIVE AMOUNT OF SHARES, BUY THEM BACK INSTEAD.\n\n(THIS CARD CANNOT BE DELETED OR TRANSFORMED)")
	
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	


func on_visible_trigger_1107(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var amount = floori((mainscreen.balance + mainscreen.negative_buy_limit) / mainscreen.current_price)
		if mainscreen.share_stack < 0:
			amount = -(mainscreen.share_stack)
			if mainscreen.gain_percent >= 0:
				mainscreen.newday_animation.play("ScreenShake_Green")
				mainscreen.sell_positive.play()
			else:
				mainscreen.newday_animation.play("ScreenShake")
				mainscreen.sell_negative.play()
		
			mainscreen.share_stack += amount
			
			mainscreen.balance -= amount * mainscreen.current_price
			
			
		else:
			mainscreen.day_start_grand_total = mainscreen.share_stack *mainscreen.current_price + mainscreen.balance
			
			
			mainscreen.balance -= amount * mainscreen.current_price
			
			
			mainscreen.share_stack += amount
			
			
			
			
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	


func active_item_1108(mainscreen: main = null, mybutton = null):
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
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1108(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("IF QUEUED IN FIRST SLOT, PRICE +10%.\n\nOTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	
func on_visible_trigger_1108(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	





func active_item_1109(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1109(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("BUY EXTRA SHARES EQUAL TO 10% OF SHARE AMOUNT HELD.\n\nSHARES WILL BE BOUGHT EVEN IF BALANCE IS INSUFFICIENT.")
	
#	if mybutton != null:
#		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#		vol = snappedf(vol, 0.01)
#		if vol < 0:
#			desc_text = desc_text.replace("+10", str(vol*100))
#		else:
#			desc_text = desc_text.replace("10", str(vol*100))
#
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	


func on_visible_trigger_1109(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var stack : float = mainscreen.share_stack
		
		var amount = roundi(stack/10)
		
		
		mainscreen.balance -= amount * mainscreen.current_price
		mainscreen.share_stack += amount
		
		
		
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	



func active_item_1110(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0.01
		
#		if mybutton.get_index() != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(0) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#
#
#		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
#			if mainscreen.queued_skills.get_child(index+1).id.has(0) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1110(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("PRICE +xxx%\n\nIF QUEUED IN ONE OF FIRST THREE SLOTS, GIVE +1 TRIGGER COUNT TO THE CARD ON THE RIGHT.")
	if mybutton != null:
		var vol = (0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))
	
	
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
	else:
		desc = desc.replace("xxx", "1")
		
		
	return desc
	
func on_visible_trigger_1110(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var is_adjacent = false
		
#		if mybutton.get_index() != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(2) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				is_adjacent = true
#
#		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
#			if mainscreen.queued_skills.get_child(index+1).id.has(2) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				is_adjacent = true
#
#
#		if is_adjacent == true:
#
			
		if mybutton.get_index() <= 2:
			if mainscreen.queued_skills.get_child_count() > index+1:
				mainscreen.queued_skills.get_child(index+1).remaining_repeat_count += 1
	
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1111(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		var index = mybutton.get_index()
		
#		if index + 1 != mainscreen.queued_skills.get_child_count():
#			mainscreen.queued_skills.get_child(index+1).deactivate = true
#
			
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1111(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("BUY EXTRA SHARES EQUAL TO THE SHARE AMOUNT HELD, EVEN IF BALANCE IS INSUFFICIENT.\n\nTHEN, SHUFFLE ALL OTHER CARD'S POSITIONS.")
	
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	


func on_visible_trigger_1111(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var amount : float = mainscreen.share_stack
		
		var total : float = mainscreen.total_assets + mainscreen.balance
		
		mainscreen.share_stack += amount
		
		mainscreen.balance -= amount * mainscreen.current_price
		
		
		mainscreen.balance = total - mainscreen.total_assets
	
		var n = 0
		var start_pos = mybutton.get_index()
		
		for x in mainscreen.queued_skills.get_children():
			if x != mybutton and x is MySkillButton:
				x.animation_player.play("inactive_bounce")
				
				var targetloc = randi_range(0, mainscreen.queued_skills.get_child_count() - 1)
				
				while targetloc == mybutton.get_index():
					targetloc = randi_range(0, mainscreen.queued_skills.get_child_count() - 1)
				
				mainscreen.queued_skills.move_child(x, targetloc)
		
		mainscreen.queued_skills.move_child(mybutton, start_pos)
		
		mainscreen.hide_combos_visualy()
		mainscreen.show_combos_visually()
	
	#			if target.remove_queued == false:
	#				mainscreen.remove_skill(target, true)
	#				target.deactivate = false
	#

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	





#func active_item_1112(mainscreen: main = null, mybutton = null):
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#
##		if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
#		if mybutton.get_index() != 0:
#			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
#
#
#		var ind = 0
#		var temp_counter: float = 0
#
#		for x in mainscreen.full_deck.keys().size():
#			var targetkey = mainscreen.full_deck.keys()[ind]
#			var targetindex = mainscreen.full_deck[targetkey]["index"]
#			if targetindex == 1112:
#				temp_counter -= 0.02
#
#			ind += 1
#
#		var vol: float = 0
#
#		vol = vol + temp_counter
#
#		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#
#		#mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
#
#	else:
#		mainscreen.new_stock.base_volatility = 0
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
#
#
#func setup_desc_1112(mainscreen: main = null, mybutton = null) -> String:
#	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("-0% PRICE.\nEFFECT MODIFIED BY -2% FOR EACH COPY OF THIS CARD IN DECK.\n\nTRANSFORM THE CARD TO THE LEFT INTO A COPY OF THIS CARD")
#
#
#	if mybutton != null:
#		var ind = 0
#		var temp_counter: float = 0
#
#		for x in mainscreen.full_deck.keys().size():
#			var targetkey = mainscreen.full_deck.keys()[ind]
#			var targetindex = mainscreen.full_deck[targetkey]["index"]
#			if targetindex == 1112:
#				temp_counter -= 0.02
#
#			ind += 1
#
#		var vol: float = 0
#
#		vol = vol + temp_counter
#
#		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#
#		vol = snappedf(vol, 0.001)
#
#		if vol < 0:
#			desc = desc.replace("-0", str(vol*100))
#		else:
#			desc = desc.replace("-0", "+" + str(vol*100))
#
#
#	if mybutton != null:
#		if mybutton.level > 0:
#			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
#
#	return desc
#
#func on_visible_trigger_1112(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
##	if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
##		var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()+1)
##		target.setup_button()
##
#	check_signal(mainscreen,mybutton)
#
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		if mybutton.get_index() != 0:
#			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
#
#			if target.is_eternal == false:
#				target.myindex = 1112
#				target.stack = mybutton.stack
#
#				target.setup_button(true)
#
#				mainscreen.full_deck.erase(str(target.mydictkey))
#
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": 1112,
#					"stack": mybutton.stack,
#					"tags": {},
#					"level": mybutton.level
#				}
#
#
#				#if target.skill_thumbnail.texture != mybutton.skill_thumbnail.texture:
#					#mainscreen.play_stop_audio.play()
#
#				target.mydictkey = str(randomnewkey)
#
#				target.setup_button()
#				target.remove_queued = false
#
#
#	if mybutton.scale.x < 3:
#		mybutton.scale *= 1.1
#	mybutton.play_bounce()
#	mybutton.has_triggered_for += 1




func active_item_1112(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		
		var vol : float = -0.0
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1112(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("+0 TOKENS.\nRECEIVE TOKENS EQUAL TO THE AMOUNT OF CARDS SELECTED IN THE PREVIOUS SELECTION.\n\nTHIS CARD CAN GIVE TOKENS ONLY ONCE EACH DAY.")
	
	if mybutton != null:
		
		desc = desc.replace("+0", "+" + loc_numbers(str(mainscreen.cards_selected_prevday)))
		
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				if target.id.has(2):
#					totalt += 1
#					#target.animation_player.play("inactive_bounce")
#			n += 1
#
#
#		desc = desc.replace("+1", "+" + str(totalt))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1112(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += mainscreen.cards_selected_prevday
		
		
#		var n = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				if target.id.has(2):
#					mainscreen.tokens += 1
#					target.animation_player.play("inactive_bounce")
#			n += 1

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





	
func setup_on_draw_1113(mainscreen: main = null, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(0.01, 0.08)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	if mybutton.view_only == false:
		mybutton.animation_player.play("inactive_bounce")
	
	
func active_item_1113(mainscreen: main = null, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1113(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN +1% TO +8% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+?", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("?", loc_numbers(str(vol*100)))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
func on_visible_trigger_1113(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	





func active_item_1114(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0.01
		

		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1114(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+1% PRICE.\n\nADD A COPY OF ADJACENT MONKEY CARDS THAT IS NOT NAMED MATING SEASON, INTO THE DECK.\n\n(COPIED CARDS WILL BE ADDED TO THE DISCARD PILE.)")
	var vol = 0.01
	

	if mybutton != null:
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
				desc = desc.replace("+1", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("1", loc_numbers(str(vol*100)))
			desc = desc.replace("aaa", str(mybutton.level))
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
	return desc
	
func on_visible_trigger_1114(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		print("ttttriger 1114 11")
		if mybutton.get_index() != 0:
			print("ttttriger 1114 12")
			if mainscreen.queued_skills.get_child(index-1).id.has(8) and mainscreen.queued_skills.get_child(index-1).remove_queued == false and mainscreen.queued_skills.get_child(index+1).myindex != 1114:
				print("ttttriger 1114 13")
				var target1 = mainscreen.queued_skills.get_child(index-1)
				if target1.remove_queued == false:
					print("ttttriger 1114 14")
					target1.animation_player.stop()
					target1.animation_player.play("inactive_bounce")
					
					var newkey = randi_range(1,10000)
			
					while mainscreen.full_deck.keys().has(str(newkey)):
						newkey = randi_range(1,10000)
					
					mainscreen.full_deck[str(newkey)] = {
						"index": target1.myindex,
						"stack": target1.stack,
						"tags": target1.tags,
						"level": mybutton.level
					}	
					
					mainscreen.current_trash_deck[str(newkey)] = {
						"index": target1.myindex,
						"stack": target1.stack,
						"tags": target1.tags,
						"level": mybutton.level
					}	
					
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			print("ttttriger 1114 22")
			if mainscreen.queued_skills.get_child(index+1).id.has(8) and mainscreen.queued_skills.get_child(index+1).remove_queued == false and mainscreen.queued_skills.get_child(index+1).myindex != 1114:
				print("ttttriger 1114 23")
				var target1 = mainscreen.queued_skills.get_child(index+1)
				if target1.remove_queued == false:
					print("ttttriger 1114 24")
					target1.animation_player.play("inactive_bounce")
					var newkey = randi_range(1,10000)
			
					while mainscreen.full_deck.keys().has(str(newkey)):
						newkey = randi_range(1,10000)
					
					mainscreen.full_deck[str(newkey)] = {
						"index": target1.myindex,
						"stack": target1.stack,
						"tags": target1.tags,
						"level": mybutton.level
					}	
					
					mainscreen.current_trash_deck[str(newkey)] = {
						"index": target1.myindex,
						"stack": target1.stack,
						"tags": target1.tags,
						"level": mybutton.level
					}	
			


	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1115(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		
		if mybutton.get_index() != 0:
			var index = mybutton.get_index()
			var target_skill: MySkillButton = mainscreen.queued_skills.get_child(index-1)
			if target_skill.id.has(8) and target_skill.myindex != 1115:
				mybutton.remaining_repeat_count += 1
		
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
			
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1115(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF THE CARD ON THE LEFT HAS A MONKEY TYPE, PERMANENTLY TRANSFORM INTO THE CARD ON THE LEFT.\n\nTHIS CARD WILL RETRIGGER AFTER IT HAS TRANSFORMED.")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_1115(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		
		
		if mybutton.get_index() != 0:
			var target_skill: MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
			
			if target_skill.id.has(8):
				mainscreen.full_deck.erase(mybutton.mydictkey)
				
				var index = mybutton.get_index()
				
				var randomnewkey = randi_range(1,10000)
							
				while mainscreen.full_deck.has(str(randomnewkey)):
					randomnewkey = randi_range(1,10000)
				
				#var new_stack = mainscreen.queued_skills.get_child(index-1).stack
				
		
				#var target_skill: MySkillButton = mainscreen.queued_skills.get_child(index-1)
				
				mainscreen.full_deck[str(randomnewkey)] = {
					"index": target_skill.myindex,
					"stack": target_skill.stack,
					"tags": {},
					"level": target_skill.level,
				}
				
				mybutton.mydictkey = str(randomnewkey)
				mybutton.myindex = target_skill.myindex
				mybutton.level = target_skill.level
				
				mybutton.setup_button()
				
				mybutton.temp_stack = target_skill.temp_stack
				mybutton.stack = target_skill.stack
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




#
#
#func active_item_1115(mainscreen: main = null, mybutton = null):
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		var index = mybutton.get_index()
#
#
#		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
#
#
#	else:
#		mainscreen.new_stock.base_volatility = 0
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
#
#
#func setup_desc_1115(mainscreen: main = null, mybutton = null) -> String:
#	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("TRANSFORM ADJACENT NON-MONKEY CARDS INTO RANDOM COMMON OR UNCOMMON MONKEY CARDS.")
#	if mybutton != null:
#		if mybutton.level > 0:
#			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
#
#	return desc
#
#
#
#func on_visible_trigger_1115(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
#	check_signal(mainscreen,mybutton)
#
#	var monkey_list = [1113,1114,1115,1116,2113,2132,2114]
#
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		var index = mybutton.get_index()
#
#		if mainscreen.queued_skills.get_child_count() > index+1 and mainscreen.queued_skills.get_child(index+1).id.has(8) == false:
#
#			var new_target = monkey_list.pick_random()
#
#			mainscreen.queued_skills.get_child(index+1).myindex = new_target
#
#
#			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
#			var randomnewkey = randi_range(1,10000)
#
#			while mainscreen.full_deck.has(str(randomnewkey)):
#				randomnewkey = randi_range(1,10000)
#
#			mainscreen.full_deck[str(randomnewkey)] = {
#				"index": new_target,
#				"stack": 0,
#				"tags": {},
#				"level": mainscreen.queued_skills.get_child(index+1).level
#			}
#			mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
#
#			mainscreen.queued_skills.get_child(index+1).deactivate = false
#			mainscreen.queued_skills.get_child(index+1).remove_queued = false
#			mainscreen.queued_skills.get_child(index+1).price_modifier_mult = 1
#			mainscreen.queued_skills.get_child(index+1).price_modifier_add = 0
#
#			mainscreen.queued_skills.get_child(index+1).setup_button()
#			#mainscreen.play_stop_audio.play()
#
#		if index != 0  and mainscreen.queued_skills.get_child(index-1).id.has(8) == false:
#			var new_target = monkey_list.pick_random()
#
#
#			mainscreen.queued_skills.get_child(index-1).myindex = new_target
#
#
#			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
#			var randomnewkey = randi_range(1,10000)
#
#			while mainscreen.full_deck.has(str(randomnewkey)):
#				randomnewkey = randi_range(1,10000)
#
#			mainscreen.full_deck[str(randomnewkey)] = {
#				"index": new_target,
#				"stack": 0,
#				"tags": {},
#				"level": mainscreen.queued_skills.get_child(index-1).level,
#			}
#
#			mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
#
#			mainscreen.queued_skills.get_child(index-1).deactivate = false
#			mainscreen.queued_skills.get_child(index-1).remove_queued = false
#			mainscreen.queued_skills.get_child(index-1).price_modifier_mult = 1
#			mainscreen.queued_skills.get_child(index-1).price_modifier_add = 0
#
#			mainscreen.queued_skills.get_child(index-1).setup_button()
#			#mainscreen.play_stop_audio.play()
#
#	if mybutton.scale.x < 3:
#		mybutton.scale *= 1.1
#	mybutton.play_bounce()
#	mybutton.has_triggered_for += 1
#



func active_item_1116(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var vol = 0.00
		var temp_counter = 0
		
		
		var ind = 0
		for x in mainscreen.full_deck.keys().size():
			var targetkey = mainscreen.full_deck.keys()[ind]
			var targetindex = mainscreen.full_deck[targetkey]["index"]
			if ItemDic.norm_items[str(targetindex)]["id"].has(8) == true:
				temp_counter += 0.005
			ind += 1

#		for x in mainscreen.full_deck.keys().size():
#			var targetkey = mainscreen.full_deck.keys()[ind]
#			var targetindex = mainscreen.full_deck[targetkey]["index"]
#			#if ItemDic.norm_items[str(targetindex)]["id"].has(8) == true:
#			temp_counter += 0.002
#
#			ind += 1
		
		var n = 0
		var target_monkeys = []
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.remove_queued == false:
					target_monkeys += [target]
				
			n += 1
		
		
		if target_monkeys.size() > 0:
			mybutton.temp_stack = target_monkeys.pick_random().get_index()
		else:
			mybutton.temp_stack = 999
			
		vol = vol + temp_counter
	
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1116(mainscreen: main = null, mybutton = null) -> String:
	
	var vol = 0.00
	var temp_counter = 0

	
	var ind = 0
	if mainscreen != null:
		for x in mainscreen.full_deck.keys().size():
			var targetkey = mainscreen.full_deck.keys()[ind]
			var targetindex = mainscreen.full_deck[targetkey]["index"]
			if ItemDic.norm_items[str(targetindex)]["id"].has(8) == true:
				temp_counter += 0.005
			
			ind += 1
		
	vol = vol + temp_counter
	
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +0.5% FOR EACH MONKEY CARD IN WHOLE DECK.\n\nDELETE A RANDOM CARD IN QUEUE AFTER TRIGGERING.")
	
	
		
	if mybutton != null:
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol *= 100
		vol = snappedf(vol, 0.1)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol)))
#			desc = desc.replace("aaa", str(mybutton.level))
#		if mybutton.level > 0:
#			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
#

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	
	else:
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))
		
		
	return desc
	
func on_visible_trigger_1116(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var n = 0
		
		if mybutton.temp_stack != 999:
		
			var target = mainscreen.queued_skills.get_child(mybutton.temp_stack)
			
			if target.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				target.remove_queued = true
				mainscreen.full_deck.erase(str(target.mydictkey))
			
				target.animation_player.play("inactive_bounce")
				#ybutton.stack += 1
				

			
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1117(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1117(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("TRANSFORM ALL QUEUED NON-MONKEY CARDS INTO CHAMP CARDS, THAT CHANGES THE PRICE BY A RANDOM AMOUNT BETWEEN +1% TO +8%.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1117(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	var monkey_list = [1113]
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1 and mainscreen.queued_skills.get_child(index+1).id.has(8) == false:
			pass
		
		var n = 0
		
		for x in mainscreen.queued_skills.get_child_count():
			var change_target = mainscreen.queued_skills.get_child(n)
			var new_target = monkey_list.pick_random()
			
			if change_target is MySkillButton:
				if change_target.id.has(8) == false and change_target.is_eternal == false:
					change_target.myindex = new_target
					
					
					mainscreen.full_deck.erase(str(change_target.mydictkey))
					var randomnewkey = randi_range(1,10000)
					
					while mainscreen.full_deck.has(str(randomnewkey)):
						randomnewkey = randi_range(1,10000)
					
					mainscreen.full_deck[str(randomnewkey)] = {
						"index": new_target,
						"stack": 0,
						"tags": {},
						"level": change_target.level
					}
					change_target.mydictkey = str(randomnewkey)
					
					change_target.temp_stack = snappedf(randf_range(0.01,0.08), 0.01)
					change_target.stack = change_target.temp_stack * 100
					change_target.deactivate = false
					change_target.remove_queued = false
					change_target.price_modifier_mult = 1
					change_target.price_modifier_add = 0
					
					change_target.setup_button()
					#mainscreen.play_stop_audio.play()
					
			n += 1
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1118(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1118(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+1% PRICE.\nGAIN +1 TOKENS.")
	if mybutton != null:
		var vol = (0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+1%", loc_numbers(str(vol*100)) + "%")
		else:
			desc = desc.replace("1%", loc_numbers(str(vol*100)) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1118(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1119(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		if mainscreen.tokens >= 10:
			mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1119(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IF HOLDING 10 OR MORE TOKENS, PRICE +8%. OTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+8", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("+8", "+" + loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1119(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1120(mainscreen: main = null, mybutton = null):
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
		
		
func setup_desc_1120(mainscreen: main = null, mybutton = null) -> String:
	
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-xxx% PRICE.\n\nEFFECT MODIFIED BY -0.5% PER OWNED TOKEN.\n(MAX -20%)\n\nGAIN A TOKEN ON TRIGGER.")
	
	if mybutton != null:
		var temp : float = mainscreen.tokens
		var vol = -(temp / 2)/100
			
		if vol < -0.2:
			vol = -0.2
		elif vol > 0.2:
			vol = 0.2
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol <= 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
			#desc = desc.replace("yyy", str(vol*50))
			
		else:
			desc = desc.replace("xxx", "+" + loc_numbers(str(vol*100)))
			#desc = desc.replace("yyy", str(vol*50))
			
		#desc = desc.replace("yyy", str(mybutton.stack/2))

	else:
		desc = desc.replace("xxx", loc_numbers(str(0)))
		#desc = desc.replace("yyy", str(0))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1120(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.tokens += 1
		
#		else:
#			mainscreen.tokens = 0
#			if mybutton.remove_queued == false:
#				mainscreen.removed_card.emit()
#				#mainscreen.play_stop_audio.play()
#			mybutton.remove_queued = true
#			mainscreen.full_deck.erase(str(mybutton.mydictkey))
#
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1121(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false and mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false and mainscreen.queued_skills.get_child(index+1).is_eternal == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
			

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1121(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("DELETE ADJACENT BIRDS.\nGAIN +5 TOKENS FOR EACH BIRD DELETED THIS WAY.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1121(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(3) and mainscreen.queued_skills.get_child(index-1).remove_queued == false and mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.tokens += 5
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(3) and mainscreen.queued_skills.get_child(index+1).remove_queued == false and mainscreen.queued_skills.get_child(index+1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					mainscreen.tokens += 5
					
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				
				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1122(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var vol = 0.00
		var temp_counter : float = mainscreen.tokens
		temp_counter /= 2

		
		vol = vol + (temp_counter/100)
	
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1122(mainscreen: main = null, mybutton = null) -> String:
	
	var vol = 0.00
	


	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +0.5% FOR EACH TOKEN.\n\nLOSE ONE THIRD OF THE TOKENS AFTER TRIGGERING.")
	
	
		
	if mybutton != null:
		var temp_counter : float = mainscreen.tokens
		temp_counter /= 2
		
		vol = vol + (temp_counter/100)
	
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	else:

		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))
		
		
	return desc
	
func on_visible_trigger_1122(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var tem : float = mainscreen.tokens
		
		tem /= 3
		tem = roundi(tem)
		
		mainscreen.tokens -= tem
			
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1124(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1124(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+8% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S).")
	#desc = desc.replace("+7%", "+8%")
	
	if mybutton != null:
		var vol = (0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+8", loc_numbers(str(vol*100)))
			desc = desc.replace("3", loc_numbers(str(mybutton.stack)))
		else:
			desc = desc.replace("8", loc_numbers(str(vol*100)))
			desc = desc.replace("3", loc_numbers(str(mybutton.stack)))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1124(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_delete_1125(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if randi_range(1,5) == 1:
		mainscreen.tokens += 12
		mainscreen.cash_perk_sfx.play()
	

func active_item_1125(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1125(mainscreen: main = null, mybutton = null) -> String:
	
	#var desc = tr("DOES NOTHING.\n\nDELETED FROM DECK AFTER TRIGGERING.")
	var desc = tr("DELETED FROM DECK AFTER TRIGGERING.\n\n1 IN 5 CHANCE TO GIVE +12 TOKENS WHEN THIS CARD IS DELETED.")
	
	if mybutton != null:
		var vol = (0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+7", loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
		else:
			desc = desc.replace("7", loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1125(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1126(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:
			mainscreen.queued_skills.get_child(index+1).remaining_repeat_count += 2
			
		
	else: 
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1126(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("GRANT +2 TRIGGER COUNTS TO THE CARD ON THE RIGHT.\n\nDELETE THIS CARD AND THE CARD TO THE LEFT AFTER TRIGGERING.")
	
	if mybutton != null:
		desc = desc.replace("5", str(mybutton.stack))

			
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1126(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).remove_queued == false and mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
			
				
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true
		

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	








func active_item_1127(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = 0.1
		
		if randi_range(1,mybutton.stack) == 1 and mybutton.temp_stack == 0:
			vol = -0.5
			
			mybutton.temp_stack = 1
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_1127(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+10% PRICE.\n\n1 IN xxx CHANCE FOR THIS CARD TO DELETE ITSELF AND MODIFY PRICE BY -50% INSTEAD.\n\nCHANCE INCREASES EVERY TRIGGER.")
	
	if mybutton != null:
		

		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("10", loc_numbers(str(vol*100)))
	
	if mybutton != null:
		desc = desc.replace("xxx", str(mybutton.stack))
	else:
		desc = desc.replace("xxx", str(20))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_1127(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack -= 1
		
		if mybutton.temp_stack == 1:
			
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
			
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1128(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.new_stock.base_volatility = 0
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(121)]["cost"], ItemDic.norm_items[str(121)]["cost_dir"])
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
				
		
func setup_desc_1128(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("REPEATS ALL CARDS ON THE LEFT OF THIS CARD.\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_1128(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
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
		

		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1129(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1129(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("TRANSFORM ADJACENT CARDS INTO RANDOM RARE CARDS OF ANY TYPE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1129(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	var rare_list = [113,213,1105,1106,1111,1117,1122,1129,1130]
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		if mainscreen.queued_skills.get_child_count() > index+1:
		
			var new_target = rare_list.pick_random()
			
			mainscreen.queued_skills.get_child(index+1).myindex = new_target
			
			
			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
			var randomnewkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": new_target,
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
			var new_target = rare_list.pick_random()
			
			
			mainscreen.queued_skills.get_child(index-1).myindex = new_target
		
			
			mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
			var randomnewkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": new_target,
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
			
			
		print("1129 CHECK 1")
		
#		var n = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var change_target = mainscreen.queued_skills.get_child(n)
#			var new_target = rare_list.pick_random()
#			print("1129 CHECK 2")
#			if change_target is MySkillButton and change_target != mybutton and change_target.is_eternal == false:
#				change_target.myindex = new_target
#				print("1129 CHECK 3")
#
#				mainscreen.full_deck.erase(str(change_target.mydictkey))
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": new_target,
#					"stack": 0,
#					"tags": {},
#					"level": change_target.level
#				}
#				change_target.mydictkey = str(randomnewkey)
#
#				change_target.deactivate = false
#				change_target.remove_queued = false
#				change_target.price_modifier_mult = 1
#				change_target.price_modifier_add = 0
#
#				change_target.setup_button()
#				#mainscreen.play_stop_audio.play()
#
#			n += 1
			
	if randi_range(1,1) == 1:
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
	

	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_1130(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1130(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GIVE PERMANENT +1 TRIGGER COUNT TO ALL CARDS IN QUEUE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1130(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		for target in mainscreen.queued_skills.get_children():
			#var index = mybutton.get_index()
			
			#var target = mainscreen.queued_skills.get_children().pick_random()
			
			if target is MySkillButton == true and target != mybutton:
				
				target.level += 1
				target.remaining_repeat_count += 1
				target.animation_player.play("inactive_bounce")
				mainscreen.full_deck.erase(str(target.mydictkey))
				
				mainscreen.full_deck[str(target.mydictkey)] = {
					"index": target.myindex,
					"stack": target.stack,
					"tags": target.tags,
					"level": target.level
				}
				
				target.setup_button()
				#mainscreen.play_stop_audio.play()
				
	
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true


	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1153(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1153(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("GAIN A RANDOM PILL.\n\nTHIS CARD CAN GIVE UP TO ONLY ONE PILL A DAY.")
	
	if mybutton != null:
		var vol = (-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1153(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
#	var del_targets : Array[pill]
#
#	if mainscreen.all_pill_buttons.size() > 0:
##		for x in mainscreen.all_pill_buttons:
##			if x.myindex == null:
##				del_targets += [x]
##
##		if del_targets.size() == 0:
##			for x in mainscreen.all_pill_buttons:
##				del_targets += [x]
##
##		var target = del_targets.pick_random()
##
##		target.audio_pill_delete.play()
##
##		mainscreen.all_pill_indexes.erase(target.myindex)
##		mainscreen.all_pill_buttons.erase(target)
##
##		target.queue_free()
#


	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		for x in 1:
			var target = PillsDic.norm_item_pool.pick_random()
			
			if randi_range(1, 133) == 1:
				target = PillsDic.uncommon_pill_pool.pick_random()
			
			if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
				mainscreen.add_new_pill(int(target))
		
		mybutton.deactivate = true
		
#		mainscreen.removed_card.emit()
#		#mainscreen.play_stop_audio.play()
#		mybutton.animation_player.play("inactive_bounce")
#		mybutton.remove_queued = true
#		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1154(mainscreen: main = null, mybutton = null):

	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
	
		
func setup_desc_1154(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("+4 TOKENS.\n\nALL CARDS' PRICE MODIFYING EFFECTS ARE PERMANENTLY DEBUFFED BY -0.04X")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1154(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.card_modif_mult -= 0.04
		mainscreen.tokens += 4
	

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2101(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
#		var target_price : float = mainscreen.current_price - (10 * mainscreen.card_modif_mult)
#
#		if target_price < 1:
#			if mainscreen.current_price > 1:
#				target_price = 1
#			else:
#				target_price = mainscreen.current_price
#
#		var vol = ((target_price/mainscreen.current_price)-1)
#
#		mainscreen.new_stock.base_volatility =vol
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
#

		mainscreen.new_stock.base_volatility = mainscreen.current_price - 10
		
		if mainscreen.current_price < 1:
			mainscreen.new_stock.base_volatility = mainscreen.current_price
		elif mainscreen.current_price - 10 < 1:
			mainscreen.new_stock.base_volatility = 1
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2129)]["cost_dir"])
		
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		
func setup_desc_2101(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("MODIFY PRICE BY -$10.\nTHIS CARD CANNOT SET PRICE TO BELOW $1.\n\nTHIS CARD IS DELETED AFTER 3 TRIGGER(S).")
	if mybutton != null:
		desc =  tr("MODIFY PRICE BY -$10.\nTHIS CARD CANNOT SET PRICE TO BELOW $1.\n\nTHIS CARD IS DELETED AFTER 3 TRIGGER(S).")
		
		var vol = -10 * mainscreen.card_modif_mult
		
		vol = snappedf(vol , 0.01)
		
		if vol >= 0:
			desc = desc.replace("10", loc_numbers(str(vol)))
		else:
			desc = desc.replace("10", loc_numbers(str(abs(vol))))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	if mainscreen != null:
		return desc
	else:
		return desc
		
func on_visible_trigger_2101(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	






func active_item_2102(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2102(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("-5% PRICE.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
			#desc = desc.replace("-6%", str(vol*200) + "%")
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			#desc = desc.replace("-6%", "+" + str(vol*200) + "%")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2102(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	





func setup_on_draw_2103(mainscreen: main = null, mybutton: MySkillButton = null):
	if mybutton.stack > 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/bottom_fisher_green.png")


func active_item_2103(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var vol = (mybutton.stack)/100

		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2103(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-6% PRICE.\n\nIF PRICE IS UNDER $100 AFTER TRIGGERING, PERMANENTLY MODIFY THIS CARD'S EFFECT BY +2%.")
	if mybutton != null:
		
		var vol = (mybutton.stack)/100
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-6", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-6", "+" + loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2103(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		if mainscreen.current_price <= 100:
			mybutton.stack += 2
#		else:
#			mybutton.stack -= 1
		
		if mybutton.stack <= 0:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/bottom_fisher.png")
			mybutton.mycolor = "RED"
		else:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/bottom_fisher_green.png")
			mybutton.mycolor = "GREEN"
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	

#
#
#func active_item_2103(mainscreen: main = null, mybutton = null):
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		var index = mybutton.get_index()
#
#
#		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
#
#		if mainscreen.queued_skills.get_child_count() > index+1 and mainscreen.current_price < 100:
#			mainscreen.queued_skills.get_child(index+1).deactivate = true
#
#		if index != 0  and mainscreen.current_price < 100:
#			mainscreen.queued_skills.get_child(index-1).deactivate = true
#
#	else:
#		mainscreen.new_stock.base_volatility = 0
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
#
#
#func setup_desc_2103(mainscreen: main = null, mybutton = null) -> String:
#	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF PRICE IS UNDER $100, TRANSFORM ADJACENT CARDS INTO RANDOM JUNK CARDS.")
#	if mybutton != null:
#		if mybutton.level > 0:
#			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
#
#	return desc
#
#
#
#func on_visible_trigger_2103(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
#
#	var junk_list = [1124,1125,1126,1127,2122,2123,2124,2125,2126,2127]
#	check_signal(mainscreen,mybutton)
#
#
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		var index = mybutton.get_index()
#
#		if mainscreen.queued_skills.get_child_count() > index+1 and mainscreen.current_price < 100:
#
#			var new_target = junk_list.pick_random()
#
#			if mainscreen.queued_skills.get_child(index+1).is_eternal == false:
#				mainscreen.queued_skills.get_child(index+1).myindex = new_target
#
#
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": new_target,
#					"stack": 0,
#					"tags": {},
#					"level": mainscreen.queued_skills.get_child(index+1).level
#				}
#				mainscreen.queued_skills.get_child(index+1).mydictkey = str(randomnewkey)
#
#				mainscreen.queued_skills.get_child(index+1).deactivate = false
#				mainscreen.queued_skills.get_child(index+1).remove_queued = false
#				mainscreen.queued_skills.get_child(index+1).price_modifier_mult = 1
#				mainscreen.queued_skills.get_child(index+1).price_modifier_add = 0
#
#				mainscreen.queued_skills.get_child(index+1).setup_button()
#				#mainscreen.play_stop_audio.play()
#
#		if index != 0  and mainscreen.current_price < 100:
#			var new_target = junk_list.pick_random()
#
#			if mainscreen.queued_skills.get_child(index-1).is_eternal == false:
#				mainscreen.queued_skills.get_child(index-1).myindex = new_target
#
#
#				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
#				var randomnewkey = randi_range(1,10000)
#
#				while mainscreen.full_deck.has(str(randomnewkey)):
#					randomnewkey = randi_range(1,10000)
#
#				mainscreen.full_deck[str(randomnewkey)] = {
#					"index": new_target,
#					"stack": 0,
#					"tags": {},
#					"level": mainscreen.queued_skills.get_child(index-1).level,
#				}
#
#				mainscreen.queued_skills.get_child(index-1).mydictkey = str(randomnewkey)
#
#				mainscreen.queued_skills.get_child(index-1).deactivate = false
#				mainscreen.queued_skills.get_child(index-1).remove_queued = false
#				mainscreen.queued_skills.get_child(index-1).price_modifier_mult = 1
#				mainscreen.queued_skills.get_child(index-1).price_modifier_add = 0
#
#				mainscreen.queued_skills.get_child(index-1).setup_button()
#				#mainscreen.play_stop_audio.play()
#
#
#
#	if mybutton.scale.x < 3:
#		mybutton.scale *= 1.1
#	mybutton.play_bounce()
#	mybutton.has_triggered_for += 1
#
#
#



func active_item_2104(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
			

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2104(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("DELETE ADJACENT INVESTORS. IF THERE ARE NO ADJACENT INVESTORS, THIS CARD IS DELETED INSTEAD.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2104(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		var has_deleted = false
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
						mainscreen.removed_card.emit()
						#mainscreen.play_stop_audio.play()
					mainscreen.queued_skills.get_child(index-1).remove_queued = true
					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
					
					has_deleted = true
				
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
						mainscreen.removed_card.emit()
						#mainscreen.play_stop_audio.play()
					mainscreen.queued_skills.get_child(index+1).remove_queued = true
					mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
					
					has_deleted = true
			
			
		if has_deleted == false:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
		
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2105(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if mybutton.temp_stack != 5:
			mybutton.temp_stack += 1
				
			if mainscreen.current_price * 0.95 > 100:
				mybutton.remaining_repeat_count += 1
				#mainscreen.queued_tick += 1
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2105(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-5% PRICE.\n\nIF PRICE IS OVER $100 AFTER TRIGGERING, RETRIGGER UP TO FIVE TIMES PER DAY.")
	if mybutton != null:
		var modif_final : float = (-5 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		if modif_final < 0:
			desc = desc.replace("-5", loc_numbers(str(modif_final)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(modif_final)))
		#desc = "" + str(modif_final) + tr("% PRICE")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc


func on_visible_trigger_2105(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

#
#
#func setup_on_draw_2106(mainscreen: main = null, mybutton: MySkillButton = null):
#	mybutton.is_eternal = true


func active_item_2106(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2106(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("IMMEDIATELY EXIT POSITION.\n\nSELL ALL SHARES IF HOLDING ANY, OR BUY BACK ALL SHARES IF SHORTING.")
	
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	


func on_visible_trigger_2106(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var amount = floori((mainscreen.balance + mainscreen.negative_buy_limit) / mainscreen.current_price)
		if mainscreen.share_stack > 0:
			amount = mainscreen.share_stack
			
			if mainscreen.gain_percent >= 0:
				#mainscreen.newday_animation.play("ScreenShake_Green")
				if mainscreen.enable_flash == true:
					mainscreen.newday_animation.play("ScreenShake_Green")
				else:
					mainscreen.newday_animation.play("ScreenShake_Green_lessflash")
					
				mainscreen.sell_positive.play()
			else:				
				if mainscreen.enable_flash == true:
					mainscreen.newday_animation.play("ScreenShake")
				else:
					mainscreen.newday_animation.play("ScreenShake_lessflash")
					
					
				mainscreen.sell_negative.play()
			
				
			mainscreen.share_stack -= amount
			
			mainscreen.balance += amount * mainscreen.current_price
		
		elif mainscreen.share_stack < 0:
			amount = mainscreen.share_stack
			
			if mainscreen.gain_percent >= 0:
				if mainscreen.enable_flash == true:
					mainscreen.newday_animation.play("ScreenShake_Green")
				else:
					mainscreen.newday_animation.play("ScreenShake_Green_lessflash")
					
				mainscreen.sell_positive.play()
			else:
				if mainscreen.enable_flash == true:
					mainscreen.newday_animation.play("ScreenShake")
				else:
					mainscreen.newday_animation.play("ScreenShake_lessflash")
					
				mainscreen.sell_negative.play()
			
				
			mainscreen.share_stack -= amount
			
			mainscreen.balance += amount * mainscreen.current_price
#
#			amount = floori((mainscreen.balance + mainscreen.negative_buy_limit + (mainscreen.share_stack * mainscreen.current_price * 2)) / mainscreen.current_price)
#
#			mainscreen.day_start_grand_total = mainscreen.share_stack *mainscreen.current_price + mainscreen.balance
#
#
#			mainscreen.balance += amount * mainscreen.current_price
#
#
#			mainscreen.share_stack -= amount
			
			
			
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2107(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.get_index() != mainscreen.queued_skills.get_child_count() - 1:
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
		



func setup_desc_2107(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("IF QUEUED IN THE LAST SLOT, PRICE -10%.\n\nDOES NOTHING OTHERWISE.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2107(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2108(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.0
		
		vol = -0.02 * ((mainscreen.queued_skills.get_child_count() - 1) - mybutton.get_index())
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2108(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-xxx% PRICE.\n\nFOR EACH QUEUED CARD TO THE RIGHT OF THIS CARD, EFFECT MODIFIED BY -2%.")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		vol = -0.02 * ((mainscreen.queued_skills.get_child_count() - 1) - mybutton.get_index())
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-xxx", "+" + loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2108(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2109(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = -0.00

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mybutton.temp_stack = 99999
		
#
##			if mainscreen.queued_skills.get_child(mybutton.temp_stack) is MySkillButton == true:
##				while mainscreen.queued_skills.get_child(mybutton.temp_stack).is_eternal == false:
##					mybutton.temp_stack = randi_range(0, mybutton.get_index()-1)
##
##			while mainscreen.queued_skills.get_child(mybutton.temp_stack) is MySkillButton == false:
##				if mainscreen.queued_skills.get_child(mybutton.temp_stack).is_eternal == false:
##					mybutton.temp_stack = randi_range(0, mybutton.get_index()-1)
#
#			mainscreen.queued_skills.get_child(mybutton.temp_stack).deactivate = true
#
#
#			mainscreen.last_used_skill = mybutton.myindex
#			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
#		else:
#			mainscreen.new_stock.base_volatility = 0
#			mainscreen.last_used_skill = mybutton.myindex
#			mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
#
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
			
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2109(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF THERE ARE THREE OR MORE CARDS QUEUED TO THE LEFT OF THIS CARD, DELETE A RANDOM CARD TO THE LEFT.")
	
	if mybutton != null:
		var n = 0
		var vol : float = -0.05
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_2109(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mybutton.temp_stack = 99999
		
		if mybutton.get_index() >= 3:
			var poss_targets : Array[MySkillButton]
			
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x.get_index() < mybutton.get_index():
					if x.is_eternal == false and x.remove_queued == false:
						poss_targets += [x]
			
			
			if poss_targets.size() > 0:
				mybutton.temp_stack = poss_targets.pick_random().get_index()
			
			
		if mybutton.temp_stack != 99999:
			var target = mainscreen.queued_skills.get_child(mybutton.temp_stack)
			
			if target.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				target.remove_queued = true
				mainscreen.full_deck.erase(str(target.mydictkey))
			
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func setup_on_draw_2110(mainscreen: main = null, mybutton: MySkillButton = null):
	if mybutton.stack > 0:
		mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/scale_in_pos.png")

func active_item_2110(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2110(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-10% PRICE.\n\nIF ADJACENT TO A SYSTEM CARD, PERMANENTLY MODIFY THIS CARD'S EFFECT BY +1% AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2110(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var is_adj = false
		
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(2):
				is_adj = true
			
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(2):
				is_adj = true
		
		if is_adj == true:
			mybutton.stack += 1
		
		if mybutton.stack > 0:
			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/scale_in_pos.png")
			mybutton.mycolor = "GREEN"
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2111(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2111(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF ADJACENT TO A SYSTEM CARD, TRANSFORM THIS CARD INTO A RANDOM GLITCH CARD.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_2111(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	var glitch_list = [1128,1129,1130,2128,2129,2130,1132,2018]
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var is_adj = false
		
		
		if mainscreen.queued_skills.get_child_count() > index+1:
		
			
			if mainscreen.queued_skills.get_child(index+1).id.has(2):
				is_adj = true
			
			
		if index != 0:
			
			
			if mainscreen.queued_skills.get_child(index-1).id.has(2):
				is_adj = true


		if is_adj == true:
			var new_target = glitch_list.pick_random()
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			var randomnewkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": new_target,
				"stack": 0,
				"tags": {},
				"level": mybutton.level,
			}
			
			mybutton.mydictkey = str(randomnewkey)
			mybutton.myindex = new_target
			
			
			mybutton.deactivate = false
			mybutton.remove_queued = false
			mybutton.price_modifier_mult = 1
			mybutton.price_modifier_add = 0
			
			mybutton.setup_button()
			#mainscreen.play_stop_audio.play()
			
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_2112(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol : float = ((mainscreen.opening_price/mainscreen.current_price)-1)
		mainscreen.new_stock.base_volatility = vol
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:

		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2112(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("RESET THE PRICE BACK TO TODAY'S OPENING PRICE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
#	if mybutton != null:
#		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("RESET THE PRICE BACK TO THE DAY'S OPENING PRICE.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
#
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2112(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func setup_on_draw_2113(mainscreen: main = null, mybutton: MySkillButton = null):
	mybutton.temp_stack = randf_range(-0.01, -0.08)
	mybutton.temp_stack = snappedf(mybutton.temp_stack, 0.01)
	mybutton.stack = mybutton.temp_stack * 100
	if mybutton.view_only == false:
		mybutton.animation_player.play("inactive_bounce")
	
func active_item_2113(mainscreen: main = null, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
	
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2113(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("-?% PRICE.\n\nTHIS CARD'S EFFECT IS RANDOMLY DECIDED BETWEEN -1% TO -8% UPON DRAWING.")
	
	if mybutton != null:
		var vol = (mybutton.temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-?", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-?", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc


	
func on_visible_trigger_2113(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2114(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		
		var vol : float = -0.1
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		var total_boost : float = 0.0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(8):
					total_boost += 0.1

			n += 1
		
		n = 0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				target.price_modifier_mult += total_boost
				
			n += 1
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2114(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-10% PRICE.\n\nGIVE ALL QUEUED CARDS A TEMPORARY +0.1X BUFF TO THEIR EFFECTS.\n\nBUFF INCREASES BY +0.1X FOR EACH MONKEY IN QUEUE.")
	
	if mybutton != null:
		var n = 0
		var vol : float = -0.1
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		var total_boost: float = 0.0
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.id.has(8):
					total_boost += 0.1

			n += 1
		
		if vol < 0:
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
			desc = desc.replace("1.1", loc_numbers(str(1+total_boost)))
		else:
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("1.1", loc_numbers(str(1+total_boost)))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2114(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				target.animation_player.play("inactive_bounce")
					
			n += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2115(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var index = mybutton.get_index()
		var vol:float = -0.05
		
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(8):
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#				vol = 0.1
		
#		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:
#			if mainscreen.queued_skills.get_child(index+1).id.has(8):
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#				vol = 0.1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2115(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-5% PRICE.\n\nDELETE ADJACENT MONKEYS, AND PERMANENTLY BUFF ALL CARD'S PRICE MODIFYING EFFECTS BY +0.02X FOR EACH CARD DELETED THIS WAY.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2115(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(8) and mainscreen.queued_skills.get_child(index-1).remove_queued == false and mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.card_modif_mult += 0.02	
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(8) and mainscreen.queued_skills.get_child(index+1).remove_queued == false and mainscreen.queued_skills.get_child(index-1).is_eternal == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.card_modif_mult += 0.02
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				

				
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	







func active_item_2116(mainscreen: main = null, mybutton = null):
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
				if target != self and target.is_eternal == false and target.id.has(8) and target.remove_queued == false:
					temp_stack += 1
					target.deactivate = true
			n += 1
				
		mainscreen.new_stock.base_volatility =((-5*temp_stack)/100 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2116(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("DELETE ALL MONKEYS IN QUEUE.\n\nMODIFY PRICE BY -5% FOR EACH MONKEY DELETED THIS WAY.")
	
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2116(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var n = 0
		var has_removed = false
		
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target != self and target.is_eternal == false and target.id.has(8) and target.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					target.remove_queued = true
					mainscreen.full_deck.erase(str(target.mydictkey))
				
					target.animation_player.play("inactive_bounce")
					mybutton.stack += 1
					has_removed = true
		
			n += 1
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2117(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2117(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-1% PRICE.\nGAIN +1 TOKENS.")
	if mybutton != null:
		var vol = (-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-1", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-1", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2117(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
		
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2118(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		if mainscreen.tokens >= 10:
			mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2118(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IF HOLDING 10 OR MORE TOKENS, -8% PRICE. OTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = (-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-8", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-8", "+" + loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2118(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2119(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2119(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-5% PRICE.\n\nGAIN +0 TOKEN(S) WHEN THIS CARD IS DELETED IN QUEUE.\n\nREWARD INCREASES BY +3 ON TRIGGER.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2119(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += 3
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_delete_2119(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mainscreen.tokens += mybutton.stack
	





func active_item_2120(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2120(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("ADD AN EGG TO THE DECK.")
	
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+7", loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
		else:
			desc = desc.replace("7", loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
	
	
func on_visible_trigger_2120(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

				var newkey = randi_range(1,10000)
		
				while mainscreen.full_deck.keys().has(str(newkey)):
					newkey = randi_range(1,10000)
				
				mainscreen.full_deck[str(newkey)] = {
					"index": 2119,
					"stack": 0,
					"tags": {},
					"level": 0
				}	
				
				mainscreen.current_trash_deck[str(newkey)] = {
					"index": 2119,
					"stack": 0,
					"tags": {},
					"level": 0
				}	
	
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2121(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		var vol = -0.3
		
		if mainscreen.tokens >= 10:
			vol = 0.15
			
			mybutton.temp_stack = 1

		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2121(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF HOLDING LESS THAN 10 TOKENS, -30%.\n\nOTHERWISE, MODIFY PRICE BY +15% INSTEAD AND TRANSFORM INTO A WHITE SWAN.")
	
	if mybutton != null:
		

		var vol = (-0.3 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-30", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-30", "+" + loc_numbers(str(vol*100)))
	
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_2121(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.tokens >= 10:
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2122(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2122(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-8% PRICE.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S).")
	#desc = desc.replace("-7%", "-8%")
	
	if mybutton != null:
		var vol = (-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-8", loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
		else:
			desc = desc.replace("-8", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("3", str(mybutton.stack))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2122(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	






func active_item_2123(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		#mainscreen.rare_shop_chance += 30
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2123(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+1 TOKEN.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("2", str(mybutton.stack))
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("2", str(mybutton.stack))
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
		
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2123(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
		
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_delete_2123(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mainscreen.rare_shop_chance = 0




func on_delete_2124(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	if mybutton.remove_queued == true:
		mybutton.remove_queued = false
		
		mybutton.deleted_audio.play()
		var tween = mybutton.create_tween()
		mybutton.broken_thumb.modulate = Color(1, 1, 1, 1)
		tween.tween_property(mybutton.broken_thumb, "modulate:a", 0.5, 0.5*Engine.time_scale)
		
		mybutton.stack += 3
		
		if mainscreen.full_deck.has(mybutton.mydictkey) == false:
			var randomnewkey = mybutton.mydictkey
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)

			mainscreen.full_deck[str(randomnewkey)] = {
				"index": mybutton.myindex,
				"stack": mybutton.stack,
				"tags": mybutton.tags,
				"level": mybutton.level
			}
			mybutton.mydictkey = str(randomnewkey)



func active_item_2124(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		
		var vol = mybutton.stack/100
		
#		if mybutton.get_index() != 0:
#			if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#
#
#		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
#			if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2124(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("PRICE xxx%.\n\nWHEN THIS CARD GETS DELETED, RESTORE THIS CARD TO ADD IT BACK INTO THE DECK.\nTHEN, PERMANENTLY MODIFY THIS CARD'S EFFECT BY +3%")
	
	if mybutton != null:
		var vol = ((mybutton.stack/100) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", "+" + loc_numbers(str(vol*100)))
	
	else:
		desc = desc.replace("xxx", "+0")
		
	
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2124(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#
#		mainscreen.full_deck.erase(str(mybutton.mydictkey))
#		if mybutton.remove_queued == false:
#			mainscreen.removed_card.emit()
#			#mainscreen.play_stop_audio.play()
#		mybutton.remove_queued = true
#
		
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_2125(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		var vol : float = -0.02
		
		var n = 0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.remove_queued == true:
					vol -= 0.05

			n += 1
			
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult


			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2125(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-2% PRICE.\n\nEFFECT MODIFIED BY -5% FOR EACH DELETED CARD THAT EXISTS IN QUEUE WHEN THIS CARD IS TRIGGERING.")
	
	if mybutton != null:
		var vol : float = -0.02
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		var n = 0
		
		for x in mainscreen.queued_skills.get_child_count():
			var target = mainscreen.queued_skills.get_child(n)
			if target is MySkillButton:
				if target.remove_queued == true:
					vol -= 0.05

			n += 1
			
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-2", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-2", "+" + loc_numbers(str(vol*100)))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2125(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



#func setup_on_draw_2126(mainscreen: main = null, mybutton: MySkillButton = null):
#	var chance = randi_range(1,10)
#	if mybutton.view_only == false:
#		mybutton.animation_player.play("inactive_bounce")
#
#		if chance <= 3:
#			mybutton.temp_stack = 1
#			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/lootbox_null.png")
#		elif chance <= 6:
#			mybutton.temp_stack = 2
#			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/lootbox_pills.png")
#		elif chance <= 9:
#			mybutton.temp_stack = 3
#			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/lootbox_tokens.png")
#		else:
#			mybutton.temp_stack = 4
#			mybutton.skill_thumbnail.texture = load("res://Graphics/UI/remakeskillicons/lootbox_perk.png")
	
func active_item_2126(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2126(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN TOKENS, PILLS, OR PERKS ON TRIGGER.")
	if mybutton != null:
		if mybutton.view_only == false:
			if mybutton.temp_stack == 4:
				desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("ADD A STACK TO A RANDOM NON-CURSED PERK.")
			elif mybutton.temp_stack == 3:
				desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN +10 TOKENS.")
			elif mybutton.temp_stack == 2:
				desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN A RANDOM PILL.")
			else:
				desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("DOES NOTHING.")
		
	desc += tr("\nTHIS CARD'S EFFECT RANDOMLY CHANGES EVERY TIME THIS CARD IS DRAWN.\n\nDELETED FROM DECK AFTER TRIGGERING.")
	
	desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("ADD A STACK TO A RANDOM NON-CURSED PERK.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc

func on_visible_trigger_2126(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		#if mybutton.temp_stack == 4:
		var has_other_passives = false
		var n = 0
		
		for x in mainscreen.all_passive_indexes.size():
			if mainscreen.all_passive_indexes[n] < 2500:
				has_other_passives = true
			n += 1
			
		if has_other_passives == true:
			var target = mainscreen.all_passive_indexes.pick_random()
			while target >= 2500:
				target = mainscreen.all_passive_indexes.pick_random()

			mainscreen.add_new_passive_button(target, true)
			
				
#		elif mybutton.temp_stack == 3:
#			mainscreen.tokens += 10
#		elif mybutton.temp_stack == 2:
#			var remaining_spot = false
#			var target : pill
#
#			for x in mainscreen.all_pill_buttons:
#				if x.myindex == null:
#					remaining_spot = true
#					if target == null:
#						target = x
#
#			if remaining_spot == true:
#				var vv = PillsDic.norm_item_pool.pick_random()
#
#				if randi_range(1, 200) == 1:
#					vv = PillsDic.uncommon_pill_pool.pick_random()
#
##				if vv == "7" or vv == "3":
##					if randi_range(1,3) == 1:
##						vv = PillsDic.norm_item_pool.pick_random()
##
#
#				mainscreen.add_new_pill(int(vv))
#				target.animation_player.play("Shake")
#		else:
#			pass
		
		
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true

	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1		

#func on_delete_2126(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
#	pass
#
#	var has_other_passives = false
#	var n = 0
#
#	for x in mainscreen.all_passive_indexes.size():
#		if mainscreen.all_passive_indexes[n] < 10000:
#			has_other_passives = true
#		n += 1
#
#	if has_other_passives == true:
#		var target = mainscreen.all_passive_indexes.pick_random()
#		while target >= 10000:
#			target = mainscreen.all_passive_indexes.pick_random()
#
#
#		#mybutton.applied_nodes += [mainscreen.current_queue_skill]
#
#		mainscreen.add_new_passive_button(target, true)
#
	

#func on_delete_2127(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
#	mainscreen.tokens = 0




func active_item_2127(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2127(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN +20 TOKENS.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S).")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("10", loc_numbers(str(vol*100)))
			desc = desc.replace("4", str(mybutton.stack))
		else:
			desc = desc.replace("+10", loc_numbers(str(vol*100)))
			desc = desc.replace("4", str(mybutton.stack))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2127(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.tokens += 20
		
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	





func active_item_2128(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		

		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2128(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("AFTER TRIGGERING, PERMANENTLY TRANSFORM ALL CARDS IN QUEUE TO THE CARD ON THE RIGHT.")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_2128(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if index != mainscreen.skill_slot - 1:
			var target_skill: MySkillButton = mainscreen.queued_skills.get_child(index-1)
			
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x != target_skill:
					
					mainscreen.full_deck.erase(x.mydictkey)
					
					var randomnewkey = randi_range(1,10000)
								
					while mainscreen.full_deck.has(str(randomnewkey)):
						randomnewkey = randi_range(1,10000)
					
					#var new_stack = mainscreen.queued_skills.get_child(index-1).stack
					
					mainscreen.full_deck[str(randomnewkey)] = {
						"index": target_skill.myindex,
						"stack": target_skill.stack,
						"tags": target_skill.tags,
						"level": target_skill.level,
					}
					
					x.mydictkey = str(randomnewkey)
					x.myindex = target_skill.myindex
					x.stack = target_skill.stack
					x.level = target_skill.level
					
					
					if target_skill.remove_queued == true:
						mainscreen.removed_card.emit()
						mainscreen.full_deck.erase(str(x.mydictkey))
						x.remove_queued = true
					
					x.setup_button()
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2129(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#
#		var vol : float = ((100/mainscreen.current_price)-1)
#		mainscreen.new_stock.base_volatility = vol
#
#		if vol * mainscreen.current_price > 99 and vol * mainscreen.current_price < 101:
#			pass
#		else:
#			mybutton.remaining_repeat_count += 1
#
		mainscreen.new_stock.base_volatility = 100
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2129)]["cost_dir"])
		
	
		
	else:

		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2129(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("SET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("SET PRICE TO $100.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2129(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.current_price < 101 and mainscreen.current_price > 99:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2130(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol : float = 0
		mainscreen.new_stock.base_volatility = vol
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
		var target_event : MyPassiveButton
		
		for x in mainscreen.all_passive_buttons.size():
			if mainscreen.all_passive_buttons[x].myindex >= 10000 and mainscreen.all_passive_buttons[x].myindex < 20000:
				target_event = mainscreen.all_passive_buttons[x]
		
		if target_event != null:
			#target_event.stack = 99
			target_event.temp_disabled = true
			
		
		
		
	else:

		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2130(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("REMOVE CURRENT EVENT.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("REMOVE CURRENT EVENT.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2130(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var temp : float = mainscreen.today_rework_day
		temp /= 5
		temp = floori(temp)
		
		var target_event : MyPassiveButton
		
		for x in mainscreen.all_passive_buttons.size():
			if mainscreen.all_passive_buttons[x].myindex >= 10000 and mainscreen.all_passive_buttons[x].myindex < 20000:
				target_event = mainscreen.all_passive_buttons[x]
		
		if target_event != null:
			mainscreen.remove_passive(target_event)
			
			#target_event.stack += (mainscreen.today_rework_day - temp)
		
	
	
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	




func active_item_1131(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		
		var vol : float = -0.0
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1131(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("+1 TOKEN.")
	
	if mybutton != null:
		var n = 0
		var totalt = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				if target.id.has(2):
#					totalt += 1
#					#target.animation_player.play("inactive_bounce")
#			n += 1
#
#
#		desc = desc.replace("+1", "+" + str(totalt))
			

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1131(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
		
#		var n = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				if target.id.has(2):
#					mainscreen.tokens += 1
#					target.animation_player.play("inactive_bounce")
#			n += 1

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_2131(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
#		var target_price : float = mainscreen.current_price - (2 * mainscreen.card_modif_mult)
#
#		if target_price < 5:
#			if mainscreen.current_price > 5:
#				target_price = 5
#			else:
#				target_price = mainscreen.current_price
#
#		var vol = ((target_price/mainscreen.current_price)-1)
#
#		mainscreen.new_stock.base_volatility =vol
#
#		mainscreen.last_used_skill = mybutton.myindex
#		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
#
		mainscreen.new_stock.base_volatility = mainscreen.current_price - 2
		
		if mainscreen.current_price < 5:
			mainscreen.new_stock.base_volatility = mainscreen.current_price
		elif mainscreen.current_price - 2 < 5:
			mainscreen.new_stock.base_volatility = 5
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2129)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		
func setup_desc_2131(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("MODIFY PRICE BY -$2.\nTHIS CARD CANNOT SET PRICE UNDER $5.")
	if mybutton != null:
		desc =  tr("MODIFY PRICE BY -$2.\nTHIS CARD CANNOT SET PRICE UNDER $5.")
		
		desc = desc.replace("3", str(mybutton.stack))
		
	if mybutton != null:
		var vol = -2 * mainscreen.card_modif_mult
		
		vol = snappedf(vol , 0.01)
		
		if vol >= 0:
			desc = desc.replace("2", loc_numbers(str(vol)))
		else:
			desc = desc.replace("2", loc_numbers(str(abs(vol))))

		
		
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2131(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
		
	check_signal(mainscreen,mybutton)	
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	



func active_item_2132(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = -0.03

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2132(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-3% PRICE.\nIF ADJACENT TO A MONKEY CARD, THIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2132(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var isadj = false
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(8) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				isadj = true
				
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(8) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				isadj = true
				
		
		mainscreen.monkey_type_triggered.emit()
		
		if isadj == true:
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1132(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1132(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("DOES NOTHING.\n\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		desc = tr("DOES NOTHING.\n\nTHIS CARD WILL BE DELETED UPON TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
func on_visible_trigger_1132(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false:
		mainscreen.removed_card.emit()
		
	mainscreen.full_deck.erase(str(mybutton.mydictkey))
	
	mybutton.remove_queued = true
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	




func active_item_1133(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
			mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1133(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+3% PRICE.\n\nIF ALL PILL SLOTS ARE FILLED, DO +10% PRICE INSTEAD.")
	#desc = desc.replace("+7%", "+10%")
	
	if mybutton != null:
		var vol = (0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		var vol2 = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		if vol < 0:
			desc = desc.replace("+3", loc_numbers(str(vol*100)))
			desc = desc.replace("+10", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("+3", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("+10", "+" + loc_numbers(str(vol2*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1133(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_1134(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		

			
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1134(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-3 TOKENS.\n\nGAIN A RANDOM PILL ON TRIGGER.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1134(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		var target = PillsDic.norm_item_pool.pick_random()
		
		if randi_range(1, 133) == 1:
			target = PillsDic.uncommon_pill_pool.pick_random()
			
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			mainscreen.add_new_pill(int(target))
			mainscreen.tokens -= 3
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_1135(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(6) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(6) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
			

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1135(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF ADJACENT TO PHARMA CARD(S), DELETE THEM.\nFOR EVERY TWO PHARMA CARDS DELETED THIS WAY, GAIN A RANDOM PILL.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1135(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(6) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					mybutton.stack += 1
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				
				
			
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(6) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					mybutton.stack += 1
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				
				

	
	if mybutton.stack >= 2:
		mybutton.stack -= 2
		var target = PillsDic.norm_item_pool.pick_random()
		
		if randi_range(1, 133) == 1:
			target = PillsDic.uncommon_pill_pool.pick_random()
			
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			mainscreen.add_new_pill(int(target))
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	



func active_item_1136(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.0
		
		vol += mainscreen.all_pill_indexes.size() * 0.04
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1136(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +4% FOR EVERY PILL OWNED.")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		vol += mainscreen.all_pill_indexes.size() * 0.04
		
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", "0")

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1136(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
#	var pill_list : Array[pill]
#
#	for x in mainscreen.all_pill_buttons:
#		if x.myindex != null:
#			pill_list += [x]
#
#	if pill_list.size() > 0:
#		var target = pill_list.pick_random()
#
#		target.audio_pill_delete.play()
#
#		mainscreen.all_pill_indexes.erase(target.myindex)
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	

func active_item_1137(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.0
		
		if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
			for x in mainscreen.all_pill_buttons:
				x.is_disabled = true
				x.interact_button.visible = false
				
				
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_1137(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF ALL PILL SLOTS ARE FILLED, DELETE ALL PILLS AND GAIN +1 MAX PILL SLOT.\n\nDELETED FROM DECK AFTER 3 TRIGGER(S).")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		vol += mainscreen.all_pill_indexes.size() * 0.02
		
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", "0")

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_1137(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false

			x.audio_pill_delete.play()
			
			mainscreen.all_pill_indexes.erase(x.myindex)
			
			x.myindex = null
			x.interact_button.visible = false
			
			x.setup()
			
			mainscreen.pill_hbox.move_child(x, 0)
		
		mainscreen.max_pill += 1
	
	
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
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	

func on_discard_1138(mainscreen: main = null, mybutton = null):
	mainscreen.tokens -= 3

func active_item_1138(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1138(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+10% PRICE.\n\nWHEN THIS CARD IS DISCARDED FROM QUEUE, -3 TOKENS.")
	if mybutton != null:
		var modif_final : float = (10 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		desc = desc.replace("10", loc_numbers(str(modif_final)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1138(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	


func on_discard_1139(mainscreen: main = null, mybutton = null):
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	mainscreen.hand_mode_norm = true
	mainscreen.remove_mode_button.disabled = true
	mainscreen.move_mode_button.disabled = true
	mainscreen.merge_mode_button.disabled = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false

	

	var target = mybutton
			
	if target.remove_queued == false:
		
		
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
		target.animation_player.play("inactive_bounce")
		target.remove_queued = true
		mainscreen.full_deck.erase(str(target.mydictkey))
	
		await get_tree().create_timer(0.1335*4*Engine.time_scale).timeout
		
		
		target.grey_block.visible = true
		target.skillmode_thumb.visible = false
		#mainscreen.remove_skill(target)
			
	mainscreen.tokens += 5
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	mainscreen.remove_mode_button.disabled = false
	mainscreen.move_mode_button.disabled = false
	mainscreen.merge_mode_button.disabled = false
	
	mainscreen.hand_mode_remove = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false



#func setup_on_draw_1139(mainscreen: main = null, mybutton = null):
#
#	if mybutton.view_only == false:
#		mybutton.animation_player.play("inactive_bounce")
#		mainscreen.tokens += 2
	
func active_item_1139(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1139(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("WHEN THIS CARD IS DISCARDED FROM DECK, +5 TOKENS, AND DELETE THIS CARD.")
	if mybutton != null:
		var modif_final : float = (10 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		desc = desc.replace("10", loc_numbers(str(modif_final)))
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1139(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	

func setup_on_draw_1140(mainscreen: main = null, mybutton = null):
	if mybutton.view_only == false:
		mybutton.animation_player.play("inactive_bounce")
#		if mybutton.draw_day == 0:
#			mybutton.stack = 0
#			mybutton.draw_day = mainscreen.today_rework_day
#
		if mybutton.stack < 99:
			mybutton.stack += 3

func active_item_1140(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		#if mybutton.temp_stack == 0:
		mybutton.temp_stack = mybutton.stack
		
		mainscreen.new_stock.base_volatility =((-0.01*mybutton.temp_stack) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1140(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-xxx% PRICE.\n\nEFFECT TEMPORARILY INCREASES BY -3% EVERY TIME THIS CARD IS DRAWN.\n\nEFFECT RESETS TO -0% AFTER TRIGGERING.")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		vol = mybutton.stack * -0.01
		
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-xxx", "+" + loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", "0")

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1140(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	mybutton.stack = 0
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	

func on_discard_1141(mainscreen: main = null, mybutton = null):
	mybutton.stack += 1

func active_item_1141(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1141(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT PERMANENTLY INCREASES BY +1% EVERY TIME THIS CARD IS DISCARDED.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1141(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_1142(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var fl : float = mainscreen.hand_modify_cost
		var vol = (fl)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1142(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT INCREASES BY +1% PER COST NEEDED TO MOVE OR DISCARD QUEUED CARDS.")
	
	if mybutton != null:
		var fl : float = mainscreen.hand_modify_cost
		var vol = (fl)/100
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1142(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1143(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		mainscreen.new_stock.base_volatility =(0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if mybutton.temp_stack != 1:
			mybutton.temp_stack += 1
				
			mybutton.remaining_repeat_count += 1
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1143(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("+2% PRICE.\n\nON FIRST TRIGGER EACH DAY, TRIGGER ONCE MORE.")
	if mybutton != null:
		var vol = (0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+2", loc_numbers(str(vol*100)))
			
		else:
			desc = desc.replace("2", loc_numbers(str(vol*100)))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	

func on_visible_trigger_1143(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	



func active_item_1144(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0.00
		
#		if mybutton.get_index() != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(0) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#
#
#		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
#			if mainscreen.queued_skills.get_child(index+1).id.has(0) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1144(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF THE RIGHT ADJACENT CARD HAS A TOOL TYPE, GIVE IT +1 TRIGGER COUNT.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
		
		
	return desc
	
func on_visible_trigger_1144(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(12) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child_count() > index+1:
					mainscreen.queued_skills.get_child(index+1).remaining_repeat_count += 1
	
			
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_1145(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
		if mybutton.get_index() != 0:
			if mybutton.has_triggered_for == 2 and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				mainscreen.queued_skills.get_child(index-1).deactivate = true
			
		
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mybutton.has_triggered_for == 2 and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				mainscreen.queued_skills.get_child(index+1).deactivate = true
			

			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1145(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("ON THE THIRD TRIGGER OF EACH DAY, DELETE ADJACENT CARDS.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1145(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		if mybutton.get_index() != 0:
			if mybutton.has_triggered_for == 2 and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index-1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index-1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index-1).mydictkey))
				
				
			
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mybutton.has_triggered_for == 2 and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
				if mainscreen.queued_skills.get_child(index+1).remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
				mainscreen.queued_skills.get_child(index+1).remove_queued = true
				mainscreen.full_deck.erase(str(mainscreen.queued_skills.get_child(index+1).mydictkey))
				
				


			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	


func active_item_1146(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1146(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT TEMPORARILY INCREASES BY +1% ON EVERY TRIGGER.\nRESETS EVERY DAY.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1146(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	mybutton.stack += 1
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_day_end_1146(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mybutton.stack = 0



func active_item_1147(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		mainscreen.new_stock.base_volatility =(0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		var all_red = true
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton and x.get_index() < mybutton.get_index():
				if x.mycolor != "RED":
					all_red = false
		
		
		if mybutton.temp_stack != 1 and all_red == true:
			mybutton.temp_stack += 1
			mybutton.remaining_repeat_count += mybutton.get_index()
		
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1147(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+5% PRICE.\n\nIF ALL CARDS ON THE LEFT ARE RED, GAIN +1 TRIGGER COUNT FOR EACH ONE OF THEM.")
	if mybutton != null:
		var vol = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+5", loc_numbers(str(vol*100)))
			
		else:
			desc = desc.replace("5", loc_numbers(str(vol*100)))
	
	else:
		desc = desc.replace("5", loc_numbers(str(7)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	

func on_visible_trigger_1147(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	




func active_item_1148(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		if mybutton.tags.has("last_trigger_day"):
			if mybutton.tags["last_trigger_day"] == mainscreen.today_rework_day - 1:
				mybutton.temp_stack = 1
#			if mybutton.tags.has("last_trigger_day"):
#				mybutton.temp_stack = mybutton.tags["last_trigger_day"]
#
		if mybutton.temp_stack == 1:
			mainscreen.new_stock.base_volatility =(0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1148(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+3% PRICE.\n\nIF THIS CARD HAS TRIGGERED IN THE PREVIOUS DAY, DO +8% PRICE INSTEAD.")
	if mybutton != null:
		var vol = (0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		var vol2 = (0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		if vol < 0:
			desc = desc.replace("+3", loc_numbers(str(vol*100)))
			desc = desc.replace("+8", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("+3", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("+8", "+" + loc_numbers(str(vol2*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1148(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false:
		
		mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
		mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	
	#mybutton.last_trigger_day += [mainscreen.today_rework_day]
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1149(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1149(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("PRICE +5%.\n\nLOCK ALL CARDS ON THE RIGHT.\nLOCKED CARDS WILL STAY IN QUEUE UNTIL TOMORROW.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1149(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton and x.get_index() > mybutton.get_index():
				x.is_locked = true
		
		
		
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
					
#		var pot : Array[MySkillButton]
#		var fullpot : Array[MySkillButton]
#
#		for x in mainscreen.queued_skills.get_children():
#			if x is MySkillButton and x != mybutton:
#				fullpot += [x]
#				if x.remove_queued == false and x.is_locked == false:
#					pot += [x]
#
#
#		var target : MySkillButton
#		if pot.size() > 0:
#			target = pot.pick_random()
#		else:
#			target = fullpot.pick_random()
#
#		if target != null:
#			target.is_locked = true
#			target.animation_player.play("inactive_bounce")
#
#		target.setup_button()
		#mainscreen.play_stop_audio.play()
			


	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1150(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0
		
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1150(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("IF THE CARD ON THE RIGHT IS NOT LOCKED, LOCK IT, AND GIVE IT +1 TRIGGER COUNT.\nLOCKED CARDS WILL STAY IN QUEUE UNTIL TOMORROW.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1150(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
#		if mybutton.get_index() != 0:
#			mainscreen.queued_skills.get_child(index-1).is_locked = true
#
#
				
			
		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).is_locked == false:
				mainscreen.queued_skills.get_child(index+1).is_locked = true
				mainscreen.queued_skills.get_child(index+1).remaining_repeat_count += 1
				
				


			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	





func on_lock_1151(mainscreen: main = null, mybutton = null):
	mybutton.stack += 3

func active_item_1151(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = (mybutton.stack)/100
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1151(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT PERMANENTLY INCREASES BY +3% EVERY TIME THIS CARD GETS LOCKED.")
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(0))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1151(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func setup_on_draw_1152(mainscreen: main = null, mybutton = null):
	
	print("!!52 draw check-------")
	#if mainscreen.end_day_shop == null:
	if mybutton.tags.has("last_trigger_day") == false:
		mybutton.stack = 0
		print("!!52 draw check false")
	elif mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day - 1 and mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day:
		mybutton.stack = 0
		print("!!52 draw check,",mybutton.tags["last_trigger_day"])

		
func active_item_1152(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		
		var vol = 0.02
		
		for x in mybutton.stack:
			vol *= 2
			
		mainscreen.new_stock.base_volatility =((vol) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1152(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+xxx% PRICE.\n\nEFFECT DOUBLED FOR EACH CONSECUTIVE DAY THIS CARD HAS TRIGGERED.\n(CURRENTLY: yyy)\n\nEFFECT RESETS WHEN CONSECUTIVE STREAK IS BROKEN.")
	if mybutton != null:
		

		desc = desc.replace("yyy", str(mybutton.stack))
	
			
			
		var vol = 0.02
		
		for x in mybutton.stack:
			vol *= 2
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(2))
		desc = desc.replace("yyy", "0")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1152(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
	mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_day_end_1152(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mybutton.stack += 1





func active_item_1155(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1155(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+15% PRICE.\n-2 TOKENS.")
	if mybutton != null:
		var vol = (0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+15", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("15", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1155(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens -= 2
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1156(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
		
	else: 
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1156(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("IF THE LEFT ADJACENT CARD AND THE RIGHT ADJACENT CARD IS IDENTICAL, DELETE THE LEFT ADJACENT CARD AND GIVE PERMANENT +1 TRIGGER COUNT TO THE RIGHT ADJACENT CARD.")
	
	if mybutton != null:
		desc = desc.replace("5", str(mybutton.stack))

			
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1156(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		
		var pos = mybutton.get_index()
		var prevskill : MySkillButton
		var nextskill : MySkillButton
		
		
		
		if pos > 0:
			if mainscreen.queued_skills.get_child(pos-1) is MySkillButton:
				prevskill = mainscreen.queued_skills.get_child(pos-1)
	
		if pos != mainscreen.queued_skills.get_child_count() - 1:
			if mainscreen.queued_skills.get_child(pos+1) is MySkillButton:
				nextskill = mainscreen.queued_skills.get_child(pos+1)
	
		if prevskill != null and nextskill != null:
			if prevskill.myindex == nextskill.myindex and prevskill.remove_queued == false:
				if prevskill.remove_queued == false and prevskill.is_eternal == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					prevskill.remove_queued = true
					mainscreen.full_deck.erase(str(prevskill.mydictkey))
				
				
				nextskill.level += 1
				nextskill.remaining_repeat_count += 1
				nextskill.animation_player.play("inactive_bounce")
				mainscreen.full_deck.erase(str(nextskill.mydictkey))
				
				mainscreen.full_deck[str(nextskill.mydictkey)] = {
					"index": nextskill.myindex,
					"stack": nextskill.stack,
					"tags": nextskill.tags,
					"level": nextskill.level
				}
				
				nextskill.setup_button()
		

		

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	


func active_item_1157(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1157(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("THIS CARD TRANSFORMS INTO A RANDOM GREEN (POSITIVE) RARE CARD WHEN THE GAME STARTS.")
	if mybutton != null:
		var vol = (0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+15%", str(vol*100) + "%")
		else:
			desc = desc.replace("15%", str(vol*100) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1157(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens -= 2
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2133(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
			mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2133(mainscreen: main = null, mybutton = null) -> String:
	

	var desc = tr("-3% PRICE.\n\nIF ALL PILL SLOTS ARE FILLED, DO -10% PRICE INSTEAD.")
	desc = desc.replace("-7%", "-10%")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		var vol2 = (-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		
		if vol < 0:
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
			desc = desc.replace("-3", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("-3", loc_numbers(str(vol2*100)))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2133(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2134(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		var vol = -0.05
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2134(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-5% PRICE.\n\nIF ADJACENT TO A PHARMA TYPE CARD, THIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		var vol = -0.05
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2134(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var is_adj = false
		
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:	
			if mainscreen.queued_skills.get_child(index+1).id.has(6):
				is_adj = true
			
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).id.has(6):
				is_adj = true
		
		if is_adj == true:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			mybutton.remove_queued = true
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	


func active_item_2135(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
#		if mainscreen.all_pill_indexes.size() > 0:
#			mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
#			for x in mainscreen.all_pill_buttons:
#				x.is_disabled = true
#				x.interact_button.visible = false
#		else:

		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2135(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + ("LOSE ALL TOKENS.\nGAIN +1 MAX PILL SLOT.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		var vol2 = (0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		if vol < 0:
			desc = desc.replace("+3", loc_numbers(str(vol*100)))
			desc = desc.replace("+7", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("+3", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("+7", "+" + loc_numbers(str(vol2*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2135(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	var pill_list : Array[pill]
	
#	for x in mainscreen.all_pill_buttons:
#		if x.myindex != null:
#			pill_list += [x]
#
#	if pill_list.size() > 0:
#		var target = pill_list.pick_random()
#
#		target.audio_pill_delete.play()
#
#		mainscreen.all_pill_indexes.erase(target.myindex)
#
#		target.myindex = null
#		target.interact_button.visible = false
#
#		target.setup()
#
#		mainscreen.pill_hbox.move_child(target, 0)
		
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.max_pill += 1
		mainscreen.tokens = 0
	
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
		mybutton.animation_player.play("inactive_bounce")
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	






func active_item_2136(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2136(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-10% PRICE.\n\nWHEN THIS CARD IS DELETED, GAIN A RANDOM PILL.")
	if mybutton != null:
		var vol = (-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			#desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-10", loc_numbers(str(vol*100)))
		else:
			#desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-10", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2136(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_delete_2136(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	var target = PillsDic.norm_item_pool.pick_random()
	if randi_range(1, 133) == 1:
		target = PillsDic.uncommon_pill_pool.pick_random()
			
	if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
		mainscreen.add_new_pill(int(target))
		
		
		




func active_item_2137(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2137(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN UP TO 5 RANDOM PILLS.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2137(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
#	var del_targets : Array[pill]
#
#	if mainscreen.all_pill_buttons.size() > 0:
##		for x in mainscreen.all_pill_buttons:
##			if x.myindex == null:
##				del_targets += [x]
##
##		if del_targets.size() == 0:
##			for x in mainscreen.all_pill_buttons:
##				del_targets += [x]
##
##		var target = del_targets.pick_random()
##
##		target.audio_pill_delete.play()
##
##		mainscreen.all_pill_indexes.erase(target.myindex)
##		mainscreen.all_pill_buttons.erase(target)
##
##		target.queue_free()
#


	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		for x in 5:
			var target = PillsDic.norm_item_pool.pick_random()
		
			if randi_range(1, 133) == 1:
				target = PillsDic.uncommon_pill_pool.pick_random()
			
			if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
				mainscreen.add_new_pill(int(target))
				
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
		mybutton.animation_player.play("inactive_bounce")
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func on_discard_2138(mainscreen: main = null, mybutton = null):
	mainscreen.tokens -= 3

func active_item_2138(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2138(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-10% PRICE.\n\nWHEN THIS CARD IS DISCARDED FROM QUEUE, -3 TOKENS.")
	if mybutton != null:
		
		var modif_final : float = (-10 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		desc = desc.replace("-10", str(modif_final))
		
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2138(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func on_discard_2139(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult += 0.03
#		mybutton.animation_player.stop()
#		mybutton.animation_player.play("bounce")
#
#		await get_tree().create_timer(1.067/4)
		
		
	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1


func active_item_2139(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2139(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("WHEN THIS CARD IS DISCARDED FROM QUEUE, ALL CARDS' PRICE MODIFYING EFFECTS ARE PERMANENTLY BUFFED BY +0.03X.")

		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2139(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func on_discard_2140(mainscreen: main = null, mybutton = null):
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	mainscreen.hand_mode_norm = true
	mainscreen.remove_mode_button.disabled = true
	mainscreen.move_mode_button.disabled = true
	mainscreen.merge_mode_button.disabled = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false

	
	var n = 0
	var target_monkeys = []
	for x in mainscreen.queued_skills.get_child_count():
		if n != mybutton.get_index() and mainscreen.queued_skills.get_child(n) is MySkillButton:
			var target = mainscreen.queued_skills.get_child(n)
			if target.remove_queued == false:
				target_monkeys += [target]
			
		n += 1
	
	if target_monkeys.size() > 0:
		var target = target_monkeys.pick_random()
				
		if target.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			target.animation_player.play("inactive_bounce")
			target.remove_queued = true
			mainscreen.full_deck.erase(str(target.mydictkey))
		
			
			
			await get_tree().create_timer(0.1335*4*Engine.time_scale).timeout
			target.grey_block.visible = true
			target.skillmode_thumb.visible = false
			mainscreen.remove_skill(target)
			
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	mainscreen.remove_mode_button.disabled = false
	mainscreen.move_mode_button.disabled = false
	mainscreen.merge_mode_button.disabled = false
	
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false



func active_item_2140(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2140(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("WHEN THIS CARD IS DISCARDED FROM QUEUE, DELETE A RANDOM CARD.")

		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2140(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	







func on_discard_2141(mainscreen: main = null, mybutton = null):
		print("12-22 COMMUNISM")
		mainscreen.on_pill = true
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		mainscreen.hand_mode_norm = true
		mainscreen.remove_mode_button.disabled = true
		mainscreen.move_mode_button.disabled = true
		mainscreen.merge_mode_button.disabled = true
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false

		var action_done = 0
		
		var total_reds: Array[MySkillButton]
		if mainscreen.is_currently_discarding != null and mainscreen.is_currently_discarding != mybutton:
			await mainscreen.discarding_finished
			mainscreen.on_pill = true
			mainscreen.buy_queued_button.disabled = true
			mainscreen.skip_round_button.disabled = true
			mainscreen.hand_mode_norm = true
			mainscreen.remove_mode_button.disabled = true
			mainscreen.move_mode_button.disabled = true
			mainscreen.merge_mode_button.disabled = true
			
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.mycolor != "RED" and x != mybutton:
					total_reds += [x]
		
		for x in total_reds:
			if x is MySkillButton:
				if x.is_locked == false:
					
					
					for xxx in mainscreen.all_pill_buttons:
						xxx.is_disabled = true
						xxx.interact_button.visible = false
				
					
					print("12-22 COMMUNISM ACTION COUNT IS ", x)
					
					mainscreen.is_currently_discarding = mybutton
					x.animation_player.play("inactive_bounce")
					await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
					x.grey_block.visible = true
					x.skillmode_thumb.visible = false
					mainscreen.remove_skill(x)
					mainscreen.generic_button_audio.play()
					await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
		
		
		
		mainscreen.buy_queued_button.disabled = false
		mainscreen.skip_round_button.disabled = false
		mainscreen.remove_mode_button.disabled = false
		mainscreen.move_mode_button.disabled = false
		mainscreen.merge_mode_button.disabled = false
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = false
		
		mainscreen.on_pill = false
		
		mainscreen.is_currently_discarding = null
		mainscreen.discarding_finished.emit()

func active_item_2141(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2141(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("WHEN THIS CARD IS DISCARDED FROM QUEUE, DISCARD ALL OTHER CARDS THAT ARE NOT RED.")

		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2141(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2142(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1001)]["cost"], ItemDic.norm_items[str(1001)]["cost_dir"])
		
		var index = mybutton.get_index()
		
#		if index + 1 != mainscreen.queued_skills.get_child_count():
#			mainscreen.queued_skills.get_child(index+1).deactivate = true
#
			
			
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
func setup_desc_2142(mainscreen: main = null, mybutton = null) -> String:
	
	var desc_text = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("SHUFFLE ALL OTHER CARD'S POSITIONS.\n\nDELETE THIS CARD, THEN RETRIGGER EVERY CARD IN QUEUE.")
	
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc_text = desc_text.replace("+10", str(vol*100))
		else:
			desc_text = desc_text.replace("10", str(vol*100))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc_text += tr("\n\n(TRIGGER COUNT +") + str(mybutton.level) + ")"
			
	return desc_text
	


func on_visible_trigger_2142(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		if mybutton.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))
		
		var n = 0
		var start_pos = mybutton.get_index()
		
		for x in mainscreen.queued_skills.get_children():
			if x != mybutton and x is MySkillButton:
				x.animation_player.play("inactive_bounce")
				
				var targetloc = randi_range(0, mainscreen.queued_skills.get_child_count() - 1)
				while targetloc == mybutton.get_index():
					targetloc = randi_range(0, mainscreen.queued_skills.get_child_count() - 1)
				
				mainscreen.queued_skills.move_child(x, targetloc)
		
		mainscreen.queued_skills.move_child(mybutton, start_pos)
		
		mainscreen.hide_combos_visualy()
		mainscreen.show_combos_visually()
		
		mainscreen.current_queue_skill = mainscreen.queued_skills.get_child(0)
		mainscreen.current_queue_skill.remaining_repeat_count += 1
		mainscreen.queued_tick += mybutton.get_index()
		
	#			if target.remove_queued == false:
	#				mainscreen.remove_skill(target, true)
	#				target.deactivate = false
	#

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	








func active_item_2143(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		
		mainscreen.new_stock.base_volatility =(-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		if mybutton.temp_stack != 1:
			mybutton.temp_stack += 1
				
			mybutton.remaining_repeat_count += 1
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2143(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-2% PRICE.\n\nON FIRST TRIGGER EACH DAY, TRIGGER ONCE MORE.")
	if mybutton != null:
		var vol = (-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-2", loc_numbers(str(vol*100)))
			
		else:
			desc = desc.replace("-2", "+" + loc_numbers(str(vol*100)))
			
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	

func on_visible_trigger_2143(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	







func active_item_2144(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = -0.01
			
		if mybutton.temp_stack == 1:
			mybutton.temp_stack = 0
			vol = -0.2
			
		else:
			mybutton.temp_stack = 1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2144(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-1% PRICE.\n\nON EVERY SECOND TRIGGER EACH DAY, DO -20% PRICE INSTEAD.")
	
	if mybutton != null:
		var vol = (-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		var vol2 = (-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		
		if vol < 0:
			desc = desc.replace("-1", loc_numbers(str(vol*100)))
			desc = desc.replace("-20", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("-1", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("-20", loc_numbers(str(vol2*100)))
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	
	
	return desc
	
func on_visible_trigger_2144(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2145(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = -0.01
			
		if mybutton.temp_stack == 2:
			mybutton.temp_stack = 0
			vol = -0.4
			
		else:
			mybutton.temp_stack += 1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2145(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-1% PRICE.\n\nON EVERY THIRD TRIGGER EACH DAY, DO -40% PRICE INSTEAD.")
	
	if mybutton != null:
		var vol = (-0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		var vol2 = (-0.4 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		
		if vol < 0:
			desc = desc.replace("-1", loc_numbers(str(vol*100)))
			desc = desc.replace("-40", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("-1", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("-40", loc_numbers(str(vol2*100)))
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	
	
	return desc
	
func on_visible_trigger_2145(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	




func active_item_2146(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = -0.02
			
		if mybutton.get_index() > 0:
			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
			if target.has_triggered_for >= 3:
				vol = -0.15
			
		else:
			mybutton.temp_stack += 1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2146(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-2% PRICE.\n\nIF THE CARD TO THE LEFT HAS TRIGGERED 3 OR MORE TIMES, DO -15% PRICE INSTEAD.")
	
	if mybutton != null:
		var vol = (-0.02 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		var vol2 = (-0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		
		if vol < 0:
			desc = desc.replace("-2", loc_numbers(str(vol*100)))
			desc = desc.replace("-15", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("-2", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("-15", loc_numbers(str(vol2*100)))
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	
	
	return desc
	
func on_visible_trigger_2146(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	




func active_item_2147(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = -0.07
			
		if mybutton.get_index() > 0:
			var target : MySkillButton = mainscreen.queued_skills.get_child(mybutton.get_index()-1)
			if mybutton.temp_stack != target.has_triggered_for:
				mybutton.remaining_repeat_count += target.has_triggered_for - mybutton.temp_stack
				mybutton.temp_stack = target.has_triggered_for
			
		else:
			mybutton.temp_stack += 1
			
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2147(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("-5% PRICE.\n\nGAIN ADDITIONAL TRIGGER COUNT EQUAL TO HOW MANY TIME THE LEFT ADJACENT CARD HAS TRIGGERED TODAY.")
	desc = desc.replace(" TIME ", " TIMES ")
	if mybutton != null:
		var vol = (-0.07 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)

		
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
			
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
	
	else:
		desc = desc.replace("-5", loc_numbers(str(-7)))
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	
	
	return desc
	
func on_visible_trigger_2147(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	



func active_item_2148(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		if mybutton.tags.has("last_trigger_day"):
			if mybutton.tags["last_trigger_day"] == mainscreen.today_rework_day - 1:
				mybutton.temp_stack = 1
#			if mybutton.tags.has("last_trigger_day"):
#				mybutton.temp_stack = mybutton.tags["last_trigger_day"]
#
		if mybutton.temp_stack == 1:
			mainscreen.new_stock.base_volatility =(-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2148(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("-3% PRICE.\n\nIF THIS CARD HAS TRIGGERED IN THE PREVIOUS DAY, DO -8% PRICE INSTEAD.")
	if mybutton != null:
		var vol = (-0.03 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		var vol2 = (-0.08 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol2 = snappedf(vol2, 0.001)
		
		if vol < 0:
			desc = desc.replace("-3", loc_numbers(str(vol*100)))
			desc = desc.replace("-8", loc_numbers(str(vol2*100)))
		else:
			desc = desc.replace("-3", "+" + loc_numbers(str(vol*100)))
			desc = desc.replace("-8", "+" + loc_numbers(str(vol2*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2148(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false:
		
		mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
		mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	#mybutton.last_trigger_day += [mainscreen.today_rework_day]
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func active_item_2149(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var is_adj = false
		
		var index = mybutton.get_index()
		
		if mainscreen.queued_skills.get_child_count() > index+1:	
			if mainscreen.queued_skills.get_child(index+1).is_locked == true:
				is_adj = true
			
		if index != 0:
			if mainscreen.queued_skills.get_child(index-1).is_locked == true:
				is_adj = true
				
		var vol = 0
		
		if is_adj == true:
			vol = -0.07
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2149(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("-7% PRICE, IF ADJACENT TO A LOCKED CARD.\n\nOTHERWISE, DOES NOTHING.")
	if mybutton != null:
		var vol = -0.07
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-7", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-7", "+" + loc_numbers(str(vol*100)))
			
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2149(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2150(mainscreen: main = null, mybutton = null):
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
				if target.is_locked == true and target.remove_queued == false:
					target.deactivate = true
			n += 1
		
		
		
		var basevol : float =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
				
		mainscreen.new_stock.base_volatility = basevol
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2150(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("DELETE ALL LOCKED CARDS IN QUEUE.")
	
	if mybutton != null:

		var vol : float = (0.01 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+1", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("1", loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2150(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var n = 0

		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.is_eternal == false and target.is_locked == true and target.remove_queued == false:
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					target.remove_queued = true
					mainscreen.full_deck.erase(str(target.mydictkey))
				
					target.animation_player.play("inactive_bounce")
		
			n += 1
		
		

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2151(mainscreen: main = null, mybutton = null):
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
				if target.is_locked == true:
					temp_stack -= 0.03
			n += 1
		
		
		
		var basevol : float =(temp_stack + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
				
		mainscreen.new_stock.base_volatility = basevol
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2151(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-xxx% PRICE.\n\nEFFECT INCREASES BY -3% FOR EACH LOCKED CARD IN QUEUE.")
	
	if mybutton != null:
		
		var basevol = 0.00
		
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.is_locked == true:
					basevol -= 0.03
			n += 1
		
		var vol : float = (basevol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-xxx", "+" + loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	else:
		desc = desc.replace("-xxx", str(0))
		
	return desc
	
func on_visible_trigger_2151(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2152(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		var temp_stack : float = 0.0
#		if index != 0:
#			if mainscreen.queued_skills.get_child(index-1).id.has(4) and mainscreen.queued_skills.get_child(index-1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index-1).deactivate = true
#				temp_stack += 1
#
#		if mainscreen.queued_skills.get_child_count() > index+1:	
#			if mainscreen.queued_skills.get_child(index+1).id.has(4) and mainscreen.queued_skills.get_child(index+1).remove_queued == false:
#				mainscreen.queued_skills.get_child(index+1).deactivate = true
#				temp_stack += 1

		
		
		
		var basevol : float =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
				
		mainscreen.new_stock.base_volatility = basevol
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2152(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("TRANSFORM ALL CARDS IN QUEUE INTO NULL CARDS.")
	
	if mybutton != null:
		
		var basevol = 0.00
		
		var n = 0
		for x in mainscreen.queued_skills.get_child_count():
			if n != mybutton.get_index():
				var target = mainscreen.queued_skills.get_child(n)
				if target.is_locked == true:
					basevol -= 0.03
			n += 1
		
		var vol : float = (basevol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("-xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-xxx", "+" + loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2152(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	for x in mainscreen.queued_skills.get_children():
		if x.is_eternal == false:
			var new_target = 1000
			x.myindex = new_target
			mainscreen.full_deck.erase(str(x.mydictkey))
			var randomnewkey = randi_range(1,10000)
			
			while mainscreen.full_deck.has(str(randomnewkey)):
				randomnewkey = randi_range(1,10000)
			
			mainscreen.full_deck[str(randomnewkey)] = {
				"index": new_target,
				"stack": 0,
				"tags": {},
				"level": x.level
			}
			x.mydictkey = str(randomnewkey)
			
			x.deactivate = false
			x.remove_queued = false
			x.price_modifier_mult = 1
			x.price_modifier_add = 0
			x.stack = 0
			x.setup_button()
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2153(mainscreen: main = null, mybutton = null):

	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
	
		
func setup_desc_2153(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("-4 TOKENS.\n\nALL CARDS' PRICE MODIFYING EFFECTS ARE PERMANENTLY BUFFED BY +0.04X")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2153(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.card_modif_mult += 0.04
		mainscreen.tokens -= 4
	

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2154(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2154(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("-5% PRICE.\nGAIN 'SLEEPING PILL', THAT MODIFIES THE PRICE BY -$10.")
	
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
		#	desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
		#	desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2154(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
#	var del_targets : Array[pill]
#
#	if mainscreen.all_pill_buttons.size() > 0:
##		for x in mainscreen.all_pill_buttons:
##			if x.myindex == null:
##				del_targets += [x]
##
##		if del_targets.size() == 0:
##			for x in mainscreen.all_pill_buttons:
##				del_targets += [x]
##
##		var target = del_targets.pick_random()
##
##		target.audio_pill_delete.play()
##
##		mainscreen.all_pill_indexes.erase(target.myindex)
##		mainscreen.all_pill_buttons.erase(target)
##
##		target.queue_free()
#


	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		for x in 1:
			if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
				mainscreen.add_new_pill(int(1))
		
		#mybutton.deactivate = true
		
#		mainscreen.removed_card.emit()
#		#mainscreen.play_stop_audio.play()
#		mybutton.animation_player.play("inactive_bounce")
#		mybutton.remove_queued = true
#		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1








func active_item_2155(mainscreen: main = null, mybutton = null):

	mainscreen.new_stock.base_volatility = 0
	mainscreen.last_used_skill = mybutton.myindex
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
	
		
func setup_desc_2155(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("THIS CARD TRANSFORMS INTO A RANDOM RED (NEGATIVE) RARE CARD WHEN THE GAME STARTS.")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2155(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.card_modif_mult += 0.03
		mainscreen.tokens -= 3
	

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1158(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1158(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN +1 TOKEN.\n\nIF PRICE IS UNDER $100, GAIN AN EXTRA +1 TOKEN.\nIF PRICE IS UNDER $10, GAIN AN EXTRA +1 TOKEN.\nIF PRICE IS UNDER $1, GAIN AN EXTRA +1 TOKEN.\nIF PRICE IS UNDER $0.1, GAIN AN EXTRA +1 TOKEN.")
	if mybutton != null:
		var vol = (0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+10000000%", loc_numbers(str(vol*100)) + "%")
		else:
			desc = desc.replace("10000000%", loc_numbers(str(vol*100)) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1158(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += 1
		
		if mainscreen.current_price < 100:
			mainscreen.tokens += 1
		
		if mainscreen.current_price < 10:
			mainscreen.tokens += 1
		
		if mainscreen.current_price < 1:
			mainscreen.tokens += 1
		
		if mainscreen.current_price < 0.1:
			mainscreen.tokens += 1
		
		
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2156(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#
#		var vol : float = ((100/mainscreen.current_price)-1)
#		mainscreen.new_stock.base_volatility = vol
#
#		if vol * mainscreen.current_price > 99 and vol * mainscreen.current_price < 101:
#			pass
#		else:
#			mybutton.remaining_repeat_count += 1
#
		if mainscreen.current_price > 10:
			mainscreen.new_stock.base_volatility = 10
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2129)]["cost_dir"])
		
		
		else:
			mainscreen.new_stock.base_volatility = 0
			mainscreen.last_used_skill = mybutton.myindex
			mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
			
				
			
	
		
	else:

		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2156(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF THE PRICE IS OVER $10, SET THE PRICE TO $10.\n\nTHEN, LOSE ALL TOKENS.")
	if mybutton != null:
		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF THE PRICE IS OVER $10, SET THE PRICE TO $10.\n\nTHEN, LOSE ALL TOKENS.")
	
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
			
	return desc
	
func on_visible_trigger_2156(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):

	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.current_price >= 9.999 and mainscreen.current_price <= 10.001:
			mainscreen.tokens = 0
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		if mainscreen.current_price < 101 and mainscreen.current_price > 99:
#			mainscreen.full_deck.erase(str(mybutton.mydictkey))
#			if mybutton.remove_queued == false:
#				mainscreen.removed_card.emit()
#				#mainscreen.play_stop_audio.play()
#
#			mybutton.remove_queued = true
			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




	

func active_item_1159(mainscreen: main = null, mybutton = null):
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		if mybutton.get_index() == mybutton.stack - 1: 
			mainscreen.new_stock.base_volatility =((mybutton.stack/100) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		else:
			mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1159(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF QUEUED IN SLOT 1, +?% PRICE AND GAIN +1 TOKEN.\n\nTHEN, INCREASE THE TARGET SLOT NUMBER BY +1, EFFECT BY +1%, AND TOKEN BONUS BY +1.")
	
	if mybutton != null:
		
		var vol = ((mybutton.stack/100) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+?", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("?", loc_numbers(str(vol*100)))
			
		desc = desc.replace("1", loc_numbers(str(mybutton.stack)))
		
		
	else:
		desc = desc.replace("?", loc_numbers(str(1)))
		
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n(TRIGGER COUNT +" + str(mybutton.level) + ")"
			
	return desc
	
	
func on_visible_trigger_1159(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mybutton.get_index() == mybutton.stack - 1:
			mybutton.stack += 1
		
	
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	




func active_item_2157(mainscreen: main = null, mybutton = null):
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
#		var n = 0
#		for x in mainscreen.queued_skills.get_child_count():
#			if n != mybutton.get_index():
#				var target = mainscreen.queued_skills.get_child(n)
#				if target != self and target.is_eternal == false and target.id.has(8) and target.remove_queued == false:
#					temp_stack += 1
#					target.deactivate = true
#			n += 1
				
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2157(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF ALL CARDS IN QUEUE ARE SYSTEM TYPES, DELETE ALL OTHER CARDS IN QUEUE.\n\nTHEN, ADD TWO STACKS TO A RANDOM NON-CURSED PERK.")
	
	if mybutton != null:
		var vol = (-0.05 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-5", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("-5", "+" + loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2157(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var all_system = true
		var hasno_deleted = false
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				var target = x
				if target.id.has(2) == false:
					all_system = false
				if target != mybutton and target.remove_queued == false:
					hasno_deleted = true
					
		if all_system == true and hasno_deleted == true:
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					var target = x
					if target != mybutton and target.is_eternal == false and target.remove_queued == false:
						mainscreen.removed_card.emit()
						#mainscreen.play_stop_audio.play()
						target.remove_queued = true
						mainscreen.full_deck.erase(str(target.mydictkey))
					
						target.animation_player.play("inactive_bounce")
			
			
			var has_other_passives = false
			var n = 0
			
			for x in mainscreen.all_passive_indexes.size():
				if mainscreen.all_passive_indexes[n] < 2500:
					has_other_passives = true
				n += 1
				
			if has_other_passives == true:
				var target = mainscreen.all_passive_indexes.pick_random()
				while target >= 2500:
					target = mainscreen.all_passive_indexes.pick_random()
				
				for x in 2:
					mainscreen.add_new_passive_button(target, true)

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1160(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
	
		#var temp_stack:float = 0.0

				
		mainscreen.new_stock.base_volatility =((mybutton.stack/100) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1160(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+2% PRICE.\n\nIF THERE ARE NO NULL CARDS IN QUEUE, DELETE ALL OTHER CARDS.\nTHEN, PERMANENTLY DOUBLE THIS CARD'S EFFECT.")
	
	if mybutton != null:
		
		
		var vol = ((mybutton.stack/100) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+2", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("2", loc_numbers(str(vol*100)))
		

		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1160(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		var nonull = true
		var all_deleted = true
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				var target = x
				if target.myindex == 1000:
					nonull = false
				if target != mybutton and target.remove_queued == false:
					all_deleted = false
				
					
		if nonull == true and all_deleted == false:
			mybutton.stack *= 2
			
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					var target = x
					if target != mybutton and target.is_eternal == false and target.remove_queued == false:
						mainscreen.removed_card.emit()
						#mainscreen.play_stop_audio.play()
						target.remove_queued = true
						mainscreen.full_deck.erase(str(target.mydictkey))
					
						target.animation_player.play("inactive_bounce")
						
						
			
			
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2158(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var index = mybutton.get_index()
		var vol = 0.00
		

		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1007)]["cost"], ItemDic.norm_items[str(1007)]["cost_dir"])
		
		
	else:
		
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_2158(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("ADD 5 COPIES OF THE RIGHT ADJACENT CARD INTO THE DECK.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.\n\n(COPIED CARDS WILL BE ADDED TO THE DISCARD PILE.)")
	var vol = 0.01
	

	if mybutton != null:
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
				desc = desc.replace("+1", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("1", loc_numbers(str(vol*100)))
			desc = desc.replace("aaa", str(mybutton.level))
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
		
	return desc
	
func on_visible_trigger_2158(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		

		if mainscreen.queued_skills.get_child_count() > mybutton.get_index()+1:	
			if mainscreen.queued_skills.get_child(index+1).remove_queued == false and mainscreen.queued_skills.get_child(index+1).myindex != 1114:
				var target1 = mainscreen.queued_skills.get_child(index+1)
				if target1.remove_queued == false:
					target1.animation_player.play("inactive_bounce")
					
					for x in 5:
						var newkey = randi_range(1,10000)
				
						while mainscreen.full_deck.keys().has(str(newkey)):
							newkey = randi_range(1,10000)
						
						mainscreen.full_deck[str(newkey)] = {
							"index": target1.myindex,
							"stack": target1.stack,
							"tags": target1.tags,
							"level": mybutton.level
						}	
						
						mainscreen.current_trash_deck[str(newkey)] = {
							"index": target1.myindex,
							"stack": target1.stack,
							"tags": target1.tags,
							"level": mybutton.level
						}	
				
				
	
		if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true


	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_1161(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		var vol = 0.1
		for x in floor(mybutton.stack / 50.0):
			vol *= 2
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1161(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+10% PRICE.\nLOSE ALL TOKENS.\n\nTHIS CARD'S EFFECT IS DOUBLED FOR EVERY 50 TOKENS IT CONSUMED.")
	if mybutton != null:
		var ori = 0.1
		
		for x in floor(mybutton.stack / 50.0):
			ori *= 2
			
		var vol = (ori + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+10", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("10", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1161(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mybutton.stack += mainscreen.tokens
		mainscreen.tokens = 0
		
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1




func active_item_2159(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		var vol = 0.00
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2159(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF HOLDING LESS THAN 10 TOKENS, GAIN +100 TOKENS AND DELETE THIS CARD.")
	if mybutton != null:
		var ori = 0.04
		
		for x in floor(mybutton.stack / 100.0):
			ori *= 2
			
		var vol = (ori + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+4", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("4", loc_numbers(str(vol*100)))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_2159(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if mainscreen.tokens <= 10:
			mainscreen.tokens += 100
			
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true
			
			
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_1162(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_1162(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("+1 CARD QUEUE SLOT.\n\nTHIS CARD HAS 4 IN 5 CHANCE TO BE DELETED AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (0.1 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("10", loc_numbers(str(vol*100)))
			desc = desc.replace("4", str(mybutton.stack))
		else:
			desc = desc.replace("+10", loc_numbers(str(vol*100)))
			desc = desc.replace("4", str(mybutton.stack))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1162(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		#mainscreen.tokens += 20
		mainscreen.skill_slot += 1
		
#		if mybutton.stack > 0:
#			mybutton.stack -= 1
			
		if randi_range(1,5) != 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true

			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	







func active_item_2160(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1004)]["cost"], ItemDic.norm_items[str(1004)]["cost_dir"])
		
func setup_desc_2160(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("-20% PRICE.\n\nTHIS CARD HAS 1 IN 2 CHANCE TO BE DELETED AFTER TRIGGERING.")
	if mybutton != null:
		var vol = (-0.2 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("-20", loc_numbers(str(vol*100)))
			#desc = desc.replace("4", str(mybutton.stack))
		else:
			desc = desc.replace("-20", "+" + loc_numbers(str(vol*100)))
			#desc = desc.replace("4", str(mybutton.stack))
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2160(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		#mainscreen.tokens += 20
		#mainscreen.skill_slot += 1
		
#		if mybutton.stack > 0:
#			mybutton.stack -= 1
			
		if randi_range(1,2) != 1:
			mainscreen.full_deck.erase(str(mybutton.mydictkey))
			if mybutton.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				
			mybutton.remove_queued = true

			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1	







func active_item_1163(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1163(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN A RANDOM RARE PILL.\n\nTHIS CARD IS DELETED AFTER TRIGGERING.")
	
	if mybutton != null:
		var vol = (-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1163(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
#	var del_targets : Array[pill]
#
#	if mainscreen.all_pill_buttons.size() > 0:
##		for x in mainscreen.all_pill_buttons:
##			if x.myindex == null:
##				del_targets += [x]
##
##		if del_targets.size() == 0:
##			for x in mainscreen.all_pill_buttons:
##				del_targets += [x]
##
##		var target = del_targets.pick_random()
##
##		target.audio_pill_delete.play()
##
##		mainscreen.all_pill_indexes.erase(target.myindex)
##		mainscreen.all_pill_buttons.erase(target)
##
##		target.queue_free()
#


	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var target = PillsDic.uncommon_pill_pool.pick_random()
		
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			mainscreen.add_new_pill(int(target))
			
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
		mybutton.animation_player.play("inactive_bounce")
		mybutton.remove_queued = true
		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1







func active_item_2161(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var n = 0
		var vol : float = 0.0
		
		if mainscreen.all_pill_indexes.size() == mainscreen.max_pill:
			for x in mainscreen.all_pill_buttons:
				x.is_disabled = true
				x.interact_button.visible = false
				
				
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1005)]["cost"], ItemDic.norm_items[str(1005)]["cost_dir"])
		
		
func setup_desc_2161(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN +4 TOKENS FOR EVERY PILL OWNED.\nTHEN, DELETE ONE RANDOM PILL.")
	if mybutton != null:
		var n = 0
		var vol : float = 0.0
		
		vol += mainscreen.all_pill_indexes.size() * 0.02
		
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol < 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))
		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", "0")

			
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
func on_visible_trigger_2161(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	

	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var all_pills : Array
		
		for x in mainscreen.all_pill_buttons:
			if x.myindex != null:
				
				all_pills += [x]
				
				mainscreen.tokens += 4
		
		if all_pills.size() > 0:
			var x = all_pills.pick_random()
			x.is_disabled = true
			x.interact_button.visible = false

			x.audio_pill_delete.play()
			
			mainscreen.all_pill_indexes.erase(x.myindex)
			
			x.myindex = null
			x.interact_button.visible = false
			
			x.setup()
			
			mainscreen.pill_hbox.move_child(x, 0)
			

			
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
	
func on_discard_1164(mainscreen: main = null, mybutton = null):
	mybutton.stack += 1
	
	if int(mybutton.stack) % 10 == 0:
		var has_other_passives = false
		var n = 0
		
		for x in mainscreen.all_passive_indexes.size():
			if mainscreen.all_passive_indexes[n] < 2500:
				has_other_passives = true
			n += 1
			
		if has_other_passives == true:
			var target = mainscreen.all_passive_indexes.pick_random()
			while target >= 2500:
				target = mainscreen.all_passive_indexes.pick_random()

			mainscreen.add_new_passive_button(target, true)

func active_item_1164(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		
		var vol = 0
		
		mainscreen.new_stock.base_volatility =(vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult

		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_1164(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("EVERY 10TH TIME THIS CARD IS DISCARDED, ADD A STACK TO A RANDOM NON-CURSED PERK.\n\n(DISCARDED XXX TIMES)")
	
	if mybutton != null:
		var vol = (mybutton.stack)/100
		
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol <= 0:
			desc = desc.replace("XXX", loc_numbers(str(mybutton.stack)))

		else:
			desc = desc.replace("XXX", loc_numbers(str(mybutton.stack)))

	else:
		desc = desc.replace("XXX", str(0))

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1164(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func setup_on_draw_2162(mainscreen: main = null, mybutton = null):

	if mybutton.view_only == false:
		mybutton.animation_player.play("inactive_bounce")
		mainscreen.tokens += 5
		
#		if mybutton.stack > 3:
#			mybutton.stack -= 1
		
	
func active_item_2162(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_2162(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("EVERY TIME THIS CARD IS DRAWN FROM THE DECK, +5 TOKENS.")
#	if mybutton != null:
#		var modif_final : float = (10 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
#		modif_final = snappedf(modif_final, 0.01)
#		#desc = "+" + str(modif_final) + tr("% PRICE")
#
		#desc = desc.replace("15", loc_numbers(str(mybutton.stack)))
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2162(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	



func active_item_1165(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		
		mainscreen.new_stock.base_volatility =(0.00 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1009)]["cost"], ItemDic.norm_items[str(1009)]["cost_dir"])
		
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1006)]["cost"], ItemDic.norm_items[str(1006)]["cost_dir"])
		
		
func setup_desc_1165(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GIVE +1 TRIGGER COUNT TO ALL NON-TOOL CARDS ON THE RIGHT.")
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
	
	
func on_visible_trigger_1165(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	
	check_signal(mainscreen,mybutton)
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		var index = mybutton.get_index()
		
		#var target = mainscreen.queued_skills.get_children().pick_random()
		
		for target in mainscreen.queued_skills.get_children():
			if target is MySkillButton:
				if target.get_index() > mybutton.get_index() and target != mybutton and target.id.has(12) == false:
					target.remaining_repeat_count += 1
					target.animation_player.play("inactive_bounce")
					
	
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func active_item_2163(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:

		mainscreen.new_stock.base_volatility =(-0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])

	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
		
		
func setup_desc_2163(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("1 IN 2 CHANCE TO GAIN A STIMULANT PILL AFTER TRIGGERING.\n\n(STIMULANT GIVES PERMANENT +1 TRIGGER COUNT TO THE FIRST CARD IN QUEUE.)")
	
	if mybutton != null:
		var vol = (-0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", str(vol*100))
		else:
			desc = desc.replace("0", str(mybutton.stack))
			desc = desc.replace("-5", "+" + str(vol*100))
			
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2163(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	
	check_signal(mainscreen,mybutton)
	
#	var del_targets : Array[pill]
#
#	if mainscreen.all_pill_buttons.size() > 0:
##		for x in mainscreen.all_pill_buttons:
##			if x.myindex == null:
##				del_targets += [x]
##
##		if del_targets.size() == 0:
##			for x in mainscreen.all_pill_buttons:
##				del_targets += [x]
##
##		var target = del_targets.pick_random()
##
##		target.audio_pill_delete.play()
##
##		mainscreen.all_pill_indexes.erase(target.myindex)
##		mainscreen.all_pill_buttons.erase(target)
##
##		target.queue_free()
#


	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		if randi_range(1,2) == 1:

			if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
				mainscreen.add_new_pill(int(5))
				
#		mainscreen.removed_card.emit()
#		#mainscreen.play_stop_audio.play()
#		mybutton.animation_player.play("inactive_bounce")
#		mybutton.remove_queued = true
#		mainscreen.full_deck.erase(str(mybutton.mydictkey))

		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1






func setup_on_draw_1166(mainscreen: main = null, mybutton = null):
	
	print("!!52 draw check-------")
	#if mainscreen.end_day_shop == null:
	if mybutton.tags.has("last_trigger_day") == false:
		mybutton.stack = 0
		print("!!52 draw check false")
	elif mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day - 1 and mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day:
		mybutton.stack = 0
		print("!!52 draw check,",mybutton.tags["last_trigger_day"])

func active_item_1166(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		
		var vol = 0.0
		
		for x in mybutton.stack:
			vol *= 2
			
		mainscreen.new_stock.base_volatility =((vol) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1166(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("GAIN +yyy TOKEN(S).\n\nAMOUNT INCREASES BY +1 FOR EACH CONSECUTIVE DAY THIS CARD HAS TRIGGERED.\n\nEFFECT RESETS WHEN CONSECUTIVE STREAK IS BROKEN.")
	if mybutton != null:
		

		desc = desc.replace("yyy", str(mybutton.stack))
	
			
			
		var vol = 0.02
		
		for x in mybutton.stack:
			vol *= 2
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol <= 0:
			desc = desc.replace("+xxx", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("xxx", loc_numbers(str(vol*100)))

	else:
		desc = desc.replace("xxx", str(2))
		desc = desc.replace("yyy", "0")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1166(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
	mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.tokens += mybutton.stack
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_day_end_1166(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mybutton.stack += 1





func setup_on_draw_2164(mainscreen: main = null, mybutton = null):
	
	print("!!52 draw check-------")
	#if mainscreen.end_day_shop == null:
	if mybutton.tags.has("last_trigger_day") == false:
		mybutton.stack = 0
		print("!!52 draw check false")
	elif mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day - 1 and mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day:
		mybutton.stack = 0
		print("!!52 draw check,",mybutton.tags["last_trigger_day"])

func active_item_2164(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		
		var vol = -0.15
			
		mainscreen.new_stock.base_volatility =((vol) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2164(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("-15% PRICE.\n\nIF BEING PLAYED FOR 10+ CONSECUTIVE DAYS, ADD A STACK TO A RANDOM NON-CURSED PERK AFTER TRIGGERING.\n(CURRENTLY: yyy)")
	if mybutton != null:
		

		desc = desc.replace("yyy", str(mybutton.stack))
	
			
			
		var vol = -0.15
		
			
		vol = (vol + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		
		if vol <= 0:
			desc = desc.replace("-15", loc_numbers(str(vol*100)))

		else:
			desc = desc.replace("-15", "+" + loc_numbers(str(vol*100)))

	else:
		#desc = desc.replace("xxx", str(2))
		desc = desc.replace("yyy", "0")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2164(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
	mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		if mybutton.stack >= 10:
			
			var has_other_passives = false
			var n = 0
			
			for x in mainscreen.all_passive_indexes.size():
				if mainscreen.all_passive_indexes[n] < 2500:
					has_other_passives = true
				n += 1
				
			if has_other_passives == true:
				var target = mainscreen.all_passive_indexes.pick_random()
				while target >= 2500:
					target = mainscreen.all_passive_indexes.pick_random()

				mainscreen.add_new_passive_button(target, true)
				
				
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_day_end_2164(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mybutton.stack += 1





func active_item_1167(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1167(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("THIS CARD TRANSFORMS INTO A RANDOM GREEN CARD WITHIN AVAILABLE TYPES WHEN THE GAME STARTS.")
	if mybutton != null:
		var vol = (0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+15%", str(vol*100) + "%")
		else:
			desc = desc.replace("15%", str(vol*100) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1167(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		mainscreen.tokens -= 2
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1



func active_item_2165(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_2165(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("THIS CARD TRANSFORMS INTO A RANDOM RED CARD WITHIN AVAILABLE TYPES WHEN THE GAME STARTS.")
	if mybutton != null:
		var vol = (0.15 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		vol = snappedf(vol, 0.001)
		if vol < 0:
			desc = desc.replace("+15%", str(vol*100) + "%")
		else:
			desc = desc.replace("15%", str(vol*100) + "%")

	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_2165(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
#	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
#		mainscreen.tokens -= 2
		
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1





func setup_on_draw_1168(mainscreen: main = null, mybutton = null):
	
	print("!!68 draw check-------")
	if mainscreen.end_day_shop == null:
		if mybutton.tags.has("last_trigger_day") == false:
			mybutton.stack = 0
			print("!!68 draw check false")
		elif mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day - 1 and mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day:
			mybutton.stack = 0
			print("!!68 draw check,",mybutton.tags["last_trigger_day"])
		else:
			print("!!68 draw check true,",mybutton.tags["last_trigger_day"])
	else:
		#print("!!68 shop check fail,",mybutton.tags["last_trigger_day"])
		if mybutton.tags.has("last_trigger_day") == false:
			mybutton.stack = 0
			print("!!68 draw check false")
		elif mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day - 1 and mybutton.tags["last_trigger_day"] != mainscreen.today_rework_day:
			mybutton.stack = 0
			print("!!68 draw check,",mybutton.tags["last_trigger_day"])
func active_item_1168(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false  and mybutton.long_deactivate == false:
		
		
		var vol = 0
		
#		for x in mybutton.stack:
#			vol *= 2
			
		mainscreen.new_stock.base_volatility =((vol) + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
			
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
	else:
		mainscreen.new_stock.base_volatility = 0
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(1002)]["cost"], ItemDic.norm_items[str(1002)]["cost_dir"])
		
		
func setup_desc_1168(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("+$xxx.\n\nAMOUNT INCREASED BY +$25 FOR EACH CONSECUTIVE DAY THIS CARD HAS TRIGGERED.\n(CURRENTLY: yyy)\n\nEFFECT RESETS WHEN CONSECUTIVE STREAK IS BROKEN.")
	if mybutton != null:
		

		desc = desc.replace("yyy", str(mybutton.stack))
	
		var income = 100
		for x in mybutton.stack:
			income += 25
			

			

		desc = desc.replace("xxx", loc_numbers(str(income)))



	else:
		desc = desc.replace("xxx", str(100))
		desc = desc.replace("yyy", "0")
		
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1168(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	
	var income = 100
	for x in mybutton.stack:
		income += 25
	
	mainscreen.balance += income
	
	mainscreen.full_deck[str(mybutton.mydictkey)]["tags"]["last_trigger_day"] = mainscreen.today_rework_day
	mybutton.tags["last_trigger_day"] = mainscreen.today_rework_day
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1


func on_day_end_1168(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	mybutton.stack += 1






func on_discard_1169(mainscreen: main = null, mybutton = null):
	mainscreen.hand_modify_cost = 0
	mainscreen.free_hand_modif = 1
	if randi_range(1,5) == 1:
		mainscreen.on_pill = true
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		mainscreen.hand_mode_norm = true
		mainscreen.remove_mode_button.disabled = true
		mainscreen.move_mode_button.disabled = true
		mainscreen.merge_mode_button.disabled = true
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false

		

		var target = mybutton
				
		if target.remove_queued == false:
			
			
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
			target.animation_player.play("inactive_bounce")
			target.remove_queued = true
			mainscreen.full_deck.erase(str(target.mydictkey))
		
			await get_tree().create_timer(0.1335*4*Engine.time_scale).timeout
			
			
			target.grey_block.visible = true
			target.skillmode_thumb.visible = false
			#mainscreen.remove_skill(target)
				
		
		mainscreen.buy_queued_button.disabled = false
		mainscreen.skip_round_button.disabled = false
		mainscreen.remove_mode_button.disabled = false
		mainscreen.move_mode_button.disabled = false
		mainscreen.merge_mode_button.disabled = false
		
		mainscreen.hand_mode_remove = true
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = false
		
		mainscreen.on_pill = false



func active_item_1169(mainscreen: main = null, mybutton = null):
	if mybutton.remove_queued == false and mybutton.deactivate == false and mybutton.long_deactivate == false:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])
	else:
		mainscreen.new_stock.base_volatility =(0.0 + (mybutton.price_modifier_add/100)) * mybutton.price_modifier_mult
		
		mainscreen.last_used_skill = mybutton.myindex
		mainscreen.new_stock.check_data(ItemDic.norm_items[str(100)]["cost"], ItemDic.norm_items[str(100)]["cost_dir"])


func setup_desc_1169(mainscreen: main = null, mybutton = null) -> String:
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("RESET MOVE AND DISCARD COST WHEN THIS CARD IS DISCARDED FROM QUEUE.\n\nTHIS CARD HAS 1 IN 5 CHANCE TO DELETE ITSELF AFTER BEING DISCARDED.")
	if mybutton != null:
		var modif_final : float = (10 + mybutton.price_modifier_add) * mybutton.price_modifier_mult
		modif_final = snappedf(modif_final, 0.01)
		#desc = "+" + str(modif_final) + tr("% PRICE")
		
		desc = desc.replace("10", loc_numbers(str(modif_final)))
	if mybutton != null:
		if mybutton.level > 0:
			desc += "\n\n" + "(" + tr("TRIGGER COUNT +aaa") + ")"
			desc = desc.replace("aaa", str(mybutton.level))
	return desc
	
func on_visible_trigger_1169(mainscreen: main = null, mybutton:MySkillButton = skill_dummy):
	check_signal(mainscreen,mybutton)
	if mybutton.scale.x < 3:
		mybutton.scale *= 1.1
	mybutton.play_bounce()
	mybutton.has_triggered_for += 1
	
	
