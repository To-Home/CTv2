extends Node

class_name passivedic


var main_dummy = load("res://MainScreen.tscn")
#var norm_pool : Array = ["2035","2036","2037","2040","2045","2047","2048","2049","2051"]
var norm_pool : Array = ["2005","2012","2014","2023","2029","2030","2031","2051","2035","2036","2037","2039","2040","2045","2048","2049","2054","2055"]
#var rare_pool : Array = ["2034","2038","2046"]
var rare_pool : Array = ["2001","2011","2006", "2007", "2008","2015","2018","2025","2027", "2028","2026","2056","2034","2038","2046","2047","2058"]
#var legendary_pool : Array = ["2050","2052","2053"]
var legendary_pool : Array = ["2002","2009","2019","2032","2052","2053","2057"]
var cursed_pool: Array = ["2020","2501","2502","2508","2511","2510","2505","2506","2512","2513"]

#var event_pool : Array = ["10004"]
#var event_pool : Array = ["10021", "10022","10014"]
var event_pool : Array = ["10001", "10003","10004","10006","10008","10011","10014","10015","10016","10017","10018","10019","10020","10021","10022"]
#var all_event_pool : Array = ["10001", "10008"]
#var all_event_pool : Array = ["10004"]
#var all_event_pool : Array = ["10021", "10022","10014"]
var all_event_pool : Array = ["10001", "10003","10004","10006","10008","10011","10014","10015","10016","10017","10018","10019","10020","10021","10022"]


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
	
	
var norm_items : Dictionary = {
	"0" : {
		"name" : ("PAWN"),
		"thumbnail" : load("res://Graphics/UI/advisors/pawn.png"),
		"desc" : "*1.5 LEVERAGE ON SELL",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1" : {
		"name" : ("SHAREHOLDER"),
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
	
	
	"999" : {
		"name" : tr("LOCKED"),
		"thumbnail" : load("res://Graphics/UI/remakeskillicons/lock.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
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
		"name" : ("SQUIRE"),
		"thumbnail" : load("res://Graphics/UI/advisors/squire.png"),
		"desc" : "+1 SHARES EVERY TIME AN ITEM HAS BEEN TRIGGERED",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	
	"2001" : {
		"name" : tr("RECYCLER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/recycle.png"),
		"desc" : "EVERY TIME A QUEUED CARD IS REMOVED, PRICE +9%",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2002" : {
		"name" : tr("RAPIDFIRE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rapidfire.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2003" : {
		"name" : tr("REBOUND"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rebound.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2004" : {
		"name" : tr("ON THE ROLL"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/on_a_roll.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2005" : {
		"name" : tr("CROWLIKE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/crowlike.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2006" : {
		"name" : tr("POACHER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/poacher.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2007" : {
		"name" : tr("FOMO"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/fomo.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2008" : {
		"name" : tr("RISK TAKER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/risktaker.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2009" : {
		"name" : tr("ONE TRICK PONY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/pony.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2010" : {
		"name" : tr("CONTRARIAN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/CONTRARIAN.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2011" : {
		"name" : tr("EFFICIENT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/efficient.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2012" : {
		"name" : tr("STRATEGIST"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/strategist.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2013" : {
		"name" : tr("CLOWN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/clown.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2014" : {
		"name" : tr("ANTIWORK"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/antiwork.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2015" : {
		"name" : tr("SOCIAL BUTTERFLY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/butterfly.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2016" : {
		"name" : tr("TOGETHER STRONG"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/together_strong.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2017" : {
		"name" : tr("BOTTOM FISHER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/fishing.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2018" : {
		"name" : tr("FEEDER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/feeder.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2019" : {
		"name" : tr("GORILLA MARKETING"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/gorilla.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2020" : {
		"name" : tr("PAY TO WORK"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/paytowork.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2021" : {
		"name" : tr("OPTIONEER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/option.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 10
	},
	
	"2022" : {
		"name" : tr("SCHEMER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/schemer.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	
	"2023" : {
		"name" : tr("FINAL SPRINT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/sprint.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2024" : {
		"name" : tr("DEALER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/dealer.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2025" : {
		"name" : tr("ADDICT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/addict.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2026" : {
		"name" : tr("PHARMACIST"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/pharmacist.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2027" : {
		"name" : tr("OVERDOSE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/overdose.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0
	},
	
	"2028" : {
		"name" : tr("BIGGER BRAIN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/intelligence.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2029" : {
		"name" : tr("CONSISTENT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/consistent.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2030" : {
		"name" : tr("NOT MY BUSINESS"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/notmybusiness.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2031" : {
		"name" : tr("ACCELERATE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/accel.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2032" : {
		"name" : tr("COPYCAT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/copycat.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 1
	},
	
	"2033" : {
		"name" : tr("CORRUPTED"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/corruption.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2034" : {
		"name" : tr("HOSTILE TAKEOVER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/hostile_takeover.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2035" : {
		"name" : tr("REVOLUTIONARY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/revolutionary.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2036" : {
		"name" : tr("ONE TOOL"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/one_tool.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2037" : {
		"name" : tr("CONSUMERIST"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/consumerist.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2038" : {
		"name" : tr("AUTOMATIVE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/automative.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2039" : {
		"name" : tr("CONTROL FREAK"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/control_freak.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2040" : {
		"name" : tr("DATA MINER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/data_miner.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2045" : {
		"name" : tr("PERSISTENT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/steady.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2046" : {
		"name" : tr("COMMON GROUND"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/common_ground.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2047" : {
		"name" : tr("VIP"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/vip.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2048" : {
		"name" : tr("HOT TEMPERED"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/hot_tempered.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2049" : {
		"name" : tr("RUNNERS UP"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/runners_up.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2050" : {
		"name" : tr("DOUBLE DOWN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/double_down.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2051" : {
		"name" : tr("LUCKY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/lucky.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2052" : {
		"name" : tr("RICH GET RICHER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rich_get_richer.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2053" : {
		"name" : tr("RESETTER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/resetter.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2054" : {
		"name" : tr("THE SHORT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/the_short.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2055" : {
		"name" : tr("THE LONG"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/the_long.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2056" : {
		"name" : tr("UNDERDOG"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/underdog.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2057" : {
		"name" : tr("JOKER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/joker.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2058" : {
		"name" : tr("ARCHER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/archer.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	
	"2501" : {
		"name" : tr("FINAL SPRINT+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/sprint+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2502" : {
		"name" : tr("RAPIDFIRE+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/rapidfire+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2503" : {
		"name" : tr("CONSISTENCE+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/consistent+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2504" : {
		"name" : tr("ANTIWORK+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/antiwork+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2505" : {
		"name" : tr("PHARMACIST+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/pharmacist+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2506" : {
		"name" : tr("BIGGER BRAIN+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/bigger_brain+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2507" : {
		"name" : tr("NAIVE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/corruption.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2508" : {
		"name" : tr("DOUBLE DOWN+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/quadruple_down.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2509" : {
		"name" : tr("FICKLE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/corruption.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2510" : {
		"name" : tr("JUNKY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/junky.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2511" : {
		"name" : tr("ANNIHILATE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/omnicidal.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	"2512" : {
		"name" : tr("SEEKER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/occult.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 3
	},
	
	"2513" : {
		"name" : tr("ACCELERATE+"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/accel+.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 50
	},
	
	
	"10000" : {
		"name" : tr("placeholder"),
		"thumbnail" : load("res://Graphics/UI/skills/snail.png"),
		"desc" : "null",
		"price" : 1,
		"sellprice" : 1,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	
	
	"10001" : {
		"name" : tr("RECESSION"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_recession2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7]
	},
	
	"10002" : {
		"name" : tr("UNUSUAL ACTIVITY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_unusual.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : []
	},
	
	"10003" : {
		"name" : tr("UNCERTAINTY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_uncertainty.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10004" : {
		"name" : tr("UPTURN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_correction.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10005" : {
		"name" : tr("VOLATILE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_volatile.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4]
	},
	
	"10006" : {
		"name" : tr("ZERO-INTEREST"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_zeroint.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4]
	},
	
	"10007" : {
		"name" : tr("FALLING KNIFE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_volatile.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : []
	},
	
	"10008" : {
		"name" : tr("PICKER'S MARKET"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/picker.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	"10009" : {
		"name" : tr("ONE SHOT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/oneshot.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : []
	},
	"10010" : {
		"name" : tr("none"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_volatile.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5
	},
	
	
	"10011" : {
		"name" : tr("CHOICES MATTER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_choices_matter.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [4,5,6,7,8]
	},
	
	"10012" : {
		"name" : tr("OVERHEATED"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_overheated.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [4,5,6,7]
	},
	
	"10013" : {
		"name" : tr("MONOPOLY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_antimonopoly.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10014" : {
		"name" : tr("RESTRUCTURING"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_restructuring.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10015" : {
		"name" : tr("STAMPEDE"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_stampede.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [3,4,5,6,7]
	},
	
	
	"10016" : {
		"name" : tr("LOCKDOWN"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/lockdown.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10017" : {
		"name" : tr("DULL MARKET"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/dull.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [3,4,5,6,7,8]
	},
	
	"10018" : {
		"name" : tr("HOLIDAYS"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/holiday.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7]
	},
	
	"10019" : {
		"name" : tr("CURSED"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_cursed.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [4,5,6,7,8]
	},
	
	"10020" : {
		"name" : tr("INEFFICIENT"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/inefficient.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	
	"10021" : {
		"name" : tr("BLACK FRIDAY"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/event_blackfriday.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	"10022" : {
		"name" : tr("OIL SHOCK"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/oil_shock.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 5,
		"spawn_week" : [2,3,4,5,6,7,8]
	},
	
	
	
	"20000" : {
		"name" : tr("MANUAL TRADING - III"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20001" : {
		"name" : tr("MANUAL TRADING - I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20002" : {
		"name" : tr("MANUAL TRADING - II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
	"20003" : {
		"name" : tr("MANUAL TRADING - I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
	"20004" : {
		"name" : tr("TOGETHER STRONG I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort3.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20005" : {
		"name" : tr("TOGETHER STRONG II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort3.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20006" : {
		"name" : tr("MONOPOLIZE I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort5.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20007" : {
		"name" : tr("MONOPOLIZE II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort5.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20008" : {
		"name" : tr("BIRD IN HAND"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort4.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20009" : {
		"name" : tr("GRINDSTONE I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort6.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20010" : {
		"name" : tr("GLITCHED I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort7.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20011" : {
		"name" : tr("GLITCHED II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort7.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20012" : {
		"name" : tr("GLITCHED III"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort7.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20013" : {
		"name" : tr("GRINDSTONE II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort6.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20014" : {
		"name" : tr("ROT I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort8.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20015" : {
		"name" : tr("ROT II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort8.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20016" : {
		"name" : tr("SLUSH FUND I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort9.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20017" : {
		"name" : tr("SLUSH FUND II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort9.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20018" : {
		"name" : tr("POPULAR MIND"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort10.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20019" : {
		"name" : tr("BEYOND EARTH"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort11.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20020" : {
		"name" : tr("SLUSH FUND III"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort9.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20021" : {
		"name" : tr("SLUSH FUND IV"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort9.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20100" : {
		"name" : tr("INSIDER TRADING"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort1.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
	"30000" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
	"30001" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30002" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30003" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30004" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30005" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30006" : {
		"name" : tr("DIFFICULTY MODIFIER"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
}

func signal_passive_0(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_0(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
	
func passive_item_0(mainscreen: main = null, mybutton = null):
#	if mybutton.queued_trigger == false:
#		mainscreen.queued_passive_list += [mybutton]
#		mainscreen.trigger_next_passive(mybutton)
#		if mybutton.trait_type == "OBSESSIVE":
#			mainscreen.trigger_next_passive(mybutton)
#	else:
#		mybutton.queued_trigger = false
		mainscreen.lev_stack *= 1.5
		#mybutton.animation_player.play("bounce")

func setup_desc_0(mainscreen: main = null, mybutton = null) -> String:
	var desc = "1.5x LEVERAGE RATIO ON DAY END"
	
	return desc
	
#FORMAT FOR CONNECTING SIGNALS
func signal_passive_1(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1(mainscreen: main = null, mybutton = null):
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

func setup_desc_1(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+4 SHARES ON DAY END"
	
	return desc
		

#FORMAT FOR EDITING VARIABLES
func signal_passive_2(mainscreen: main = null, mybutton = null):
#	if mainscreen.saveload_finished == true:
#		mainscreen.balance += 1000000
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)

func disconnect_passive_2(mainscreen: main = null, mybutton = null):
#	mainscreen.balance -= 1000000
#	print("signal")
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_2(mainscreen: main = null, mybutton = null):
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

func setup_desc_2(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+5% PRICE ON DAY START"
	
	return desc
	




func signal_passive_3(mainscreen: main = null, mybutton = null):
	mainscreen.connect("shop_rerolled" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_3(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("shop_rerolled" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_3(mainscreen: main = null, mybutton = null):
	if randi_range(1,5) == 1:
		mybutton.animation_player.process_mode = 0
		mainscreen.end_day_shop.reroll_cost = 0
	else:
		mybutton.animation_player.process_mode = 4

func setup_desc_3(mainscreen: main = null, mybutton = null) -> String:
	var desc = "WHEN REROLLING SHOP, 20% CHANCE FOR REROLL COST TO RESET TO 0"
	
	return desc



func signal_passive_4(mainscreen: main = null, mybutton = null):
	mainscreen.connect("target_beaten_100" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_4(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("target_beaten_100" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_4(mainscreen: main = null, mybutton = null):
	if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
		mainscreen.add_new_pill(int(PillsDic.norm_items.keys().pick_random()))

func setup_desc_4(mainscreen: main = null, mybutton = null) -> String:
	var desc = "IF TARGET BEATEN BY AT LEAST 100%+, GAIN A RANDOM CONSUMABLE"
	
	return desc
	


func signal_passive_5(mainscreen: main = null, mybutton = null):
	mainscreen.connect("day_over" , mybutton.trait_progress)
	if mainscreen.saveload_finished == true:
		mainscreen.base_token_reward += 2
		mainscreen.max_token_interest += 2
		
func disconnect_passive_5(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	if mainscreen.saveload_finished == true:
		mainscreen.base_token_reward -= 2
		mainscreen.max_token_interest -= 2
		
func passive_item_5(mainscreen: main = null, mybutton = null):
	if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
		mainscreen.add_new_pill(int(PillsDic.norm_items.keys().pick_random()))

func setup_desc_5(mainscreen: main = null, mybutton = null) -> String:
	var desc = " +2 DAILY REWARD GOLD, +2 MAX INTEREST.	"
	
	return desc


func signal_passive_6(mainscreen: main = null, mybutton = null):
	mainscreen.connect("price_fall" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_6(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("price_fall" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_6(mainscreen: main = null, mybutton = null):
	mainscreen.lev_stack *= 1.2
	
func setup_desc_6(mainscreen: main = null, mybutton = null) -> String:
	var desc = "1.2X LEVERAGE RATIO EVERY TIME THE PRICE FALLS"
	
	return desc
	

func signal_passive_7(mainscreen: main = null, mybutton = null):
	mainscreen.connect("drawn_command" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_7(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("drawn_command" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_7(mainscreen: main = null, mybutton = null):
	mainscreen.share_stack += 2
	
func setup_desc_7(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+2 SHARES EVERY TIME A NEW COMMAND IS DRAWN"
	
	return desc



func signal_passive_8(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0
	mainscreen.connect("new_skill_used" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("consecutive_skill_used" , mybutton.passive_queue_sell_3)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_8(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_skill_used" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("consecutive_skill_used" , mybutton.passive_queue_sell_3)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_8(mainscreen: main = null, mybutton = null):
	mybutton.stack += 1

func passive_item2_8(mainscreen: main = null, mybutton = null):
	var x = (1 + (mybutton.stack*0.2))
	mainscreen.lev_stack *= x

func passive_item3_8(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0

func setup_desc_8(mainscreen: main = null, mybutton = null) -> String:
	var xxx
	if mybutton is MyPassiveButton:
		xxx = str(1 + (0.2*mybutton.stack)) + "x "
	else:
		xxx = "1.0x "
	
	var desc = xxx + "LEVERAGE RATIO ON DAY END.\n\nAMOUNT IS INCREASED BY 0.2x PER DIFFERENT COMMAND PLAYED CONSECUTIVELY"
	
	return desc
	
	
	

func signal_passive_9(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 0
	mainscreen.connect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_9(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_9(mainscreen: main = null, mybutton = null):
	mybutton.stack += 1

func passive_item2_9(mainscreen: main = null, mybutton = null):
	var temp : float = mybutton.stack
	temp /= 5
	
	temp = floor(temp) * 0.2
	
	var x : float = (1 + temp)
	
	mainscreen.lev_stack *= x
	print("XXXXXXXXXX: ", x)
	
func setup_desc_9(mainscreen: main = null, mybutton = null) -> String:
	var xxx
	var temp  : float  = mybutton.stack
	temp /= 5
	temp = floor(temp) * 0.2
	
	if mybutton is MyPassiveButton:
		
		xxx = str(1 + temp) + "x "
	else:
		xxx = "1x "
		
	var desc =  xxx + "LEVERAGE RATIO ON DAY END.\n\nAMOUNT IS INCREASED BY 0.2x EVERY TIME 5 COMMANDS ARE PLAYED"
	
	return desc





func signal_passive_10(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mybutton.stack = 30
	mainscreen.connect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_10(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("skill_use_finished" , mybutton.passive_queue_sell)
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell_2)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_10(mainscreen: main = null, mybutton = null):
	if mybutton.stack > 0:
		mybutton.stack -= 1

func passive_item2_10(mainscreen: main = null, mybutton = null):
	mainscreen.share_stack += mybutton.stack
	
func setup_desc_10(mainscreen: main = null, mybutton = null) -> String:
	var xxx
	
	if mybutton is MyPassiveButton:
		xxx = str(mybutton.stack)
	else:
		xxx = "30"
		
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nAMOUNT DECREASES BY 1 EVERY TIME A COMMANDS IS PLAYED"
	
	return desc


func signal_passive_11(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_11(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_11(mainscreen: main = null, mybutton = null):
	mainscreen.share_stack += mainscreen.tokens

func setup_desc_11(mainscreen: main = null, mybutton = null) -> String:
	var xxx = str(mainscreen.tokens)
	
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nGAIN AMOUNT EQUALS TO THE OWNED GOLD AMOUNT"
	
	return desc



func signal_passive_12(mainscreen: main = null, mybutton = null):
	mainscreen.connect("share_changed" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_12(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("share_changed" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_12(mainscreen: main = null, mybutton = null):
	mainscreen.lev_stack *= 1.1

func setup_desc_12(mainscreen: main = null, mybutton = null) -> String:
	var xxx = str(mainscreen.tokens)
	
	var desc = "1.1x LEVERAGE, EVERY TIME THE SHARE AMOUNT CHANGES"
	
	return desc
	
	

func signal_passive_13(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_13(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_13(mainscreen: main = null, mybutton = null):
	var x = (0.5 * floor((100 - mainscreen.current_price)/10))
	
	mainscreen.lev_stack *= (1.5 + x)


func setup_desc_13(mainscreen: main = null, mybutton = null) -> String:
	var x = (0.5 * floor((100 - mainscreen.current_price)/10))
	
	var xxx = str(1.5 + x)
	
	var desc = xxx + "x LEVERAGE ON DAY END.\n\nGAIN AMOUNT INCREASES BY 0.5x FOR EACH $10 UNDER $100 OF CURRENT PRICE"
	
	return desc
	
		
		
		
		
func signal_passive_14(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_14(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_14(mainscreen: main = null, mybutton = null):
	var x = floor(mainscreen.current_price/50) * 5
	
	mainscreen.share_stack += x


func setup_desc_14(mainscreen: main = null, mybutton = null) -> String:
	var x = floor(mainscreen.current_price/50) * 5
	
	var xxx = str(x)
	
	var desc = "+" + xxx + " SHARES ON DAY END.\n\nGAIN AMOUNT INCREASES BY 5 FOR EACH $50 OF CURRENT PRICE"
	
	return desc



func signal_passive_15(mainscreen: main = null, mybutton = null):
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_15(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_15(mainscreen: main = null, mybutton = null):
	var x : float = mainscreen.full_deck.size()
	x /= 100
	
	
	mainscreen.new_stock.base_volatility = x
	mainscreen.temp_tick += 1

	mainscreen.new_stock.check_data(1, 9)
	mainscreen.new_day_for(1)

func setup_desc_15(mainscreen: main = null, mybutton = null) -> String:
	var x = mainscreen.full_deck.size()
	
	var xxx = str(x)
	
	
	var desc = "+" + xxx + "% PRICE ON DAY START.\n\nGAIN AMOUNT INCREASES BY 1% FOR EACH COMMAND IN FULL DECK"
	
	return desc



func signal_passive_100(mainscreen: main = null, mybutton = null):
	mainscreen.connect("hand_sequence_ended" , mybutton.reserve_passive)
	
func disconnect_passive_100(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("hand_sequence_ended" , mybutton.reserve_passive)

func reserve_passive_100(mainscreen: main = null, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
	

func passive_item_100(mainscreen: main = null, mybutton = null):
	mainscreen.share_stack += 1
	#mainscreen.format_new_log(tr("TRIGGERED '+5%'!"))
	
	#DOES NOT GEN NEW DAY
	mainscreen.play_next_skill_is_no_new_day = true
	
	mybutton.queued_trigger = false

func setup_desc_100(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+1 SHARE"
	
	return desc



func signal_passive_101(mainscreen: main = null, mybutton = null):
	mainscreen.connect("p1_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_101(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("p1_card_used" , mybutton.reserve_passive)

func reserve_passive_101(mainscreen: main = null, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
	
func passive_item_101(mainscreen: main = null, mybutton = null):
	mainscreen.new_stock.base_volatility = 0.1
	

	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	#mainscreen.format_new_log("TRIGGERED '10 for 1'!")
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_101(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+10% when '1' is used"
	
	return desc





func signal_passive_102(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mainscreen.remaining_discards += 99
		mainscreen.base_remaining_discards += 99
	
	
func disconnect_passive_102(mainscreen: main = null, mybutton = null):
	if mainscreen.saveload_finished == true:
		mainscreen.remaining_discards -= 99
		mainscreen.base_remaining_discards -= 99

func reserve_passive_102(mainscreen: main = null, mybutton = null):
	pass
	
func passive_item_102(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_102(mainscreen: main = null, mybutton = null) -> String:
	var desc = "+99 DISCARDS PER DAY"
	
	return desc





func signal_passive_103(mainscreen: main = null, mybutton = null):
	mainscreen.connect("change_over_20p" , mybutton.reserve_passive)
	
func disconnect_passive_103(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("change_over_20p" , mybutton.reserve_passive)

func reserve_passive_103(mainscreen: main = null, mybutton = null):
	if mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
func passive_item_103(mainscreen: main = null, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	mybutton.queued_trigger = false
	#mainscreen.format_new_log("TRIGGERED 'BUBBLE'!")
	
func setup_desc_103(mainscreen: main = null, mybutton = null) -> String:
	var desc = "IF TRIGGERED CARD EFFECT WAS BIGGER THAN +/-20%, RETRIGGER IT."
	
	return desc



func signal_passive_104(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult *= 10
	mybutton.stack = 10
	mainscreen.connect("hand_sequence_ended" , mybutton.reserve_passive)
	
func disconnect_passive_104(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult -= mybutton.stack
	mainscreen.disconnect("hand_sequence_ended" , mybutton.reserve_passive)

func reserve_passive_104(mainscreen: main = null, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_104(mainscreen: main = null, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.card_modif_mult /= mybutton.stack
	mybutton.stack -= 0.2
	mainscreen.card_modif_mult *= mybutton.stack
	
	mybutton.queued_trigger = false
	#mainscreen.format_new_log("TRIGGERED 'GOLDEN AGE'!")
	
func setup_desc_104(mainscreen: main = null, mybutton = null) -> String:
	var desc = "ALL CARD EFFECT X10.0.\nTHIS BONUS DECAYS BY 0.1 EVERY TIME A CARD HAS BEEN TRIGGERED."
	
	if mybutton is MyPassiveButton:
		var stacks = snappedf(mybutton.stack, 0.01)
		desc = "ALL CARD EFFECT X" + str(stacks) + ".\nTHIS BONUS DECAYS BY 0.2 EVERY TIME A CARD HAS BEEN TRIGGERED."
		
	return desc



func signal_passive_105(mainscreen: main = null, mybutton = null):
	mainscreen.connect("five_row" , mybutton.reserve_passive)
	
func disconnect_passive_105(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("five_row" , mybutton.reserve_passive)

func reserve_passive_105(mainscreen: main = null, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_105(mainscreen: main = null, mybutton = null):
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
	#mainscreen.format_new_log("TRIGGERED 'CHART PATTERNS'!")
	
func setup_desc_105(mainscreen: main = null, mybutton = null) -> String:
	var desc = "IF FIVE IN A ROW HAS BEEN PLAYED, COPY THE FIRST CARD INTO THE DECK"

	return desc



func signal_passive_106(mainscreen: main = null, mybutton = null):
	mainscreen.connect("one_card_played" , mybutton.reserve_passive)
	
func disconnect_passive_106(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("one_card_played" , mybutton.reserve_passive)

func reserve_passive_106(mainscreen: main = null, mybutton = null):
	if mainscreen.remaining_sells == 0 and mainscreen.phase_is_buy == false:
		if mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		
func passive_item_106(mainscreen: main = null, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.current_queue_skill.remaining_repeat_count += 3
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	mybutton.queued_trigger = false
	
	#mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_106(mainscreen: main = null, mybutton = null) -> String:
	var desc = "IF ONLY ONE CARD IS PLAYED ON THE LAST SELL, RETRIGGER +3"
	
	return desc
	


func signal_passive_107(mainscreen: main = null, mybutton = null):
	mybutton.stack = 0
	mainscreen.connect("p7_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_107(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("p7_card_used" , mybutton.reserve_passive)

func reserve_passive_107(mainscreen: main = null, mybutton = null):
	mainscreen.queued_passive_list += [mybutton]
	mainscreen.queued_passive_tick += 1
		
func passive_item_107(mainscreen: main = null, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.balance += 77 + (mybutton.stack * 7)
	
	mybutton.stack += 1
	
	mybutton.queued_trigger = false
	
	mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_107(mainscreen: main = null, mybutton = null) -> String:
	var desc = "GAIN +$77 EVERY TIME CARD '7' IS TRIGGERED.\n INCREASE GAIN AMOUNT BY $7." 
	
	if mybutton is MyPassiveButton:
		var stack = 77 + (mybutton.stack * 7)
		desc = "BALANCE +$" + str(mainscreen.format_number_big_with_k(stack)) + " EVERY TIME CARD '7' IS TRIGGERED.\n INCREASE GAIN AMOUNT BY $7." 
	
	return desc



func signal_passive_108(mainscreen: main = null, mybutton = null):
	mybutton.stack = 0
	mainscreen.connect("p1_card_used" , mybutton.reserve_passive)
	
func disconnect_passive_108(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("p1_card_used" , mybutton.reserve_passive)

func reserve_passive_108(mainscreen: main = null, mybutton = null):
	if randi_range(1,100) <= 50:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		
func passive_item_108(mainscreen: main = null, mybutton = null):
	mainscreen.play_next_skill_is_no_new_day = true
	
	mainscreen.tokens += 1
	
	mybutton.queued_trigger = false
	
	mainscreen.format_new_log("TRIGGERED 'EXTENSION'!")
	
func setup_desc_108(mainscreen: main = null, mybutton = null) -> String:
	var desc = "EVERY TIME CARD '1' IS TRIGGERED, GAIN 1 TOKEN BY 50% CHANCE" 
	
	return desc



func signal_passive_109(mainscreen: main = null, mybutton = null):
	mainscreen.upgrade_bonus_0 += 1
	mainscreen.upgrade_bonus_1 += 1
	mainscreen.upgrade_bonus_2 += 1
	mainscreen.upgrade_bonus_3 += 1
func disconnect_passive_109(mainscreen: main = null, mybutton = null):
	mainscreen.upgrade_bonus_0 -= 1
	mainscreen.upgrade_bonus_1 -= 1
	mainscreen.upgrade_bonus_2 -= 1
	mainscreen.upgrade_bonus_3 -= 1

func reserve_passive_109(mainscreen: main = null, mybutton = null):

	pass
		
func passive_item_109(mainscreen: main = null, mybutton = null):
	pass
	
func setup_desc_109(mainscreen: main = null, mybutton = null) -> String:
	var desc = "ALL CARDS NUMBERED '3' OR LESS GAINS +1 MAX UPGRADE" 
	
	return desc



func setup_desc_999(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "NOT FOUND YET."
	
	return desc
	

func signal_passive_1001(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1001(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1001(mainscreen: main = null, mybutton = null):
	var num = randi_range(1, mainscreen.all_skill_buttons.size()-1)
	var total_cost = 0

	var target = mainscreen.all_skill_buttons[num]
	total_cost = ItemDic.norm_items[str(target.myindex)]["cost"]

	
	mainscreen.temp_tick += total_cost
	
	target._on_pressed()

func setup_desc_1001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "AT DAY END, TRIGGER ONE RANDOM COMMAND IN HAND"
	
	return desc



func signal_passive_1002(mainscreen: main = null, mybutton = null):
	mainscreen.connect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1002(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_started_complete" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1002(mainscreen: main = null, mybutton = null):
	mainscreen.dup_next_skill = true

func setup_desc_1002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "DUPLICATE THE FIRST PLAYED COMMAND EVERY DAY"
	
	return desc



func signal_passive_1003(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pill_used" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1003(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pill_used" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1003(mainscreen: main = null, mybutton = null):
	if mainscreen.shop_loaded == false:
		mainscreen.lev_stack *= 1.5

func setup_desc_1003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "x1.5 LEVERAGE EVERY TIME A CONSUMABLE IS USED"
	
	return desc


func signal_passive_1004(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1004(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_sell" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1004(mainscreen: main = null, mybutton = null):
	if mainscreen.shop_loaded == false:
		mainscreen.share_stack += 77

func setup_desc_1004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "+77 SHARES ON DAY END, IF PRICE IS BETWEEN $70 TO $80"
	
	return desc



func signal_passive_1005(mainscreen: main = null, mybutton = null):
	mainscreen.connect("passive_triggered" , mybutton.passive_queue_sell)
	mainscreen.connect("day_over" , mybutton.trait_progress)
	
func disconnect_passive_1005(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("passive_triggered" , mybutton.passive_queue_sell)
	mainscreen.disconnect("day_over" , mybutton.trait_progress)
	
func passive_item_1005(mainscreen: main = null, mybutton = null):
	
	if mainscreen.shop_loaded == false:
		mainscreen.share_stack += 1
		mybutton.animation_player.process_mode = 0
	else:
		mybutton.animation_player.process_mode = 4
		

func setup_desc_1005(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = "+1 SHARE EVERY TIME AN ADVISOR HAS BEEN TRIGGERED"
	
	return desc
	
	
	


func can_be_spawned_2001(mainscreen: main = null) -> bool:
	return true

func signal_passive_2001(mainscreen: main = null, mybutton = null):
	#mainscreen.card_modif_mult += mybutton.stack/100

	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1
	
	mainscreen.connect("removed_card" , mybutton.reserve_passive)
	mainscreen.connect("removed_card" , mybutton.alt_trigger_passive)
	
	#mainscreen.connect("hand_fully_drawn" , mybutton.trigger_passive)
	
func disconnect_passive_2001(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult -= mybutton.stack/100
	mybutton.stack = 0
	
	var n = 0

	#for x in mainscreen.queued_skills.get_child_count():
	var target = mainscreen.queued_skills.get_child(n)
	
	if target is MySkillButton:
		target.setup_button()

	n += 1
	
	
	mainscreen.disconnect("removed_card" , mybutton.reserve_passive)
	mainscreen.disconnect("removed_card" , mybutton.alt_trigger_passive)
	#mainscreen.disconnect("hand_fully_drawn" , mybutton.trigger_passive)


func reserve_passive_2001(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		#if mainscreen.current_queue_skill != null:
		#mybutton.queued_trigger = true
		if mainscreen.current_queue_skill != null:
			for x in mybutton.perk_count:
				#print("%%%%%%%%%%%% ", x)
				mainscreen.queued_passive_list += [mybutton]
				
				mainscreen.queued_passive_tick += 1


func alt_trigger_2001(mainscreen: main = null, mybutton = null):
	if mainscreen.current_queue_skill == null and mainscreen.queued_passive_tick == 0:
		for x in mybutton.perk_count:
#			await get_tree().create_timer(1.067/4)
			mybutton.stack += 1
			mainscreen.card_modif_mult += 0.01
			mybutton.queued_visual_trigger += 1
#			mybutton.animation_player.stop()
#			mybutton.animation_player.play("bounce")
			
	

func passive_item_2001(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.09)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.09
#
#	if mainscreen.current_queue_skill == null:
#		var n = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				target.price_modifier_mult += (mybutton.stack/100)
#
#			n += 1
#
#	else:
#	mainscreen.card_modif_mult -= mybutton.stack/100
#	if mainscreen.current_queue_skill == null:
#
#		for x in mybutton.perk_count:
#			mybutton.stack += 1
#			mainscreen.card_modif_mult += 0.01
#			mybutton.animation_player.play("bounce")
#			await get_tree().create_timer(0.1*Engine.time_scale)
#
#
#	else:
#
	mybutton.stack += 1
	mainscreen.card_modif_mult += 0.01
	
		
#	mainscreen.card_modif_mult += mybutton.stack/100
	
	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'RECYCLER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE BUFFED BY +0.00X.\n\nEVERY TIME A CARD IS DELETED IN QUEUE, BUFF PERMANENTLY INCREASED BY +0.01X.")
	
	if mybutton is MyPassiveButton:
		var replacetext = str((mybutton.stack)/100)
		if replacetext.length() == 1:
			replacetext += "."
		
		while replacetext.length() < 4:
			replacetext += "0"
		
		desc = desc.replace("0.00", loc_numbers(replacetext))
		
		
		
	return desc
		
	
	
func can_be_spawned_2002(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2002(mainscreen: main = null, mybutton = null):
	mainscreen.connect("first_card_finished_trigger" , mybutton.reserve_passive)

func disconnect_passive_2002(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("first_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_2002(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2002(mainscreen: main = null, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("FIRST CARD IN QUEUE GETS +2 TRIGGERS.")
	
	return desc
		
	
	
func can_be_spawned_2003(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2003(mainscreen: main = null, mybutton = null):
	mainscreen.connect("drop_over_10p" , mybutton.reserve_passive)

func disconnect_passive_2003(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("drop_over_10p" , mybutton.reserve_passive)


func reserve_passive_2003(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2003(mainscreen: main = null, mybutton = null):
	
	mainscreen.new_stock.base_volatility = 0.07
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	#mainscreen.format_new_log(tr("TRIGGERED 'REBOUND'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("IF PRICE DROPS -10% OR MORE IN A SINGLE TICK, +7% PRICE")
	
	return desc
		
		

func can_be_spawned_2004(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2004(mainscreen: main = null, mybutton = null):
	mainscreen.connect("retriggered_3_times" , mybutton.reserve_passive)

func disconnect_passive_2004(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("retriggered_3_times" , mybutton.reserve_passive)


func reserve_passive_2004(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2004(mainscreen: main = null, mybutton = null):
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.05)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 0.05
		
	#mainscreen.format_new_log(tr("TRIGGERED 'ON THE ROLL'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("IF A SINGLE CARD TRIGGERED 3 TIMES IN THE SAME DAY, +5% MARKET VALUE")
	
	return desc
		
		



func can_be_spawned_2005(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(3)
	
func signal_passive_2005(mainscreen: main = null, mybutton = null):
	mainscreen.connect("bird_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2005(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("bird_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2005(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false :
		for x in mybutton.perk_count:
			if randi_range(1,3) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2005(mainscreen: main = null, mybutton = null):
	
	mainscreen.tokens += 1
	#mainscreen.format_new_log(tr("TRIGGERED 'CROWLIKE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2005(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("1 IN 3 CHANCE TO GAIN A TOKEN WHEN A BIRD CARD TRIGGERS.")
	
	return desc	
	
	
func can_be_spawned_2006(mainscreen: main = null) -> bool:
	if mainscreen.id_pool.has(0) and mainscreen.id_pool.has(1):
		return true
	else:
		return false
		
func signal_passive_2006(mainscreen: main = null, mybutton = null):
	mainscreen.connect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.connect("bear_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2006(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("bear_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2006(mainscreen: main = null, mybutton = null):

	
	if mybutton.temp_disabled == false:# and (mainscreen.full_deck.size() - disabled) >= 10:
		for x in mybutton.perk_count:
			if randi_range(1,5) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2006(mainscreen: main = null, mybutton = null):
	
	var target = mainscreen.current_queue_skill
	
	if target.remove_queued == false:
		mainscreen.full_deck.erase(str(target.mydictkey))
		target.remove_queued = true
		mainscreen.removed_card.emit()
	
	#mainscreen.format_new_log(tr("TRIGGERED 'POACHER'!"))
	mybutton.queued_trigger = false
	
	
func setup_desc_2006(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("1 IN 5 CHANCE FOR BULL AND BEAR TYPE CARDS TO BE DELETED UPON TRIGGERING.")
	
	return desc	
	
	
func can_be_spawned_2007(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2007(mainscreen: main = null, mybutton = null):
	mainscreen.connect("rise_over_5p" , mybutton.reserve_passive)

func disconnect_passive_2007(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("rise_over_5p" , mybutton.reserve_passive)


func reserve_passive_2007(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mainscreen.share_stack >= 1:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2007(mainscreen: main = null, mybutton = null):
	
	#SAVE TOTAL ASSETS TO USE FOR UPDATING AVG PRICE
	mainscreen.share_stack * mainscreen.buy_price
	var total = mainscreen.total_assets + (mainscreen.current_price*1)
	
	#BUY SHARES
	mainscreen.share_stack += 1
	mainscreen.balance -= mainscreen.current_price
	
	#UPDATE AVG PRICE
	mainscreen.buy_price = total / mainscreen.share_stack
	
	
	if mainscreen.enable_flash == true:
		mainscreen.newday_animation.play("NewPhase")
	else:
		mainscreen.newday_animation.play("NewPhase_noflash")
	
	#mainscreen.format_new_log(tr("TRIGGERED 'FOMO'!"))
	mybutton.queued_trigger = false
	
	
func setup_desc_2007(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF PRICE RISES +5% OR MORE IN A SINGLE TICK, BUY +1 SHARE, EVEN IF BALANCE IS INSUFFICIENT.\n(ONLY TRIGGERS WHEN HOLDING AT LEAST 1 SHARE)")
	
	return desc	
	
			
	
func can_be_spawned_2008(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2008(mainscreen: main = null, mybutton = null):
	mainscreen.negative_buy_limit += 1000

func disconnect_passive_2008(mainscreen: main = null, mybutton = null):
	mainscreen.negative_buy_limit -= 1000


func reserve_passive_2008(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2008(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log(tr("TRIGGERED 'RISK TAKER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2008(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("BALANCE CAN GO EXTRA \n-$1000 WHEN BUYING SHARES.")
	
	return desc
		
	
	
func can_be_spawned_2009(mainscreen: main = null) -> bool:
	if mainscreen.all_passive_indexes.size() > 0:
		return true
	else:
		return false
		
		
func signal_passive_2009(mainscreen: main = null, mybutton = null):
	mainscreen.connect("retriggered_5_times" , mybutton.reserve_passive)

func disconnect_passive_2009(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)


func reserve_passive_2009(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	


func passive_item_2009(mainscreen: main = null, mybutton = null):
	
	var target
	
	var n = 0
	var has_other_passives = false
	for x in mainscreen.all_passive_indexes.size():
		if mainscreen.all_passive_indexes[n] != 2009 and mainscreen.all_passive_indexes[n] != 2020 and mainscreen.all_passive_indexes[n] < 2500:
			has_other_passives = true
		n += 1
		
	if has_other_passives == true:
		target = mainscreen.all_passive_indexes.pick_random()
		while target == 2009 or target == 2020 or target >= 2500:
			target = mainscreen.all_passive_indexes.pick_random()
	
	else:
		target = 2009
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	for x in 2:
		mainscreen.add_new_passive_button(target, true)
			

	#mainscreen.format_new_log(tr("TRIGGERED 'ONE TRICK PONY'!"))
	mybutton.queued_trigger = false
	
	
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	
	if mybutton.perk_count > 1:
		mybutton.perk_count -= 1
	else:
		mybutton.to_be_deleted = true
	
func setup_desc_2009(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF A CARD TRIGGERS MORE THAN 5 TIMES IN A SINGLE DAY, REMOVE THIS PERK AND ADD TWO STACKS TO ANOTHER RANDOM NON-CURSED PERK.")
	
	return desc	
		
	
	
	
	
func can_be_spawned_2010(mainscreen: main = null) -> bool:
	return true
	
	
func signal_passive_2010(mainscreen: main = null, mybutton = null):
	mainscreen.connect("price_dropped" , mybutton.reserve_passive)

func disconnect_passive_2010(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("price_dropped" , mybutton.reserve_passive)


func reserve_passive_2010(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	


func passive_item_2010(mainscreen: main = null, mybutton = null):
	
	mybutton.stack += 1
	
	if mybutton.stack == 50:
		if mainscreen.tokens <= 50:
			mainscreen.tokens *= 2.0
		else:
			mainscreen.tokens += 50
			
		mainscreen.skill_sel_audio.play()
		mainscreen.disconnect("price_dropped" , mybutton.reserve_passive)
		if mybutton.perk_count > 1:
			mybutton.perk_count -= 1
		else:
			mybutton.to_be_deleted = true
		#mainscreen.format_new_log(tr("TRIGGERED 'CONTRARIAN'!"))
		
		
	mybutton.queued_trigger = false
	
	
	
	
func setup_desc_2010(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("GAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)")
	
	if mybutton is MyPassiveButton:
		

		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("GAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)\n\n(CURRENT STACK IS xxx)")
		
		desc = desc.replace("xxx", str(mybutton.stack))
		
	return desc	
	



func can_be_spawned_2011(mainscreen: main = null) -> bool:
	if mainscreen.min_cards_for_combo > 2:
		return true
	else:
		return false
		
func signal_passive_2011(mainscreen: main = null, mybutton = null):
	mainscreen.min_cards_for_combo -= 1

func disconnect_passive_2011(mainscreen: main = null, mybutton = null):
	mainscreen.min_cards_for_combo += 1


func reserve_passive_2011(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2011(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log(tr("TRIGGERED 'EFFICIENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2011(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("REQUIRED CARD COUNT TO TRIGGER COMBOS -1.\n(MINIMUM: 2)")
	
	return desc
		
	


func can_be_spawned_2012(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2012(mainscreen: main = null, mybutton = null):
	mainscreen.connect("moved_card" , mybutton.trigger_passive)
	mainscreen.connect("discarded_card" , mybutton.trigger_passive)
	mainscreen.connect("skill_play_finished" , mybutton.alt_trigger_passive)
	
func disconnect_passive_2012(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("moved_card" , mybutton.trigger_passive)
	mainscreen.disconnect("discarded_card" , mybutton.trigger_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.alt_trigger_passive)

func reserve_passive_2012(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func alt_trigger_2012(mainscreen: main = null, mybutton : MyPassiveButton = null):
	if mainscreen.is_ending_skills == true:
		mainscreen.card_modif_mult -= mybutton.stack/50
		
		mybutton.stack = 0

func passive_item_2012(mainscreen: main = null, mybutton = null):
	for x in mybutton.perk_count:
		mybutton.stack += 1
		
		mainscreen.card_modif_mult += 0.02
		mybutton.queued_visual_trigger += 1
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
	
		
		
	#mainscreen.format_new_log(tr("TRIGGERED 'STRATEGIST'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2012(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("EVERY TIME YOU MOVE OR DISCARD A CARD EACH DAY, ALL CARDS TEMPORARILY GAIN +0.02X BUFF TO THEIR PRICE MODIFYING EFFECTS.")
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			
			desc += tr("\n\nCURRENTLY +XXX")
			var changep = str(mybutton.stack/50)
			if changep.length() == 1:
				changep += "."
				
			while changep.length() < 4:
				changep += "0"
				
			desc = desc.replace("XXX", loc_numbers(changep) + "X")
		
		
		
	return desc
		
	
	

func can_be_spawned_2013(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2013(mainscreen: main = null, mybutton = null):
	mainscreen.connect("skill_play_finished_pre_sell" , mybutton.trigger_passive)
	
func disconnect_passive_2013(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("skill_play_finished_pre_sell" , mybutton.trigger_passive)
	
		
func passive_item_2013(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	for x in mybutton.perk_count:
		if mainscreen.gain_percent < 0:
			mainscreen.tokens += 20
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2013(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("+20 TOKENS IF YOU LOSE MONEY IN TRADE")
	
	if mybutton != null:
		desc = ("+20 TOKENS IF YOU LOSE MONEY IN TRADE")
	
	return desc
		
	

func can_be_spawned_2014(mainscreen: main = null) -> bool:
	if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
		return false
	else:
		return true
	
func signal_passive_2014(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward += 3
	#mainscreen.trade_reward -= 5
	
func disconnect_passive_2014(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward -= 3
	#mainscreen.trade_reward += 5


func reserve_passive_2014(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		
	

func passive_item_2014(mainscreen: main = null, mybutton = null):
	

	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'ANTIWORK'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2014(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("SKIPPING GRANTS YOU EXTRA +3 TOKENS.")
	
	return desc
		


func can_be_spawned_2015(mainscreen: main = null) -> bool:
	if mainscreen.id_pool.has(4):
		return true
	else:
		return false
	
func signal_passive_2015(mainscreen: main = null, mybutton = null):
	mainscreen.connect("investor_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2015(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("investor_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2015(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			if randi_range(1,5) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2015(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#
	
#	var pillid = PillsDic.norm_item_pool.pick_random()
	
	mainscreen.add_new_pill(8)
	
	mainscreen.cash_perk_sfx.play()
	#mainscreen.format_new_log(tr("TRIGGERED 'SOCIAL BUTTERFLY'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2015(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("INVESTOR CARDS HAVE 1 IN 5 CHANCE TO GIVE A VITAMIN PILL ON TRIGGER.\n\n(MUST HAVE EMPTY PILL SLOT.)")
	
	return desc
		
		
func can_be_spawned_2016(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2016(mainscreen: main = null, mybutton = null):
	mainscreen.connect("final_card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2016(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)


func reserve_passive_2016(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		var n = 0
		var all_monkeys = true
		
		for x in mainscreen.queued_skills.get_child_count():
			var target : MySkillButton = mainscreen.queued_skills.get_child(n)
			if target.id.has(8) == false:
				all_monkeys = false
			
			n += 1
		
		if all_monkeys == true:	
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	

func passive_item_2016(mainscreen: main = null, mybutton = null):
	
	var targets : Array
	
	while targets.size() < 5:
		var new = mainscreen.queued_skills.get_child(randi_range(0,mainscreen.queued_skills.get_child_count()))
		if targets.has(new) == false and new is MySkillButton:
			targets += [new]
		
	var n = 0
	for x in targets.size():
		targets[n].remove_queued = true
		mainscreen.full_deck.erase(str(targets[n].mydictkey))
		mainscreen.removed_card.emit()
		n += 1
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 1)
	else:
		mainscreen.asset_modifier += (mainscreen.share_stack * 1)
		
	#mainscreen.format_new_log(tr("TRIGGERED 'TOGETHER STRONG'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2016(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + ("IF ALL QUEUED CARDS ARE MONKEYS WHEN MARKET CLOSES, DELETE 5 RANDOM MONKEYS IN QUEUE AND GAIN +100% MARKET VALUE.")
	
	return desc
		
	

func can_be_spawned_2017(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2017(mainscreen: main = null, mybutton = null):
	mainscreen.connect("card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2017(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("card_triggered" , mybutton.reserve_passive)


func reserve_passive_2017(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		if mainscreen.current_price < 10:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2017(mainscreen: main = null, mybutton = null):
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.03)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 0.03
		
	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'BOTTOM FISHER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2017(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF PRICE IS UNDER $10, +3% MARKET VALUE EVERY TIME ANY CARD TRIGGERS.")
	
	return desc
		
	
func can_be_spawned_2018(mainscreen: main = null) -> bool:
	if mainscreen.id_pool.has(0) and mainscreen.id_pool.has(1):
		return true
	else:
		return false

func signal_passive_2018(mainscreen: main = null, mybutton = null):
	mainscreen.connect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.connect("bear_type_triggered" , mybutton.reserve_passive)
	
	mainscreen.connect("skill_play_finished" , mybutton.alt_trigger_passive)
	
func disconnect_passive_2018(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("bear_type_triggered" , mybutton.reserve_passive)
	
	mainscreen.disconnect("skill_play_finished" , mybutton.alt_trigger_passive)

func reserve_passive_2018(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.long_deactivate == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
				
			mainscreen.queued_passive_tick += 1
			mybutton.applied_nodes += [mainscreen.current_queue_skill]


func alt_trigger_2018(mainscreen: main = null, mybutton : MyPassiveButton = null):
	if mainscreen.is_ending_skills == true:
		mainscreen.card_modif_mult -= mybutton.stack/100
		
		mybutton.stack = 0

func passive_item_2018(mainscreen: main = null, mybutton = null):
	

	mybutton.stack += 1
	mainscreen.card_modif_mult += 0.01
		
		
	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'FEEDER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2018(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("EVERY TIME A BULL OR A BEAR TYPE CARD TRIGGERS EACH DAY, ALL CARDS' PRICE MODIFYING EFFECTS ARE TEMPORARILY BUFFED BY +0.01X.")
	
	return desc
		
	


func can_be_spawned_2019(mainscreen: main = null) -> bool:
#	if mainscreen.id_pool.has(8):
#		return true
#	else:
#		return false
#
	return mainscreen.id_pool.has(8)
	
	
func signal_passive_2019(mainscreen: main = null, mybutton = null):
	mainscreen.connect("monkey_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2019(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("monkey_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2019(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:

		
		if mybutton.applied_nodes.size() < 1 :
			for x in mybutton.perk_count:
				mybutton.applied_nodes += [mainscreen.current_queue_skill]


				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1


func passive_item_2019(mainscreen: main = null, mybutton = null):
	
	if mybutton.applied_nodes[0].remove_queued == false:
		mybutton.applied_nodes[0].remove_queued = true
		mainscreen.full_deck.erase(mybutton.applied_nodes[0].mydictkey)
		mainscreen.removed_card.emit()
	
	var n = 0
	
	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			if target.id.has(8):
				target.price_modifier_mult *= 2
				target.animation_player.play("inactive_bounce")
		
		n += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'GORILLA MARKETING'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2019(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("DELETE THE FIRST MONKEY CARD TRIGGERED EACH DAY.\n\nALL OTHER MONKEYS IN QUEUE RECEIVE A TEMPORARY 2X BUFF TO THEIR EFFECTS.")
	
	return desc
		


func can_be_spawned_2020(mainscreen: main = null) -> bool:
	if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
		return false
	else:
		return true
	


func signal_passive_2020(mainscreen: main = null, mybutton = null):
	mainscreen.connect("final_card_triggered" , mybutton.reserve_passive)
	#mainscreen.connect("trade_phase_start" , mybutton.reserve_passive)
	
	if mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null:
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					x.remaining_repeat_count += 1
	
	mainscreen.base_skill_repeat_count += 1
	mainscreen.trade_reward -= 10
#	var n = 0
#	for x in mainscreen.queued_skills.get_child_count():
#		var target = mainscreen.queued_skills.get_child(n)
#		if target is MySkillButton:
#			target.starting_repeat_count = mainscreen.base_skill_repeat_count
#			target.remaining_repeat_count = target.starting_repeat_count
#
#		n += 1
		
func disconnect_passive_2020(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)
	#mainscreen.disconnect("trade_phase_start" , mybutton.reserve_passive)
	mainscreen.base_skill_repeat_count -= 1
	mainscreen.trade_reward += 10

func reserve_passive_2020(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1


func passive_item_2020(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens -= 10
	
	#mainscreen.format_new_log(tr("TRIGGERED 'PAY TO WORK'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2020(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("ALL CARDS GAIN +1 TRIGGER COUNT.\n\nTRADING COSTS +10 TOKENS. IF HOLDING LESS THEN 10 TOKENS, TRADING WILL NOT BE ALLOWED.")
	
	return desc
		
	
func can_be_spawned_2021(mainscreen: main = null) -> bool:
	return true

func signal_passive_2021(mainscreen: main = null, mybutton = null):
	mainscreen.connect("final_card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2021(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)


func reserve_passive_2021(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_price < 100.0/mybutton.stack:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1


func passive_item_2021(mainscreen: main = null, mybutton = null):
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 10)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 10
		
	mybutton.stack *= 10
	
	if mainscreen.current_price < 0.001:
		mybutton.to_be_deleted = true
		
	#mainscreen.format_new_log(tr("TRIGGERED 'OPTIONEER'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2021(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("+1000% MARKET VALUE IF PRICE IS UNDER $10 AT MARKET CLOSE.\n\nTHE THRESHOLD IS DIVIDED BY 10 AFTER THIS PERK TRIGGERS.\nDELETES ITSELF IF PRICE IS UNDER $0.001.")
	
	if mybutton is MyPassiveButton:
		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("+1000% MARKET VALUE IF PRICE IS UNDER $xxx AT MARKET CLOSE.\n\nTHE THRESHOLD IS DIVIDED BY 10 AFTER THIS PERK TRIGGERS.\n(DELETES ITSELF IF PRICE IS UNDER $0.001.)")
		desc = desc.replace("xxx", str(100.0/mybutton.stack))
		
	return desc
		
func can_be_spawned_2022(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2022(mainscreen: main = null, mybutton = null):
	mainscreen.connect("trap_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2022(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("trap_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2022(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1


func passive_item_2022(mainscreen: main = null, mybutton = null):
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * (mybutton.stack/100))
		mybutton.stack += 1
	else:
		mainscreen.asset_modifier += (mainscreen.share_stack * (mybutton.stack/100))
		mybutton.stack += 1
	
	if randi_range(1,3) == 1:
		var target = mainscreen.current_queue_skill
	
		if target.remove_queued == false:
			mainscreen.full_deck.erase(str(target.mydictkey))
			target.remove_queued = true
			mainscreen.removed_card.emit()
		
	#mainscreen.format_new_log(tr("TRIGGERED 'SCHEMER'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2022(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("+1% MARKET VALUE EVERY TIME A TRAP CARD TRIGGERS.\nTHIS EFFECT INCREASES BY +1% ON EVERY TRIGGER.\n\n1 IN 3 CHANCE FOR TRAP CARDS TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton is MyPassiveButton:
		desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("+xxx% TOTAL ASSET EVERY TIME A TRAP CARD TRIGGERS.\nTHIS EFFECT INCREASES BY +1% ON EVERY TRIGGER.\n\n1 IN 3 CHANCE FOR TRAP CARDS TO BE DELETED AFTER TRIGGERING.")
		desc = desc.replace("xxx", str(mybutton.stack))
		
	return desc
			

func can_be_spawned_2023(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2023(mainscreen: main = null, mybutton = null):
	mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("last_card_finished_trigger" , mybutton.reserve_passive)
	
func disconnect_passive_2023(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("last_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_2023(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
			

func passive_item_2023(mainscreen: main = null, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2023(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("LAST TWO CARDS IN QUEUE GETS +1 TRIGGER COUNT.")
	
	return desc
		




func can_be_spawned_2024(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2024(mainscreen: main = null, mybutton = null):
	mainscreen.pill_sell_price += 1
	
func disconnect_passive_2024(mainscreen: main = null, mybutton = null):
	mainscreen.pill_sell_price -= 1


func reserve_passive_2024(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2024(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'DEALER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2024(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("GAIN +1 TOKEN WHEN YOU SELL PILLS.")
	
	return desc





func can_be_spawned_2025(mainscreen: main = null) -> bool:
	return true


func signal_passive_2025(mainscreen: main = null, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)

func disconnect_passive_2025(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)

func reserve_passive_2025(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	

func passive_item_2025(mainscreen: main = null, mybutton = null):
	
	var remaining_spot = false
	var target : pill
	for xxx in mybutton.perk_count:
		for x in mainscreen.all_pill_buttons:
			if x.myindex == null:
				remaining_spot = true
				if target == null:
					target = x
		
		if remaining_spot == true:
			var vv = PillsDic.norm_item_pool.pick_random()
			
			if randi_range(1, 133) == 1:
				vv = PillsDic.uncommon_pill_pool.pick_random()
			
#			if vv == "7" or vv == "3":
#				if randi_range(1,3) == 1:
#					vv = PillsDic.norm_item_pool.pick_random()
					
			mainscreen.add_new_pill(int(vv))
			target.animation_player.play("Shake")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2025(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("GAIN A RANDOM PILL AT THE START OF THE DAY, IF THERE IS A REMAINING SLOT.")
	
	return desc	
	




func can_be_spawned_2026(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2026(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.max_pill += 1
	
func disconnect_passive_2026(mainscreen: main = null, mybutton = null):
	mainscreen.max_pill -= 1


func reserve_passive_2026(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2026(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'PHARMACIST'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2026(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("GAIN +1 MAX PILL SLOT.")
	
	return desc




func can_be_spawned_2027(mainscreen: main = null) -> bool:
	return true

func signal_passive_2027(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult += mybutton.stack/100
	
	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1
	
	mainscreen.connect("pill_used" , mybutton.trigger_passive)
	
	#mainscreen.connect("hand_fully_drawn" , mybutton.trigger_passive)
	
func disconnect_passive_2027(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult -= mybutton.stack/100
	mybutton.stack = 0
	
	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1
	
	
	mainscreen.disconnect("pill_used" , mybutton.trigger_passive)
	#mainscreen.disconnect("hand_fully_drawn" , mybutton.trigger_passive)


func reserve_passive_2027(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_queue_skill != null:
		#mybutton.queued_trigger = true
		
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2027(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.09)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.09
#
#	if mainscreen.current_queue_skill == null:
#		var n = 0
#
#		for x in mainscreen.queued_skills.get_child_count():
#			var target = mainscreen.queued_skills.get_child(n)
#			if target is MySkillButton:
#				target.price_modifier_mult += (mybutton.stack/100)
#
#			n += 1
#
#	else:
#	mainscreen.card_modif_mult -= mybutton.stack/100
	for x in mybutton.perk_count:
		mybutton.stack += 2
		mainscreen.card_modif_mult += 0.02
		mybutton.queued_visual_trigger += 1
#		mybutton.animation_player.stop()
#		mybutton.animation_player.play("bounce")
#
#		await get_tree().create_timer(1.067/4)
		
#	mainscreen.card_modif_mult += mybutton.stack/100
	
	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'OVERDOSE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2027(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE BUFFED BY +0.00X.\n\nEVERY TIME A PILL IS USED, BUFF PERMANENTLY INCREASED BY +0.02X.")
	
	if mybutton is MyPassiveButton:
		var replacetext = str((mybutton.stack)/100)
		if replacetext.length() == 1:
			replacetext += "."
		
		while replacetext.length() < 4:
			replacetext += "0"
		
		desc = desc.replace("0.00", loc_numbers(replacetext))
		
		
		
	return desc
		
		
#
##NULL SLOT FOR WHEN NO ITEMS ARE POSSIBLE TO APPEAR IN SHOP
#func signal_passive_10000(mainscreen: main = null, mybutton = null):
#	pass
#
#func disconnect_passive_10000(mainscreen: main = null, mybutton = null):
#	pass
#
#func passive_item_10000(mainscreen: main = null, mybutton = null):
#	pass
#
#func setup_desc_10000(mainscreen: main = null, mybutton = null) -> String:
#	var desc = "+5% [color=Royalblue]PRICE[/color] EVERY TIME A COMMAND IS PLAYED"
#
#	return "null"	
#








func can_be_spawned_2028(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2028(mainscreen: main = null, mybutton = null):
	
	if mainscreen.on_load == false:
		mainscreen.skill_slot += 1
		
		
	
func disconnect_passive_2028(mainscreen: main = null, mybutton = null):
	mainscreen.skill_slot -= 1


func reserve_passive_2028(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2028(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'BIGGER BRAIN'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2028(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("+1 CARD QUEUE SLOT.")
	
	return desc






func can_be_spawned_2029(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2029(mainscreen: main = null, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)

func disconnect_passive_2029(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)


func reserve_passive_2029(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2029(mainscreen: main = null, mybutton = null):
	
	#mainscreen.queued_tick += 1
	mainscreen.tokens += 3
	#mainscreen.format_new_log(tr("TRIGGERED 'CONSISTENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2029(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("EVERY TIME A COMBO IS TRIGGERED, +3 TOKENS.")
	
	return desc
		





func can_be_spawned_2030(mainscreen: main = null) -> bool:
	if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
		return false
	else:
		return true
	
func signal_passive_2030(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_last_card_trigger" , mybutton.reserve_passive)

func disconnect_passive_2030(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_last_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2030(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		if mainscreen.share_stack == 0:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2030(mainscreen: main = null, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -0.05
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	#mainscreen.format_new_log(tr("TRIGGERED 'NOT MY BUSINESS'!"))

	mybutton.queued_trigger = false
	
	
func setup_desc_2030(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IF YOU OWN NO SHARES, -5% PRICE EVERY TIME THE LAST CARD IN QUEUE TRIGGERS.")
	
	return desc





func can_be_spawned_2031(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2031(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult += 0.07
	
func disconnect_passive_2031(mainscreen: main = null, mybutton = null):
	mainscreen.card_modif_mult -= 0.07


func reserve_passive_2031(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2031(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'ACCELERATE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2031(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE BUFFED BY +0.07X.")
	
	return desc




	
func can_be_spawned_2032(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2032(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_first_card_trigger" , mybutton.reserve_passive)

func disconnect_passive_2032(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_first_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2032(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2032(mainscreen: main = null, mybutton = null):
	var fintarget = mainscreen.queued_skills.get_child(0)
			
	var random_new_key = str(randi_range(1,100000))

	while mainscreen.full_deck.has(random_new_key) == true:
		random_new_key = str(randi_range(1,100000))


	var start_stack = ItemDic.norm_items[str(fintarget.myindex)]["start_stack"]
	
	mainscreen.full_deck[random_new_key] = {
		"index": int(fintarget.myindex),
		"stack": fintarget.stack,
		"tags": fintarget.tags,
		"level": fintarget.level
		
	}
	
	mainscreen.current_trash_deck[random_new_key] = {
		"index": int(fintarget.myindex),
		"stack": fintarget.stack,
		"tags": fintarget.tags,
		"level": fintarget.level
	}
	
	
	#mainscreen.format_new_log(tr("TRIGGERED 'COPYCAT'!"))
	
		
	mybutton.queued_trigger = false
	
	
func setup_desc_2032(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("EVERY TIME THE FIRST CARD IN QUEUE IS TRIGGERED, ADD A COPY OF IT TO THE DECK.\n(COPIED CARDS WILL BE ADDED TO THE DISCARD PILE.)")
	
	return desc
		
	


func can_be_spawned_2033(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(4)
	
func signal_passive_2033(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pre_card_the_police_trigger" , mybutton.reserve_passive)
	
	var random_new_key = str(randi_range(1,100000))

	while mainscreen.full_deck.has(random_new_key) == true:
		random_new_key = str(randi_range(1,100000))


	
	mainscreen.full_deck[random_new_key] = {
		"index": int(2104),
		"stack": 0,
		"tags": {},
		"level": 0
		
	}
	
	mainscreen.current_remaining_deck[random_new_key] = {
		"index": int(2104),
		"stack": 0,
		"tags": {},
		"level": 0
	}
	
	#mybutton.stack = 5
	
func disconnect_passive_2033(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pre_card_the_police_trigger" , mybutton.reserve_passive)


func reserve_passive_2033(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2033(mainscreen: main = null, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -mybutton.stack/100
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	
	
	mybutton.stack += 3
	
	#mainscreen.format_new_log(tr("TRIGGERED 'CORRUPTED'!"))
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2033(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + ("ADD 'THE POLICE' CARD TO THE DECK.\n\nWHEN 'THE POLICE' CARD TRIGGERS, -xxx% PRICE, AND PERMANENTLY INCREASE THIS PERK'S EFFECT BY -3%.")
	
	
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			desc = desc.replace("xxx", str(mybutton.stack))
		else:
			desc = desc.replace("xxx", "3")
	else:
		desc = desc.replace("xxx", "3")
		
	return desc
		





func can_be_spawned_2034(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(6)


func signal_passive_2034(mainscreen: main = null, mybutton = null):
	mainscreen.connect("pharma_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2034(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("pharma_type_triggered" , mybutton.reserve_passive)

func reserve_passive_2034(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		var has_alt_pharma = false
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.id.has(6) and x != mainscreen.current_queue_skill:
					has_alt_pharma = true
					
				
		if has_alt_pharma == false:
			if mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false and mainscreen.current_queue_skill.long_deactivate == false:
				for x in mybutton.perk_count:
					mainscreen.queued_passive_list += [mybutton]
					mainscreen.queued_passive_tick += 1
			
			

func passive_item_2034(mainscreen: main = null, mybutton = null):
	
	
	if mainscreen.current_queue_skill.remove_queued == false:
		mainscreen.removed_card.emit()

	mainscreen.current_queue_skill.remove_queued = true
	mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))
	
					
	var remaining_spot = false
	var target : pill
	for xxx in mybutton.perk_count:
		for x in mainscreen.all_pill_buttons:
			if x.myindex == null:
				remaining_spot = true
				if target == null:
					target = x
		
		if remaining_spot == true:
			var vv = PillsDic.norm_item_pool.pick_random()
			
			if randi_range(1, 133) == 1:
				vv = PillsDic.uncommon_pill_pool.pick_random()
#
#			if vv == "7" or vv == "3":
#				if randi_range(1,3) == 1:
#					vv = PillsDic.norm_item_pool.pick_random()
#
			mainscreen.add_new_pill(int(vv))
			target.animation_player.play("Shake")
	
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	#mainscreen.format_new_log(tr("TRIGGERED 'HOSTILE TAKEOVER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2034(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF THERE IS ONLY ONE PHARMA TYPE CARD IN QUEUE, DELETE IT AFTER IT TRIGGERS.\nTHEN, GAIN A RANDOM PILL IF THERE IS AN EMPTY PILL SLOT.")
	
	return desc	
	




func can_be_spawned_2035(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(11)
	
func signal_passive_2035(mainscreen: main = null, mybutton = null):
	mainscreen.connect("ideology_discarded" , mybutton.trigger_passive)

func disconnect_passive_2035(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("ideology_discarded" , mybutton.trigger_passive)


func reserve_passive_2035(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false :
		for x in mybutton.perk_count:
			if randi_range(1,2) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2035(mainscreen: main = null, mybutton = null):
	
	for x in mybutton.perk_count:
			if randi_range(1,2) == 1:
				mainscreen.tokens += 1
				mybutton.queued_visual_trigger += 1
				
				
	#mainscreen.format_new_log(tr("TRIGGERED 'REVOLUTIONARY'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2035(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("1 IN 2 CHANCE TO GAIN A TOKEN WHEN DISCARDING AN IDEOLOGY TYPED CARD.")
	
	return desc	
	
	



func can_be_spawned_2036(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(12)


func signal_passive_2036(mainscreen: main = null, mybutton = null):
	mainscreen.connect("tool_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2036(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("tool_type_triggered" , mybutton.reserve_passive)

func reserve_passive_2036(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		var has_alt_tool = false
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.id.has(12) and x != mainscreen.current_queue_skill:
					has_alt_tool = true
					
				
		if has_alt_tool == false:
			if mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false and mainscreen.current_queue_skill.long_deactivate == false:
				for x in mybutton.perk_count:
					mainscreen.queued_passive_list += [mybutton]
					mainscreen.queued_passive_tick += 1
			
			



func passive_item_2036(mainscreen: main = null, mybutton = null):
	
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	#mainscreen.format_new_log(tr("TRIGGERED 'ONE TOOL'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2036(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IF THERE IS ONLY ONE TOOL TYPE CARD IN QUEUE, IT GETS +1 TRIGGER.")
	
	return desc	
	





func can_be_spawned_2037(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(9)


func signal_passive_2037(mainscreen: main = null, mybutton = null):
	mainscreen.connect("junk_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2037(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("junk_type_triggered" , mybutton.reserve_passive)

func reserve_passive_2037(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false and mainscreen.current_queue_skill.long_deactivate == false:
			for x in mybutton.perk_count:
				if randi_range(1,2) == 1:
					mainscreen.queued_passive_list += [mybutton]
					mainscreen.queued_passive_tick += 1
			



func passive_item_2037(mainscreen: main = null, mybutton = null):
	
	if mainscreen.current_queue_skill.remove_queued == false:
		mainscreen.removed_card.emit()
		mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))
		mainscreen.current_queue_skill.remove_queued = true
		
		
	
	mainscreen.tokens += 1
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	#mainscreen.format_new_log(tr("TRIGGERED 'CONSUMERIST'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2037(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("JUNK TYPE CARD GET 1 IN 2 CHANCE TO DELETE ITSELF AFTER TRIGGERING.\n\nIF A JUNK CARD GOT DELETED THIS WAY, +1 TOKEN.")
	
	return desc	
	





func can_be_spawned_2038(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(2)


func signal_passive_2038(mainscreen: main = null, mybutton = null):
	mainscreen.connect("system_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2038(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("system_type_triggered" , mybutton.reserve_passive)

func reserve_passive_2038(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false and mainscreen.current_queue_skill.long_deactivate == false:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1



func passive_item_2038(mainscreen: main = null, mybutton = null):
	
	if mainscreen.current_queue_skill.remove_queued == false:
		mainscreen.removed_card.emit()

		mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))
		mainscreen.current_queue_skill.remove_queued = true
		
		
	
	var stack : float = mainscreen.share_stack
		
	var amount = roundi(stack/5)
	
	
	mainscreen.balance -= amount * mainscreen.current_price
	mainscreen.share_stack += amount
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	#mainscreen.format_new_log(tr("TRIGGERED 'AUTOMATIVE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2038(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF THERE IS ONLY ONE SYSTEM TYPE CARD IN QUEUE, DELETE IT AFTER IT TRIGGERS.\nTHEN, BUY EXTRA SHARES EQUAL TO 20% OF SHARE AMOUNT HELD.\n\nSHARES WILL BE BOUGHT EVEN IF BALANCE IS INSUFFICIENT.")
	
	return desc	
	





func can_be_spawned_2039(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(13)
	
func signal_passive_2039(mainscreen: main = null, mybutton = null):
	mainscreen.connect("locked_card" , mybutton.reserve_passive)

func disconnect_passive_2039(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("locked_card" , mybutton.reserve_passive)


func reserve_passive_2039(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false:
		for x in mybutton.perk_count:
			if randi_range(1,1) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2039(mainscreen: main = null, mybutton = null):
	
	mainscreen.tokens += 1
	#mainscreen.format_new_log(tr("TRIGGERED 'CROWLIKE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2039(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+1 TOKEN EVERY TIME A CARD GETS LOCKED.")
	
	return desc	
	
	
	

func can_be_spawned_2040(mainscreen: main = null) -> bool:
	return mainscreen.id_pool.has(7)


func signal_passive_2040(mainscreen: main = null, mybutton = null):
	mainscreen.connect("glitch_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2040(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("glitch_type_triggered" , mybutton.reserve_passive)

func reserve_passive_2040(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false and mainscreen.current_queue_skill.long_deactivate == false:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1



func passive_item_2040(mainscreen: main = null, mybutton = null):
	
	mainscreen.rare_shop_chance += 0.5
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	#mainscreen.format_new_log(tr("TRIGGERED 'DATA MINER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2040(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("EVERY TIME A GLITCH CARD TRIGGERS, SLIGHTLY REDUCE CHANCE FOR COMMON CARDS AND PERKS TO APPEAR IN SHOP.")
	
	return desc	
	





func can_be_spawned_2045(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2045(mainscreen: main = null, mybutton = null):
	mainscreen.max_token_interest += 2
	mainscreen.tokens += 5
	
func disconnect_passive_2045(mainscreen: main = null, mybutton = null):
	mainscreen.max_token_interest -= 2


func reserve_passive_2045(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2045(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'PERSISTENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2045(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("IMMEDIATELY GAIN +5 TOKENS.\n\nMAX INTEREST +2.")
	
	return desc




func can_be_spawned_2046(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2046(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.add_new_pill(0)
	
func disconnect_passive_2046(mainscreen: main = null, mybutton = null):
	pass


func reserve_passive_2046(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2046(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'PASSIVE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2046(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") 
	var desc2 = tr("IMMEDIATELY GAIN WHITE POWDER.\n\n(MUST HAVE EMPTY PILL SLOT.)")
	
	desc2 += "\n\n(" + tr("WHITE POWDER") + ": " + tr("IF USED WHEN MARKET IS OPEN, PERMANENTLY DELETE FIRST FIVE CARDS IN QUEUE AND REDRAW THEM.") + ")"
	
	#desc = desc + desc2
	
	return desc + desc2





func can_be_spawned_2047(mainscreen: main = null) -> bool:
	if mainscreen.perk_buy_cost > 0:
		return true
	else:
		return false

	
func signal_passive_2047(mainscreen: main = null, mybutton = null):
	mainscreen.perk_buy_cost -= 3
	
#	if mainscreen.perk_buy_cost <= 0:
#		mainscreen.perk_buy_cost = 0
	
func disconnect_passive_2047(mainscreen: main = null, mybutton = null):
	pass


func reserve_passive_2047(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2047(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'PASSIVE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2047(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("PERK PRICE -3 TOKENS.\n\n(PERK PRICE CANNOT GO BELOW 0)")
	
	return desc





func can_be_spawned_2048(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2048(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("pre_last_card_trigger" , mybutton.reserve_passive)
	
func disconnect_passive_2048(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("pre_last_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2048(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			if randi_range(1,3) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2048(mainscreen: main = null, mybutton = null):
	
	if mainscreen.current_queue_skill.remove_queued == false:
		if mainscreen.current_queue_skill.get_index() == mainscreen.skill_slot - 1:
			mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))
			mainscreen.current_queue_skill.remove_queued = true
			mainscreen.removed_card.emit()
	
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2048(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("LAST CARD IN QUEUE GETS 1 IN 3 CHANCE TO DELETE ITSELF AFTER TRIGGERING.")
	
	return desc
		
		


func can_be_spawned_2049(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2049(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("pre_second_card_trigger" , mybutton.reserve_passive)
	
func disconnect_passive_2049(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("pre_second_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2049(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2049(mainscreen: main = null, mybutton = null):
	
	mainscreen.tokens += 1
	
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2049(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+1 TOKEN EVERY TIME THE SECOND CARD IN QUEUE TRIGGERS.")
	
	return desc
		
		
	




func can_be_spawned_2050(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2050(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("perk_selected" , mybutton.trigger_passive)
	mainscreen.next_perk_stack += 1
	
func disconnect_passive_2050(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("perk_selected" , mybutton.trigger_passive)
	

func reserve_passive_2050(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2050(mainscreen: main = null, mybutton = null):
	
	mainscreen.disconnect("perk_selected" , mybutton.trigger_passive)
	
	mybutton.applied_nodes.clear()
	mybutton.temp_disabled = false
	mybutton.temp_stacks = 0
	mybutton.perk_count = 0
	mybutton.visible = true
	mybutton.to_be_deleted = false
			
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	mainscreen.remove_passive(mybutton)
	
	
func setup_desc_2050(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + ("NEXT TIME A PERK IS BOUGHT FROM THE SHOP, GET +1 EXTRA COPY OF IT.\nTHEN, DELETE THIS PERK.")
	
	return desc
		
		



func can_be_spawned_2051(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2051(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("moved_card" , mybutton.trigger_passive)
	mainscreen.connect("discarded_card" , mybutton.trigger_passive)
	
func disconnect_passive_2051(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("moved_card" , mybutton.trigger_passive)
	mainscreen.disconnect("discarded_card" , mybutton.trigger_passive)


func reserve_passive_2051(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				if randi_range(1, 5) == 1:
					mainscreen.queued_passive_list += [mybutton]
					mainscreen.queued_passive_tick += 1
			

func passive_item_2051(mainscreen: main = null, mybutton = null):
	
	for x in mybutton.perk_count:
		if randi_range(1, 5) == 1:
			if mybutton.temp_stacks == 0:
				mainscreen.hand_modify_cost -= mainscreen.modify_cost_scale
				
				mybutton.temp_stacks 
				mybutton.temp_stacks += 1
				mybutton.queued_visual_trigger += 1
		
	mybutton.temp_stacks = 0
	
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2051(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("1 IN 5 CHANCE FOR COST TO NOT INCREASE WHEN MOVING OR DISCARDING CARDS.")
	
	return desc




func can_be_spawned_2052(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2052(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	if mainscreen.tokens <= 100:
		mainscreen.tokens *= 2.0
	else:
		mainscreen.tokens += 100
		
func disconnect_passive_2052(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	pass

func reserve_passive_2052(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2052(mainscreen: main = null, mybutton = null):
	
	for x in mybutton.perk_count:
		
		if mybutton.temp_stacks == 0:
			mainscreen.hand_modify_cost -= mainscreen.modify_cost_scale
			mybutton.temp_stacks 
			mybutton.temp_stacks += 1
			mybutton.queued_visual_trigger += 1
		
	mybutton.temp_stacks = 0
	
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2052(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("DOUBLE TOKENS.\n(MAXIMUM: +100)")
	
	return desc








func can_be_spawned_2053(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2053(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("pre_card_the_police_trigger" , mybutton.reserve_passive)
	
	if mainscreen.on_load == false:
		var random_new_key = str(randi_range(1,100000))

		while mainscreen.full_deck.has(random_new_key) == true:
			random_new_key = str(randi_range(1,100000))


		
		mainscreen.full_deck[random_new_key] = {
			"index": int(2129),
			"stack": 0,
			"tags": {},
			"level": 0
			
		}
		
		mainscreen.current_remaining_deck[random_new_key] = {
			"index": int(2129),
			"stack": 0,
			"tags": {},
			"level": 0
		}
		
	#mybutton.stack = 5
	
func disconnect_passive_2053(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("pre_card_the_police_trigger" , mybutton.reserve_passive)
	pass

func reserve_passive_2053(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2053(mainscreen: main = null, mybutton = null):
	
#	mainscreen.new_stock.base_volatility = -mybutton.stack/100
#
#	mainscreen.new_stock.check_data(1, 9)
#	#mainscreen.queued_tick += 1
#
#	mainscreen.new_day()
#
#
#	mybutton.stack += 3
#
#	mainscreen.format_new_log(tr("TRIGGERED 'CORRUPTED'!"))
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2053(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("ADD 'RESET' CARD TO THE DECK.\n\nRESET CARD WILL SET THE PRICE TO $100 UPON TRIGGERING, THEN DELETE ITSELF.")
	
	
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			desc = desc.replace("xxx", str(mybutton.stack))
		else:
			desc = desc.replace("xxx", "3")
	else:
		desc = desc.replace("xxx", "3")
		
	return desc
		




func can_be_spawned_2054(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2054(mainscreen: main = null, mybutton = null):
	mainscreen.connect("red_card_trigger" , mybutton.reserve_passive)

func disconnect_passive_2054(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("red_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2054(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		if mybutton.temp_stacks == 0:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2054(mainscreen: main = null, mybutton = null):
	
	mybutton.temp_stacks += 1
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2054(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("FIRST RED(NEGATIVE) CARD IN QUEUE GETS +1 TRIGGER.")
	desc = desc.replace("(", " (")
	return desc
		




func can_be_spawned_2055(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2055(mainscreen: main = null, mybutton = null):
	mainscreen.connect("green_card_trigger" , mybutton.reserve_passive)
	
	
func disconnect_passive_2055(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("green_card_trigger" , mybutton.reserve_passive)
	

func reserve_passive_2055(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		if mybutton.temp_stacks == 0:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2055(mainscreen: main = null, mybutton = null):
	
	mybutton.temp_stacks += 1
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2055(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("FIRST GREEN(POSITIVE) CARD IN QUEUE GETS +1 TRIGGER.")
	desc = desc.replace("(", " (")
	return desc
		





func can_be_spawned_2056(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2056(mainscreen: main = null, mybutton = null):
	mainscreen.connect("green_card_trigger" , mybutton.reserve_passive)
	mainscreen.connect("red_card_trigger" , mybutton.reserve_passive)
func disconnect_passive_2056(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("green_card_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("red_card_trigger" , mybutton.reserve_passive)

func reserve_passive_2056(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		var is_underdog = true
		
		var target = mainscreen.current_queue_skill
		if target.mycolor == "RED":
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x != target:
					if x.mycolor == "RED":
						is_underdog = false
		
		elif target.mycolor == "GREEN":
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton and x != target:
					if x.mycolor == "GREEN":
						is_underdog = false
						
		else:
			is_underdog = false
		
		if is_underdog == true:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2056(mainscreen: main = null, mybutton = null):
	
	var target = mainscreen.current_queue_skill
	
	#isremoved
	
	
	target.level += 2
	target.remaining_repeat_count += 2
	#target.animation_player.play("inactive_bounce")
	
	if target.remove_queued == false:
		mainscreen.full_deck.erase(str(target.mydictkey))
		
		mainscreen.full_deck[str(target.mydictkey)] = {
			"index": target.myindex,
			"stack": target.stack,
			"tags": target.tags,
			"level": target.level
		}
		
	target.setup_button()
	
	#mainscreen.current_queue_skill.remaining_repeat_count += 1
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2056(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("IF EXACTLY ONE GREEN CARD, OR ONE RED CARD IS IN QUEUE, IT GETS PERMANENT +2 TRIGGER COUNT.")
	
	return desc





func can_be_spawned_2057(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2057(mainscreen: main = null, mybutton = null):
	mainscreen.connect("card_triggered" , mybutton.reserve_passive)
	
func disconnect_passive_2057(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("card_triggered" , mybutton.reserve_passive)

func reserve_passive_2057(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		var is_triplet = false
		
		var target = mainscreen.current_queue_skill
		var target_index = target.get_index()
		
		var comboed_for = 0
		var prev = 0
#
#		if target_index + 1 < mainscreen.queued_skills.get_child_count():
#			if mainscreen.queued_skills.get_child(target_index + 1).myindex != target.myindex:
		while prev <= target_index and comboed_for == prev:
			var compareto = mainscreen.queued_skills.get_child(target_index-prev)
			if compareto is MySkillButton:
				if compareto.myindex == target.myindex and compareto.remove_queued == false and compareto.deactivate == false:
					comboed_for += 1
				
			prev += 1
		
		
		if comboed_for == 3:
			is_triplet = true
			
		
		if is_triplet == true and mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.deactivate == false:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		


func passive_item_2057(mainscreen: main = null, mybutton = null):
	
	var index = mainscreen.current_queue_skill.get_index()
	
	if index >= 2:
		var prev = mainscreen.queued_skills.get_child(index-1)
		var prev2 = mainscreen.queued_skills.get_child(index-2)
		
		if prev != null and prev is MySkillButton:
			if prev.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				prev.remove_queued = true
				mainscreen.full_deck.erase(str(prev.mydictkey))
				
		if prev2 != null and prev is MySkillButton:
			if prev2.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
				prev2.remove_queued = true
				mainscreen.full_deck.erase(str(prev2.mydictkey))
				
		
		var target = mainscreen.current_queue_skill
		
		target.level += 1
		target.remaining_repeat_count += 1
		#target.animation_player.play("inactive_bounce")
		
		if target.remove_queued == false:
			mainscreen.full_deck.erase(str(target.mydictkey))
			
			
			mainscreen.full_deck[str(target.mydictkey)] = {
				"index": target.myindex,
				"stack": target.stack,
				"tags": target.tags,
				"level": target.level
			}
			
		target.setup_button()
		
		mainscreen.current_queue_skill.remaining_repeat_count += 1
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2057(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF THREE IDENTICAL CARDS ARE QUEUED IN A ROW, DELETE THE FIRST TWO, AND GIVE THE LAST ONE PERMANENT +1 TRIGGER COUNT.")
	
	return desc




func can_be_spawned_2058(mainscreen: main = null) -> bool:
	return true


func signal_passive_2058(mainscreen: main = null, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)

func disconnect_passive_2058(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)

func reserve_passive_2058(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	

func passive_item_2058(mainscreen: main = null, mybutton = null):
	mybutton.stack = randi_range(0,mainscreen.queued_skills.get_child_count()-1)
	
	mainscreen.marked_slot_2058 = mybutton.stack
	
	if mainscreen.queued_skills.get_child(mybutton.stack) is MySkillButton:
		
		mainscreen.queued_skills.get_child(mybutton.stack).conditional_arrow.visible = true
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2058(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]\n\n") + tr("AT THE START OF THE DAY, MARK A RANDOM QUEUE SLOT.\nCARD IN THE MARKED SLOT WILL GET +2 TRIGGERS.")
	
	return desc	
	




func can_be_spawned_2501(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2501(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("fifth_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("fourth_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("last_card_finished_trigger" , mybutton.reserve_passive)
	
	if mainscreen.on_load == false:
		mainscreen.skill_slot -= 2
	
func disconnect_passive_2501(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("fifth_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("fourth_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("last_card_finished_trigger" , mybutton.reserve_passive)

	mainscreen.skill_slot += 2
	
func reserve_passive_2501(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
			

func passive_item_2501(mainscreen: main = null, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2501(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("LAST FOUR CARDS IN QUEUE GETS +1 TRIGGER COUNT.\n\n-2 CARD QUEUE SLOT.")
	
	return desc
		
		


func can_spawn_event(mainscreen: main = null, myindex:int = 0):
	
	var alt_cond = true
	
	if myindex == 10001:
		if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
			alt_cond = false
	
	if myindex == 10021:
		if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
			alt_cond = false
			
	if myindex == 10011:
		if SaveNum.current_char == 3 or (SaveNum.current_char == 11 and mainscreen.cus_can_skip_card_sel == true):
			alt_cond = false
	
	if myindex == 10015:
		if mainscreen.id_pool.has(0) == false or mainscreen.id_pool.has(1) == false:
			alt_cond = false
	
	return alt_cond





func can_be_spawned_2502(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2502(mainscreen: main = null, mybutton = null):
	mainscreen.connect("first_card_finished_trigger" , mybutton.reserve_passive)
	if mainscreen.on_load == false:
		if mainscreen.today_rework_week <= 2:
			mainscreen.week_due_debt /= mainscreen.early_week_debt_mult
			
			mainscreen.early_week_debt_mult += 2.0
			mainscreen.week_debt_mult += 2.0
			mainscreen.week_due_debt *= mainscreen.early_week_debt_mult
		
#
#			if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.early_week_debt_mult:
#				mainscreen.week_due_debt *= 1.4
				
		else:
			mainscreen.week_due_debt /= mainscreen.week_debt_mult
			
			mainscreen.week_debt_mult += 2.0
			mainscreen.early_week_debt_mult += 2.0
			mainscreen.week_due_debt *= mainscreen.week_debt_mult
		
		
func disconnect_passive_2502(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("first_card_finished_trigger" , mybutton.reserve_passive)
	
	if mainscreen.today_rework_week <= 2:
		mainscreen.week_due_debt /= mainscreen.early_week_debt_mult
		
		mainscreen.early_week_debt_mult -= 2.0
		mainscreen.week_debt_mult -= 2.0
		
		mainscreen.week_due_debt *= mainscreen.early_week_debt_mult
	
#
#			if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.early_week_debt_mult:
#				mainscreen.week_due_debt *= 1.4
			
	else:
		mainscreen.week_due_debt /= mainscreen.week_debt_mult
		
		mainscreen.week_debt_mult -= 2.0
		mainscreen.early_week_debt_mult -= 2.0
		
		mainscreen.week_due_debt *= mainscreen.week_debt_mult
	

func reserve_passive_2502(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2502(mainscreen: main = null, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 6
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2502(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("FIRST CARD IN QUEUE GETS +6 TRIGGERS.\n\nALL WEEKLY TARGETS INCREASED BY +200%.")
	
	return desc
	



func can_be_spawned_2503(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2503(mainscreen: main = null, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)

func disconnect_passive_2503(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)


func reserve_passive_2503(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2503(mainscreen: main = null, mybutton = null):
	
	#mainscreen.queued_tick += 1
	mainscreen.tokens += 30
	#mainscreen.format_new_log(tr("TRIGGERED 'CONSISTENT+'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2503(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + ("EVERY TIME A CARD TRIGGERS, -1 TOKEN.\n\nEVERY TIME A COMBO IS TRIGGERED, +30 TOKENS.")
	
	return desc
		




func can_be_spawned_2504(mainscreen: main = null) -> bool:
	if SaveNum.current_char == 2 or SaveNum.current_char == 9 or mainscreen.cus_short_sell == true:
		return false
	else:
		return true
	
func signal_passive_2504(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward += 20
	mainscreen.base_token_reward -= 5
	#mainscreen.trade_reward -= 5
	
func disconnect_passive_2504(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward -= 20
	mainscreen.base_token_reward += 5
	#mainscreen.trade_reward += 5


func reserve_passive_2504(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		
	

func passive_item_2504(mainscreen: main = null, mybutton = null):
	

	#mainscreen.queued_tick += 1

	#mainscreen.format_new_log(tr("TRIGGERED 'ANTIWORK+'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2504(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + ("SKIPPING GRANTS YOU EXTRA +20 TOKENS.\n\nDAILY TOKEN REWARD -5.")
	
	return desc
		




func can_be_spawned_2505(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2505(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.max_pill += 3
		mainscreen.pill_buy_cost += 3
	
func disconnect_passive_2505(mainscreen: main = null, mybutton = null):
	mainscreen.max_pill -= 3
	mainscreen.pill_buy_cost -= 3

func reserve_passive_2505(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2505(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
	
	#mainscreen.format_new_log(tr("TRIGGERED 'PHARMACIST+'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2505(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("GAIN +3 MAX PILL SLOT.\n\nPILL PRICE +3 TOKENS.")
	
	return desc





func can_be_spawned_2506(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2506(mainscreen: main = null, mybutton = null):
	
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)
	
	if mainscreen.on_load == false:
		mainscreen.skill_slot += 3
		
		
	
func disconnect_passive_2506(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)
	
	mainscreen.skill_slot -= 3


func reserve_passive_2506(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2506(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#
	for x in mybutton.perk_count:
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
		
	
	#mainscreen.format_new_log(tr("TRIGGERED 'BIGGER BRAIN'!"))
	
	mybutton.queued_trigger = false
	
		
func setup_desc_2506(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("+3 CARD QUEUE SLOT.\n\nADD A NULL CARD TO THE DECK AT THE START OF EVERY DAY.")
	
	return desc





func can_be_spawned_2508(mainscreen: main = null) -> bool:
	return true
	
func signal_passive_2508(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("perk_selected" , mybutton.trigger_passive)
	mainscreen.next_perk_stack += 1
	
func disconnect_passive_2508(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("perk_selected" , mybutton.trigger_passive)
	

func reserve_passive_2508(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2508(mainscreen: main = null, mybutton = null):
	
	mainscreen.disconnect("perk_selected" , mybutton.trigger_passive)
	
	mybutton.applied_nodes.clear()
	mybutton.temp_disabled = false
	mybutton.temp_stacks = 0
	mybutton.perk_count = 0
	mybutton.visible = true
	mybutton.to_be_deleted = false
			
	#mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	mainscreen.remove_passive(mybutton)
	
	
func setup_desc_2508(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("NEXT TIME A PERK IS BOUGHT FROM THE SHOP, GET +1 EXTRA COPY OF IT.\nTHEN, DELETE THIS PERK.")
	
	return desc
		
		
#
#
#
#func can_be_spawned_2508(mainscreen: main = null) -> bool:
#	return true
#
#func signal_passive_2508(mainscreen: main = null, mybutton = null):
#	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
#	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
#	#mainscreen.connect("buy_perk_button_pressed" , mybutton.trigger_passive)
#	mainscreen.base_perk_stack += 1
#	mainscreen.next_perk_stack += 1
#	mainscreen.perk_buy_cost += 25
#
#func disconnect_passive_2508(mainscreen: main = null, mybutton = null):
#	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
#	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
#	#mainscreen.disconnect("buy_perk_button_pressed" , mybutton.trigger_passive)
#	mainscreen.base_perk_stack -= 1
#	mainscreen.next_perk_stack -= 1
#	mainscreen.perk_buy_cost -= 25
#
#
#func reserve_passive_2508(mainscreen: main = null, mybutton = null):
#	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
#		for x in mybutton.perk_count:
#				mainscreen.queued_passive_list += [mybutton]
#				mainscreen.queued_passive_tick += 1
#
#
#func passive_item_2508(mainscreen: main = null, mybutton = null):
#	pass
##
##	for x in mybutton.perk_count:
##		mainscreen.next_perk_stack += 1
#
#
#
#func setup_desc_2508(mainscreen: main = null, mybutton = null) -> String:
#
#	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("PERK PRICE +25.\n\nEVERY TIME A PERK IS BOUGHT FROM THE SHOP, GET +1 EXTRA COPY OF IT.")
#
#	return desc
#
#
#



func can_be_spawned_2510(mainscreen: main = null) -> bool:
	if mainscreen.max_pill > 1:
		return true
	else:
		return false

	
func signal_passive_2510(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = true
			x.interact_button.visible = false

			#x.audio_pill_delete.play()
			
			mainscreen.all_pill_indexes.erase(x.myindex)
			
			x.myindex = null
			x.interact_button.visible = false
			
			x.setup()
			
			mainscreen.pill_hbox.move_child(x, 0)
			mainscreen.tokens += 2
		
		while mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			mainscreen.add_new_pill(0)
		
		mainscreen.max_pill -= 1
		for x in mainscreen.all_pill_buttons:
			x.is_disabled = false
		
func disconnect_passive_2510(mainscreen: main = null, mybutton = null):
	mainscreen.max_pill += 1


func reserve_passive_2510(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2510(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'PASSIVE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2510(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n")
	var desc2  = tr("SELL ALL PILLS AND FILL UP EVERY PILL SLOT WITH WHITE POWDER.\n\n-1 MAX PILL SLOT.")
	
	desc2 += "\n\n(" + tr("WHITE POWDER") + ": " + tr("IF USED WHEN MARKET IS OPEN, PERMANENTLY DELETE FIRST FIVE CARDS IN QUEUE AND REDRAW THEM.") + ")"
	
	return desc + desc2






func can_be_spawned_2511(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2511(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.click_blocker.visible = true
		
		var targets = mainscreen.all_passive_buttons.duplicate(true)
		
		for x in targets:
			print("ANNIHIL ", x.myindex)
			if x.myindex != null:
				if x.myindex < int(10000):
					
					for xxx in x.perk_count:
						
						x.animation_player.play("bounce")
						await get_tree().create_timer(0.1*Engine.time_scale).timeout
						
						if x.perk_count > 1:
							x.perk_count -= 1
							mainscreen.tokens += 30
							
							x.disconnect_signal()
							
						elif x.myindex != null and x != mybutton:
							
							mainscreen.click_audio.play()
							
							x.temp_disabled = false
							x.temp_stacks = 0
							x.visible = true
							x.to_be_deleted = false
							x.perk_count = 0
							mainscreen.remove_passive(x)
							
							mainscreen.tokens += 30
						
						
		mainscreen.click_blocker.visible = false
	
	
func disconnect_passive_2511(mainscreen: main = null, mybutton = null):
	pass


func reserve_passive_2511(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2511(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	#mainscreen.format_new_log(tr("TRIGGERED 'ANNIHILATE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2511(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("DELETE ALL PERKS AND GAIN +30 TOKENS FOR EACH PERK DELETED.\n(THIS PERK CANNOT BE DUPLICATED THROUGH OTHER PERKS OR CARDS.)")
	
	return desc
	
	



func can_be_spawned_2512(mainscreen: main = null) -> bool:
	if mainscreen.cursed_shop_chance < 100:
		return true
		
	else:
		return false
		
	
func signal_passive_2512(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.connect("buy_perk_button_pressed" , mybutton.trigger_passive)
	mainscreen.cursed_shop_chance += 15
	
func disconnect_passive_2512(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("third_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	#mainscreen.disconnect("buy_perk_button_pressed" , mybutton.trigger_passive)
	mainscreen.cursed_shop_chance -= 15


func reserve_passive_2512(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2512(mainscreen: main = null, mybutton = null):
	
	for x in mybutton.perk_count:
		mainscreen.next_perk_stack += 1
	
	
	
func setup_desc_2512(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("+15% CHANCE FOR CURSED PERKS TO BE OFFERED IN SHOP.")
	
	return desc




func can_be_spawned_2513(mainscreen: main = null) -> bool:
	return true

	
func signal_passive_2513(mainscreen: main = null, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.card_modif_mult += 0.5
	
	
func disconnect_passive_2513(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.card_modif_mult -= (mybutton.stack/100)
	
	
func reserve_passive_2513(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2513(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#
	for x in mybutton.perk_count:
		mainscreen.card_modif_mult -= 0.05
	
	mybutton.stack -= 5
	
	#mainscreen.format_new_log(tr("TRIGGERED 'ACCELERATE+'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2513(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=Mediumorchid][b]CURSED[/b][/color]\n\n") + tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE xxxed BY +0.5X.\n\nAT THE END OF EVERY DAY, ALL CARDS' PRICE MODIFYING EFFECTS ARE DEBUFFED BY -0.05X.")
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			var stack : float = float(mybutton.stack) * mybutton.perk_count
			
			if stack > 0:
				desc = desc.replace("0.5", loc_numbers(str(stack/100)))
				desc = desc.replace("xxxed", tr("BUFFED"))
				desc = desc.replace("xxx", tr("BUFFED"))
			else:
				desc = desc.replace("+0.5", loc_numbers(str(stack/100)))
				desc = desc.replace("xxxed", tr("DEBUFFED"))
				desc = desc.replace("xxx", tr("DEBUFFED"))

	
	desc = desc.replace("xxxed", tr("BUFFED"))	
	desc = desc.replace("xxx", tr("BUFFED"))	
	
	return desc

	
	

func signal_passive_10001(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.short_sell_is += 1
	mainscreen.short_reward = 0
	mainscreen.short_sell_lev += 1
	
func disconnect_passive_10001(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.short_sell_is -= 1
	
	mainscreen.short_sell_lev -= 1
		
func passive_item_10001(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
	if mybutton != null:
		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
		
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc
		
	



	
func signal_passive_10002(mainscreen: main = null, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10002(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10002(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10002(mainscreen: main = null, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
		
	else:
		if mainscreen.tokens >= 5:
			mainscreen.tokens -= 5
		else:
			mainscreen.tokens = 0
			
		#mainscreen.format_new_log(tr("TRIGGERED 'UNUSUAL ACTIVITY'!"))
		mybutton.applied_nodes += [mainscreen.current_queue_skill]



	mybutton.queued_trigger = false
	
	
func setup_desc_10002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("-5 TOKENS EVERY TIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = ("-5 TOKENS EVERY TIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc	
	




func signal_passive_10003(mainscreen: main = null, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10003(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10003(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10003(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
		
	for x in 2:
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
			
		


	mybutton.queued_trigger = false
	
	
func setup_desc_10003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("2 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
	if mybutton != null:
		desc = tr("2 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc	
	




func signal_passive_10004(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.base_token_reward += 5
	
#	var debt_days : Dictionary = {
#	"0" : 1400,
#	"5" : 2100,
#	"10" : 3200,
#	"15" : 5000,
#	"20" : 12000,
#	"25" : 50000,
#	"30" : 120_000,
#	"35" : 300_000,
#	"40" : 10_000_000,
#	"46" : 1_000_000_000,
#	"50" : 10_000_000_000_000.00,
#	"55" : 1_000_000_000_000_000_000.00,
#	"60" : 1_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"65" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"70" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"75" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"80" : INF,
#}
#	var debt_days : Dictionary = {
#	"0" : 1400,
#	"5" : 2100,
#	"10" : 3200,
#	"15" : 6000,
#	"20" : 20000,
#	"25" : 80000,
#	"30" : 250_000,
#	"35" : 1_000_000,
#	"40" : 10_000_000,
#	"46" : 1_000_000_000,
#	"50" : 1_000_000_000_000.00,
#	"55" : 1_000_000_000_000_000_000.00,
#	"60" : 1_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"65" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"70" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"75" : 1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00,
#	"80" : INF,
#}
#
#	var targ = mainscreen.today_rework_day
#
#	while targ%5 != 0:
#		targ -= 1
	
	if mainscreen.on_load == false:
		if mainscreen.today_rework_week <= 2:
			mainscreen.week_due_debt /= mainscreen.early_week_debt_mult
			
			mainscreen.early_week_debt_mult += 0.4
			mainscreen.week_debt_mult += 0.4
			
			mainscreen.week_due_debt *= mainscreen.early_week_debt_mult
		
#
#			if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.early_week_debt_mult:
#				mainscreen.week_due_debt *= 1.4
				
		else:
			mainscreen.week_due_debt /= mainscreen.week_debt_mult
			
			mainscreen.week_debt_mult += 0.4
			mainscreen.early_week_debt_mult += 0.4
			
			mainscreen.week_due_debt *= mainscreen.week_debt_mult
		
#
#			if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.week_debt_mult:
#				mainscreen.week_due_debt *= 1.4
			
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10004(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.base_token_reward -= 5
	if mainscreen.today_rework_week <= 2:
		mainscreen.week_due_debt /= mainscreen.early_week_debt_mult
		
		mainscreen.early_week_debt_mult -= 0.4
		
		mainscreen.week_debt_mult -= 0.4
		
		mainscreen.week_due_debt *= mainscreen.early_week_debt_mult
	
#
#			if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.early_week_debt_mult:
#				mainscreen.week_due_debt *= 1.4
			
	else:
		mainscreen.week_due_debt /= mainscreen.week_debt_mult
		
		mainscreen.early_week_debt_mult -= 0.4
		
		mainscreen.week_debt_mult -= 0.4
		mainscreen.week_due_debt *= mainscreen.week_debt_mult
	
	
	
	#mainscreen.week_due_debt *= 1.4

func reserve_passive_10004(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10004(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true	
#

	mybutton.queued_trigger = false
	
	
func setup_desc_10004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("+5 DAILY TOKENS. WEEKLY TARGET INCREASED.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
	if mybutton != null:
		desc = tr("+5 DAILY TOKENS. WEEKLY TARGET INCREASED.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc	
	






func signal_passive_10005(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	

#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	if mainscreen.min_cards_for_combo >= 1:
		mainscreen.min_cards_for_combo -= 1
	
func disconnect_passive_10005(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.min_cards_for_combo += 1
		
func passive_item_10005(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10005(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc
		
	




func signal_passive_10006(mainscreen: main = null, mybutton = null):
	mainscreen.base_token_reward += 3
	#mybutton.alt_stack = mainscreen.max_token_interest
	#mainscreen.max_token_interest = 0
	mainscreen.can_earn_interest = false
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
#
	
func disconnect_passive_10006(mainscreen: main = null, mybutton = null):
	mainscreen.base_token_reward -= 3
	#mainscreen.max_token_interest = mybutton.alt_stack
	mainscreen.can_earn_interest = true
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
func reserve_passive_10006(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10006(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
	
	
func setup_desc_10006(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("GAIN +3 EXTRA TOKENS AT THE END OF THE DAY, BUT RECEIVE NO INTEREST.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("GAIN +3 EXTRA TOKENS AT THE END OF THE DAY, BUT RECEIVE NO INTEREST.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc
		
	
	


func signal_passive_10008(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("current_queue_skill_set" , mybutton.trigger_passive)
	mainscreen.pickers_enabled += 1
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	
func disconnect_passive_10008(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("current_queue_skill_set" , mybutton.trigger_passive)
	mainscreen.pickers_enabled = 0
	
	
	
func reserve_passive_10008(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10008(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
	var pickercount: float  = mainscreen.queued_skills.get_child_count()
	pickercount = floori(pickercount/2)
	
	var n = 0
	#n = 0~4
	while n < pickercount:
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.long_deactivate = true
			n += 1
	
	#n = 5~9	
	while n < mainscreen.queued_skills.get_child_count():
		
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.remaining_repeat_count += 1
			n += 1
		
		



	mybutton.queued_trigger = false
	
	
	
func setup_desc_10008(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("CARDS QUEUED IN THE FIRST HALF WILL HAVE NO EFFECT. ALL OTHER CARDS WILL GET +1 TRIGGER COUNT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("FIRST FIVE CARDS IN QUEUE WILL HAVE NO EFFECT. THE OTHER FIVE CARDS WILL GET +1 TRIGGER COUNT.\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return desc	
	
	



func signal_passive_10009(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.sell_enabled -= 1
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10009(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.sell_enabled += 1
	
func reserve_passive_10009(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10009(mainscreen: main = null, mybutton = null):
	
		
#	if mainscreen.current_queue_skill != null:
#
#		pass
#
#
#	else:
#
#		mybutton.stack -= 1
#
#	if mybutton.stack == 0:
#		mybutton.to_be_deleted = true

	mybutton.queued_trigger = false
	
	
func setup_desc_10009(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("SHARES WILL ONLY BE SOLD AT THE END OF FRIDAY.\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("SHARES WILL ONLY BE SOLD AT THE END OF FRIDAY.\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	









func signal_passive_10011(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.add_count = 3
	mainscreen.start_reroll_cost += 2
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10011(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.add_count = 1
	mainscreen.start_reroll_cost -= 2
	
func reserve_passive_10011(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10011(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
#
#		pass
		


	mybutton.queued_trigger = false
	
	
func setup_desc_10011(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("YOU CAN SELECT ANY AMOUNT OF CARDS IN CARD SELECTION, BETWEEN 0 TO 6.") + tr("\n\nCOST TO REROLL CARDS INCREASED BY +2.")+ tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("YOU MUST SELECT EXTRA OPTIONS IN CARD SELECT.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
#
	return desc	





func signal_passive_10012(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("retriggered_5_times" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	
func disconnect_passive_10012(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("retriggered_5_times" , mybutton.trigger_passive)

	
func reserve_passive_10012(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10012(mainscreen: main = null, mybutton = null):
#	print("@@10012 CHARGED!", mainscreen.current_queue_skill)
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#
#	else:
	print("@@10012 TRIGGERED!", mainscreen.current_queue_skill)
	
	
	if mainscreen.current_queue_skill.remove_queued == false:
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
	mainscreen.current_queue_skill.remove_queued = true
	mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))


	

	mybutton.queued_trigger = false
	
	
func setup_desc_10012(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("IF A SINGLE CARD TRIGGERS FIVE OR MORE TIMES IN A SINGLE DAY, DELETE IT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("IF A SINGLE CARD TRIGGERS FIVE OR MORE TIMES IN A SINGLE DAY, DELETE IT.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	






func signal_passive_10013(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("combo_triggered" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
		
	
func disconnect_passive_10013(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("combo_triggered" , mybutton.trigger_passive)

	
func reserve_passive_10013(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10013(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#
#	else:
#
	var fintarget : MySkillButton
	var target
	
	var maxloop = 10
	var current_loop = 0
	
	while target is MySkillButton == false:
		var randid = randi_range(0, mainscreen.skill_slot-1)
		target = mainscreen.queued_skills.get_child(randid)
		
		
		if (target == mainscreen.current_queue_skill or target.remove_queued == true) and current_loop < maxloop :
			target = null
		
		current_loop += 1
		
		
	fintarget = target
	

	if fintarget.remove_queued == false:
		mainscreen.removed_card.emit()
		#mainscreen.play_stop_audio.play()
	fintarget.remove_queued = true
	mainscreen.full_deck.erase(str(fintarget.mydictkey))
	
	


	mybutton.queued_trigger = false
	
	
func setup_desc_10013(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = ("DELETE A RANDOM CARD IN QUEUE EVERY TIME A COMBO IS TRIGGERED.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
	if mybutton != null:
		desc = ("DELETE A RANDOM CARD IN QUEUE EVERY TIME A COMBO IS TRIGGERED.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	


func signal_passive_10014(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("last_card_finished_trigger" , mybutton.reserve_passive)
	
func disconnect_passive_10014(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("last_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_10014(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#for x in mybutton.perk_count:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
			

func passive_item_10014(mainscreen: main = null, mybutton = null):
	
	var target = mainscreen.current_queue_skill
	
	if target.remove_queued == false:
		mainscreen.full_deck.erase(str(target.mydictkey))
		target.remove_queued = true
		mainscreen.removed_card.emit()
		
	#mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
#func signal_passive_10014(mainscreen: main = null, mybutton = null):
#	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#	mainscreen.connect("current_queue_skill_set" , mybutton.trigger_passive)
#	mainscreen.restructuring_enabled += 1
#
##	if mybutton.stack == 5:
##		mybutton.stack = mainscreen.today_rework_day + 4
#
#
#func disconnect_passive_10014(mainscreen: main = null, mybutton = null):
#	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
#	mainscreen.disconnect("current_queue_skill_set" , mybutton.trigger_passive)
#	mainscreen.restructuring_enabled = 0

	
#func reserve_passive_10014(mainscreen: main = null, mybutton = null):
#	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
#		mainscreen.queued_passive_list += [mybutton]
#		mainscreen.queued_passive_tick += 1
#
#
#func passive_item_10014(mainscreen: main = null, mybutton = null):
#
##	if mainscreen.is_ending_skills == true:
##		if mainscreen.today_rework_day == mybutton.stack:
##			mybutton.to_be_deleted = true
#
#	var n = 0
#		#n = 0~4
#
#
#	while n < mainscreen.queued_skills.get_child_count():
#
#		var target = mainscreen.queued_skills.get_child(n)
#		if target is MySkillButton:
#			target.long_deactivate = false
#
#		n += 1
#
#	n = 1
#
#	var target = mainscreen.queued_skills.get_child(mainscreen.queued_skills.get_child_count()-n)
#
#	var found_last_green = false
#	var found_last_red = false
#
#	while n <= mainscreen.queued_skills.get_child_count() and found_last_green == false:
#		target = mainscreen.queued_skills.get_child(mainscreen.queued_skills.get_child_count()-n)
#		if target is MySkillButton:
#			if target.mycolor == "GREEN":
#				target.long_deactivate = true
#				found_last_green = true
#
#		n += 1
#
#
#	n = 1
#
#	while n <= mainscreen.queued_skills.get_child_count() and found_last_red == false:
#		target = mainscreen.queued_skills.get_child(mainscreen.queued_skills.get_child_count()-n)
#		if target is MySkillButton:
#			if target.mycolor == "RED":
#				target.long_deactivate = true
#				found_last_red = true
#
#		n += 1
#
#
#	mybutton.queued_trigger = false
#
	
func setup_desc_10014(mainscreen: main = null, mybutton = null) -> String:
	
	#var desc = tr("LAST GREEN CARD IN QUEUE WILL PLAY NO EFFECT.\nLAST RED CARD IN QUEUE WILL PLAY NO EFFECT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	var desc = tr("LAST CARD IN QUEUE WILL DELETE ITSELF AFTER TRIGGERING.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#	if mybutton != null:
#		desc = tr("EVERY TIME A QUEUED CARD IS DELETED,  ADD A COPY OF A RANDOM QUEUED CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	





func signal_passive_10015(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("all_skills_finished_triggering" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10015(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("all_skills_finished_triggering" , mybutton.trigger_passive)

	
func reserve_passive_10015(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10015(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
#
	if mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		var target_index = randi_range(100, 110)
		
		if randi_range(1,2) == 1:
			target_index = randi_range(100, 113)
		else:
			target_index = randi_range(200, 213)
		
		
		var random_new_key = str(randi_range(1,100000))
	
		while mainscreen.full_deck.has(random_new_key) == true:
			random_new_key = str(randi_range(1,100000))
			
			
		
		var start_stack = ItemDic.norm_items[str(target_index)]["start_stack"]
		
		mainscreen.full_deck[random_new_key] = {
			"index": int(target_index),
			"stack": start_stack,
			"tags": {},
			"level": 0
			
		}
		
		mainscreen.current_remaining_deck[random_new_key] = {
			"index": int(target_index),
			"stack": start_stack,
			"tags": {},
			"level": 0
		}
		
		
		if target_index >= 200:
			mybutton.show_effect(Color.FIREBRICK, "+" + ItemDic.norm_items[str(target_index)]["name"])
		else:
			mybutton.show_effect(Color.GREEN, "+" + ItemDic.norm_items[str(target_index)]["name"])
		
		mybutton.applied_nodes += [mainscreen.current_queue_skill]
		mybutton.animation_player.play("bounce")
	


	mybutton.queued_trigger = false
	
	
func setup_desc_10015(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	





func signal_passive_10016(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("last_card_finished_trigger" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10016(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("last_card_finished_trigger" , mybutton.trigger_passive)

	
func reserve_passive_10016(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10016(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
#
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		var cards_to_lock = []
		
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.is_locked == false and x.remove_queued == false:
					cards_to_lock += [x]
					
		
		while cards_to_lock.size() > 3:
			cards_to_lock.erase(cards_to_lock.pick_random())
		
		for xxx in cards_to_lock:
			xxx.is_locked = true
			
		mybutton.applied_nodes += [mainscreen.current_queue_skill]
		
		mybutton.queued_trigger = false
		
	
func setup_desc_10016(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("AFTER ALL CARDS TRIGGER, LOCK THREE RANDOM CARDS.\nLOCKED CARDS WILL STAY IN QUEUE UNTIL THE NEXT DAY.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	




func signal_passive_10017(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.card_modif_mult -= 0.25
	
func disconnect_passive_10017(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.card_modif_mult += 0.25
		
func passive_item_10017(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10017(mainscreen: main = null, mybutton = null) -> String:

	var desc = tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE DEBUFFED BY -0.25X.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc
		
	
	



func signal_passive_10018(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.skill_slot -= 2
	
func disconnect_passive_10018(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.skill_slot += 2
		
func passive_item_10018(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10018(mainscreen: main = null, mybutton = null) -> String:

	var desc = tr("-2 CARD QUEUE SLOT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc




func signal_passive_10019(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.cursed_shop_chance += 30
	
func disconnect_passive_10019(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.cursed_shop_chance -= 30
		
func passive_item_10019(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10019(mainscreen: main = null, mybutton = null) -> String:

	var desc = tr("CHANCE FOR CURSED PERKS TO BE OFFERED IN SHOP IS SIGNIFICANTLY INCREASED.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc
	


func signal_passive_10020(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
#
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.min_cards_for_combo += 2
	
func disconnect_passive_10020(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.min_cards_for_combo -= 2
		
func passive_item_10020(mainscreen: main = null, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
#
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10020(mainscreen: main = null, mybutton = null) -> String:

	var desc = tr("REQUIRED CARD COUNT TO TRIGGER COMBOS +2.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc






func signal_passive_10021(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("friday_started" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	#mybutton.stack = mainscreen.skip_reward
	if mainscreen.on_load == false:
		mainscreen.skip_reward -= 5
		mybutton.stack = -5
	
func disconnect_passive_10021(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("friday_started" , mybutton.trigger_passive)
	
	mainscreen.skip_reward -= mybutton.stack
	
func reserve_passive_10021(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10021(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
#
	
	mainscreen.skip_reward += 25
	mybutton.stack += 25

	mybutton.queued_trigger = false
	
	
func setup_desc_10021(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("SKIPPING GIVES YOU 5 LESS TOKENS.\nHOWEVER, SKIPPING ON FRIDAY THIS WEEK WILL GIVE +20 EXTRA TOKENS.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	
#	if mybutton != null:
#		desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	
	





func signal_passive_10022(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("red_card_trigger" , mybutton.reserve_passive)
	print("!10022 connected")
func disconnect_passive_10022(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("red_card_trigger" , mybutton.reserve_passive)


func reserve_passive_10022(mainscreen: main = null, mybutton = null):
	print("!10022 reserving...")
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#for x in mybutton.perk_count:
		if randi_range(1,2) == 1:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
			print("!10022 reserved...")
			

func passive_item_10022(mainscreen: main = null, mybutton = null):
	print("!10022 triggered")
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]

	mybutton.queued_trigger = false
	
func setup_desc_10022(mainscreen: main = null, mybutton = null) -> String:
	
	#var desc = tr("LAST GREEN CARD IN QUEUE WILL PLAY NO EFFECT.\nLAST RED CARD IN QUEUE WILL PLAY NO EFFECT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
	var desc = tr("RED (NEGATIVE) CARDS HAVE 1 IN 2 CHANCE TO GET +1 TRIGGER COUNT.") + tr("\n\n(EFFECT REMOVED WHEN THIS WEEK ENDS)")
#
#	if mybutton != null:
#		desc = tr("EVERY TIME A QUEUED CARD IS DELETED,  ADD A COPY OF A RANDOM QUEUED CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	







func signal_passive_20000(mainscreen: main = null, mybutton = null):
	mainscreen.sell_enabled -= 1
	
func disconnect_passive_20000(mainscreen: main = null, mybutton = null):
	mainscreen.sell_enabled += 1
	
func reserve_passive_20000(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20000(mainscreen: main = null, mybutton = null):
	
	
	pass
	
	
func setup_desc_20000(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("AT THE END OF EACH WEEK, GAIN EXTRA TOKENS BASED ON HOW MUCH YOU OVERACHIEVED THE TARGET.")
	
	return desc	
	
func signal_passive_20001(mainscreen: main = null, mybutton = null):
	mainscreen.sell_enabled -= 1
	
func disconnect_passive_20001(mainscreen: main = null, mybutton = null):
	mainscreen.sell_enabled += 1
	
func reserve_passive_20001(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20001(mainscreen: main = null, mybutton = null):
	
	
	pass
	
	
func setup_desc_20001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("SHARES WILL ONLY AUTOMATICALLY BE SOLD AT END OF THE WEEK.")
	
	return desc	
	




func signal_passive_20002(mainscreen: main = null, mybutton = null):
	pass
	
func disconnect_passive_20002(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_20002(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20002(mainscreen: main = null, mybutton = null):
	
	
	pass
	
	
func setup_desc_20002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("YOU CAN ALWAYS CHOOSE TO SHORT SELL.")
	
	return desc	
	



func signal_passive_20003(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward -= 5
	
	mainscreen.short_reward = 0
	mainscreen.trade_reward = 5
	
func disconnect_passive_20003(mainscreen: main = null, mybutton = null):
	mainscreen.skip_reward += 10
	
func reserve_passive_20003(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20003(mainscreen: main = null, mybutton = null):

	pass
	
	
func setup_desc_20003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("SKIPPING DAYS ARE DISALLOWED.\nREGULAR TRADING WILL GIVE +5 TOKENS INSTEAD.")
	
	return desc	





func signal_passive_20004(mainscreen: main = null, mybutton = null):
	mainscreen.add_count = 3
	
func disconnect_passive_20004(mainscreen: main = null, mybutton = null):
	mainscreen.add_count = 3
	
func reserve_passive_20004(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20004(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_20004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("YOU CAN SELECT ANY AMOUNT OF CARDS IN CARD SELECTION, BETWEEN 0 TO 6.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("YOU CAN SELECT ANY AMOUNT OF CARDS IN CARD SELECT, BETWEEN 0 TO 6.")

	return desc	



func signal_passive_20005(mainscreen: main = null, mybutton = null):
	pass
	
func disconnect_passive_20005(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_20005(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20005(mainscreen: main = null, mybutton = null):
	
	
	pass
	
	
func setup_desc_20005(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("AT THE END OF EACH WEEK, GAIN +1 TOKEN FOR EVERY TWO CARDS IN DECK.")
	
	return desc	
	



func signal_passive_20006(mainscreen: main = null, mybutton = null):
	#mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("week_finished" , mybutton.trigger_passive)
#	if mybutton.stack == 5:
#		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_20006(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("week_finished" , mybutton.trigger_passive)

	
func reserve_passive_20006(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20006(mainscreen: main = null, mybutton = null):
	
#	if mainscreen.is_ending_skills == true:
#		if mainscreen.today_rework_day == mybutton.stack:
#			mybutton.to_be_deleted = true
#	else:
#
	mainscreen.max_pill += 1
		

	mybutton.queued_trigger = false
	
	
func setup_desc_20006(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("AT THE END OF EACH WEEK, GAIN +1 MAX PILL SLOT.")
	
#	if mybutton != null:
#		desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
#		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return desc	
	

func signal_passive_20007(mainscreen: main = null, mybutton = null):
	mainscreen.pill_sell_price = 3
	
func disconnect_passive_20007(mainscreen: main = null, mybutton = null):
	mainscreen.pill_sell_price = 3
	
func reserve_passive_20007(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20007(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_20007(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("SELLING PILLS WILL GIVE +3 TOKENS INSTEAD OF 2.")
	


	return desc	
		



func signal_passive_20008(mainscreen: main = null, mybutton = null):
	mainscreen.connect("marked_card_sel" , mybutton.trigger_passive)
	
func disconnect_passive_20008(mainscreen: main = null, mybutton = null):
	mainscreen.connect("marked_card_sel" , mybutton.trigger_passive)
	
func reserve_passive_20008(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20008(mainscreen: main = null, mybutton = null):
	
	mybutton.stack += 1
	
	if snappedi(mybutton.stack,1)%4 == 0:
		mainscreen.max_token_interest += 1
	
	mybutton.animation_player.play("bounce")
	
	
func setup_desc_20008(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("MARKED CARDS MAY APPEAR IN CARD SELECTION.\nFOR EVERY 4 MARKED CARDS SELECTED, +1 MAX INTEREST.\n\n(") + str(mybutton.stack) + " MARKED CARDS SELECTED SO FAR.)"
	
	
	return desc	
	


	
	
func signal_passive_20009(mainscreen: main = null, mybutton = null):
	mainscreen.setup_char_6()

func disconnect_passive_20009(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20009(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20009(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20009(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("CARDS MAY BE UPGRADED TO RECEIVE PERMANENT +1 TRIGGER COUNT.\n\nUPGRADING CARDS WILL COST 10X THE AMOUNT OF TOKENS NEEDED TO MOVE OR DISCARD CARDS.")
	
	return desc
		




func signal_passive_20010(mainscreen: main = null, mybutton = null):
	pass
	
func disconnect_passive_20010(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_20010(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20010(mainscreen: main = null, mybutton = null):

	pass
	
	
func setup_desc_20010(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("CARDS FROM ALL TYPES MAY APPEAR IN THE SHOP.")
	
	return desc	



func signal_passive_20011(mainscreen: main = null, mybutton = null):
	pass
	
func disconnect_passive_20011(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_20011(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20011(mainscreen: main = null, mybutton = null):

	pass
	
	
func setup_desc_20011(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("CONNECTIONS MAY NOT BE FORMED OR BROKEN.\nA PILL WILL STILL BE GIFTED AT THE END OF EVERY WEEK.")
	
	return desc	




func signal_passive_20012(mainscreen: main = null, mybutton = null):
	mainscreen.rare_shop_chance = 21
	
func disconnect_passive_20012(mainscreen: main = null, mybutton = null):
	mainscreen.rare_shop_chance = 21
	
func reserve_passive_20012(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20012(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_20012(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("CHANCE TO FIND UNCOMMON AND RARE CARDS HAVE BEEN SLIGHTLY INCREASED.\n\nCHANCE TO FIND UNCOMMON AND RARE PERKS HAVE BEEN SLIGHTLY INCREASED.")
	


	return desc	
		


	
func signal_passive_20013(mainscreen: main = null, mybutton = null):
	mainscreen.base_hand_modify_cost = 1

func disconnect_passive_20013(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	mainscreen.base_hand_modify_cost = 1

func reserve_passive_20013(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20013(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20013(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("COST TO MOVE, DISCARD, OR UPGRADE CARDS START FROM 1 EACH DAY.")
	
	return desc
		
		



	
func signal_passive_20014(mainscreen: main = null, mybutton = null):
	mainscreen.setup_char_8()

func disconnect_passive_20014(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20014(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20014(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20014(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("CARDS IN QUEUE MAY BE PERMANTLY DELETED AT ANY TIME THROUGH THE 'ROT' OPTION.\n\nCOST TO ROT CARDS STARTS AT 3 TOKENS AND PERMANENTLY INCREASES BY +3 UPON EVERY USE.")
	
	return desc
		

func signal_passive_20015(mainscreen: main = null, mybutton = null):
	pass

func disconnect_passive_20015(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20015(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20015(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20015(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("TWO RANDOM TYPES ARE SELECTED AT THE BEGINNING OF EACH RUN, INSTEAD OF BEING FIXED WITH BULLS AND BEARS.\nTHEN, ALL CARDS IN THE STARTING DECK ARE TRANSFORMED INTO RANDOM CARDS WITHIN THE AVAILABLE TYPES.")
	
	return desc



func signal_passive_20016(mainscreen: main = null, mybutton = null):
	mainscreen.cus_stacking_balance = true
	mainscreen.cus_deduct_balance = true

func disconnect_passive_20016(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20016(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20016(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20016(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("BALANCE DOES NOT RESET TO $1,000 AT THE END OF EACH WEEK.\n\nINSTEAD, TARGET AMOUNT IS DEDUCTED FROM BALANCE AT THE END OF EACH WEEK.")
	
	return desc



func signal_passive_20017(mainscreen: main = null, mybutton = null):
	pass

func disconnect_passive_20017(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20017(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20017(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20017(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("TARGET AMOUNTS HAVE BEEN ADJUSTED TO SCALE EXPONENTIALLY FAST!\nSTACK UP CASH TO SUCCEED.")
	
	return desc





func signal_passive_20020(mainscreen: main = null, mybutton = null):
	mainscreen.short_reward = 0
	mainscreen.trade_reward = 3
	
func disconnect_passive_20020(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20020(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20020(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20020(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("SKIPPING IS DISALLOWED. YOU CAN ALWAYS CHOOSE TO SHORT SELL INSTEAD, AND REGULAR TRADING GIVES +3 TOKENS.")
	
	return desc
	
	

func signal_passive_20021(mainscreen: main = null, mybutton = null):
	if mainscreen.difficulty <= 0:
		mainscreen.victory_day = 20
	else:
		mainscreen.victory_day = 25
	
	mainscreen.day_text_4.text = tr("[right]WEEK: ") + str(mainscreen.today_rework_week) + "/" + str(ceil(mainscreen.victory_day/5))
	mainscreen.day_text_3.text = tr("[right]DAY: ") + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
	
func disconnect_passive_20021(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20021(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20021(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20021(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEK 4 IS THE FINAL WEEK.\n\n(WEEK 5 IS THE FINAL WEEK FOR JUNIOR DIFFICULTY AND BEYOND)")
	
	return desc




func signal_passive_20018(mainscreen: main = null, mybutton = null):
	mainscreen.free_hand_modif = 1

func disconnect_passive_20018(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20018(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20018(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20018(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("ONE EXTRA MOVE/DISCARD EACH DAY CAN BE DONE WITHOUT ANY TOKEN COST.")
	
	return desc
	

func signal_passive_20019(mainscreen: main = null, mybutton = null):
	pass

func disconnect_passive_20019(mainscreen: main = null, mybutton = null):
	#mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	pass

func reserve_passive_20019(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_20019(mainscreen: main = null, mybutton = null):
	
	#mainscreen.tokens += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20019(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("ACHIEVEMENTS AND CHARACTERS CANNOT BE UNLOCKED IN THIS MODE.")
	
	return desc
	

func signal_passive_20100(mainscreen: main = null, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)

func disconnect_passive_20100(mainscreen: main = null, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)


func reserve_passive_20100(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_20100(mainscreen: main = null, mybutton = null):
	
	#mainscreen.queued_tick += 1
	mainscreen.tokens += 3
	#mainscreen.format_new_log(tr("TRIGGERED 'INSIDER TRADING'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_20100(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("EVERY TIME A COMBO IS TRIGGERED, +3 TOKENS.")
	
	return desc
		










func signal_passive_30000(mainscreen: main = null, mybutton = null):
	mainscreen.victory_day = 40
	mainscreen.day_text_4.text = tr("[right]WEEK: ") + str(mainscreen.today_rework_week) + "/" + str(ceil(mainscreen.victory_day/5))
	mainscreen.day_text_3.text = tr("[right]DAY: ") + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
		
	
func disconnect_passive_30000(mainscreen: main = null, mybutton = null):
	mainscreen.victory_day = 40
	mainscreen.day_text_4.text = tr("[right]WEEK: ") + str(mainscreen.today_rework_week) + "/" + str(ceil(mainscreen.victory_day/5))
	mainscreen.day_text_3.text = tr("[right]DAY: ") + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
	
func reserve_passive_30000(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30000(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30000(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEK 8 IS THE NEW TARGET.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEK 8 IS THE NEW TARGET.")

	return desc	





func signal_passive_30001(mainscreen: main = null, mybutton = null):
	mainscreen.base_token_reward = 3
	
func disconnect_passive_30001(mainscreen: main = null, mybutton = null):
	mainscreen.base_token_reward = 3
	
func reserve_passive_30001(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30001(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30001(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("DAILY TOKENS REDUCED TO 3.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("DAILY TOKENS REDUCED TO 3.")

	return desc	



func signal_passive_30002(mainscreen: main = null, mybutton = null):
	mainscreen.week_debt_mult = 1.2
	mainscreen.early_week_debt_mult = 1.2
	if mainscreen.portrait_id == 9:
		mainscreen.early_week_debt_mult = 1.2
		mainscreen.week_debt_mult = 1.5
func disconnect_passive_30002(mainscreen: main = null, mybutton = null):
	mainscreen.week_debt_mult = 1.2
	mainscreen.early_week_debt_mult = 1.2
	
func reserve_passive_30002(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30002(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30002(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS INCREASED.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS INCREASED.")

	return desc	



func signal_passive_30003(mainscreen: main = null, mybutton = null):
	mainscreen.modify_cost_scale = 2
	
func disconnect_passive_30003(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_30003(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30003(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30003(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("COST FOR MOVING AND DISCARDING CARDS IN QUEUE SCALE FASTER.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("COST FOR MOVING AND DISCARDING CARDS IN QUEUE SCALE FASTER.")

	return desc	





func signal_passive_30004(mainscreen: main = null, mybutton = null):
	mainscreen.early_week_debt_mult = 1.3
	mainscreen.week_debt_mult = 1.4
	if mainscreen.portrait_id == 9:
		mainscreen.early_week_debt_mult = 1.5
		mainscreen.week_debt_mult = 1.8
			
func disconnect_passive_30004(mainscreen: main = null, mybutton = null):
	mainscreen.early_week_debt_mult = 1.3
	mainscreen.week_debt_mult = 1.4
	
func reserve_passive_30004(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30004(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30004(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS FURTHER INCREASED.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS FURTHER INCREASED.")

	return desc	






func signal_passive_30005(mainscreen: main = null, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.week_due_debt = 1200
		
func disconnect_passive_30005(mainscreen: main = null, mybutton = null):
	#mainscreen.week_debt_mult = 1.2
	#mainscreen.early_week_debt_mult = 1.2
	pass
	
func reserve_passive_30005(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30005(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30005(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS DECREASED.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS DECREASED.")

	return desc	





func signal_passive_30006(mainscreen: main = null, mybutton = null):
	pass
func disconnect_passive_30006(mainscreen: main = null, mybutton = null):
	pass
	
func reserve_passive_30006(mainscreen: main = null, mybutton = null):
	pass

func passive_item_30006(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30006(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS INCREASED.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEKLY TARGETS INCREASED.")

	return desc	
	







func signal_passive_30007(mainscreen: main = null, mybutton = null):
	mainscreen.victory_day = 30
	mainscreen.day_text_4.text = tr("[right]WEEK: ") + str(mainscreen.today_rework_week) + "/" + str(ceil(mainscreen.victory_day/5))
	mainscreen.day_text_3.text = tr("[right]DAY: ") + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
		
	
func disconnect_passive_30007(mainscreen: main = null, mybutton = null):
	mainscreen.victory_day = 30
	mainscreen.day_text_4.text = tr("[right]WEEK: ") + str(mainscreen.today_rework_week) + "/" + str(ceil(mainscreen.victory_day/5))
	mainscreen.day_text_3.text = tr("[right]DAY: ") + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
	
func reserve_passive_30007(mainscreen: main = null, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30007(mainscreen: main = null, mybutton = null):
	pass
	
	
func setup_desc_30007(mainscreen: main = null, mybutton = null) -> String:
	
	var desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEK 6 IS THE NEW TARGET.")
	
	if mybutton != null:
		desc = tr("[color=aqua][b]UNIQUE[/b][/color]\n\n") + tr("WEEK 6 IS THE NEW TARGET.")

	return desc	

