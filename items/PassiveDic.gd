extends Node

class_name passivedic

#var norm_pool : Array = ["2001","2005","2018"]
var norm_pool : Array = ["2005","2012","2014","2023","2026","2029","2030","2031"]
#var norm_pool : Array = ["2011","2012","2013","2014","2015","2016","2017","2018","2019","2020","2021","2022"]
var rare_pool : Array = ["2001","2011","2006", "2007", "2008","2015","2018","2025","2027", "2028","2033"]
var legendary_pool : Array = ["2002","2009","2019","2020","2032"]


var event_pool : Array = ["10001", "10003","10004","10006","10008","10011","10012","10013","10014","10015"]
#var all_event_pool : Array = ["10001", "10008"]
var all_event_pool : Array = ["10001", "10003","10004","10006","10008","10011","10012","10013","10014","10015"]
var norm_items : Dictionary = {
	"0" : {
		"name" : tr("PAWN"),
		"thumbnail" : load("res://Graphics/UI/advisors/pawn.png"),
		"desc" : "*1.5 LEVERAGE ON SELL",
		"price" : 3,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false
	},
	"1" : {
		"name" : tr("SHAREHOLDER"),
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
		"name" : tr("SQUIRE"),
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
		"desc" : "EVERYTIME A QUEUED CARD IS REMOVED, PRICE +9%",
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
		"start_stack" : 1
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [2,3,4]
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
		"spawn_week" : [3,4]
	},
	
	
	
	"20001" : {
		"name" : tr("THE HAND I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20002" : {
		"name" : tr("THE HAND II"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"20003" : {
		"name" : tr("THE HAND I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort2.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	
	"20004" : {
		"name" : tr("APE I"),
		"thumbnail" : load("res://Graphics/Portraits/TempPort3.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30001" : {
		"name" : tr("DIFFICULTY: HARD"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30002" : {
		"name" : tr("DIFFICULTY: HARD"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
	},
	
	"30003" : {
		"name" : tr("DIFFICULTY: HARD"),
		"thumbnail" : load("res://Graphics/UI/remakeperkicons/difficulty_icon.png"),
		"desc" : "FIRST CARD IN QUEUE TRIGGERS ONCE MORE",
		"price" : 7,
		"sellprice" : 0,
		"TYPE" : "PASSIVE",
		"char_skill" : false,
		"start_stack" : 0,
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
	mainscreen.format_new_log(tr("TRIGGERED '+5%'!"))
	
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
	
	
	


func can_be_spawned_2001(mainscreen:main) -> bool:
	return true

func signal_passive_2001(mainscreen:main, mybutton = null):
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
	
func disconnect_passive_2001(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult -= mybutton.stack/100
	
	var n = 0

	#for x in mainscreen.queued_skills.get_child_count():
	var target = mainscreen.queued_skills.get_child(n)
	
	if target is MySkillButton:
		target.setup_button()

	n += 1
	
	
	mainscreen.disconnect("removed_card" , mybutton.reserve_passive)
	mainscreen.disconnect("removed_card" , mybutton.alt_trigger_passive)
	#mainscreen.disconnect("hand_fully_drawn" , mybutton.trigger_passive)


func reserve_passive_2001(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		#if mainscreen.current_queue_skill != null:
		#mybutton.queued_trigger = true
		if mainscreen.current_queue_skill != null:
			for x in mybutton.perk_count:
				#print("%%%%%%%%%%%% ", x)
				mainscreen.queued_passive_list += [mybutton]
				
				mainscreen.queued_passive_tick += 1


func alt_trigger_2001(mainscreen:main, mybutton = null):
	if mainscreen.current_queue_skill == null and mainscreen.queued_passive_tick == 0:
		for x in mybutton.perk_count:
#			await get_tree().create_timer(1.067/4)
			mybutton.stack += 1
			mainscreen.card_modif_mult += 0.01
			mybutton.queued_visual_trigger += 1
#			mybutton.animation_player.stop()
#			mybutton.animation_player.play("bounce")
			
	

func passive_item_2001(mainscreen:main, mybutton = null):
	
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

	mainscreen.format_new_log(tr("TRIGGERED 'RECYCLER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2001(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nALL CARD'S PRICE MODIFYING EFFECTS ARE BOOSTED BY +0.00X.\n\nEVERYTIME A CARD IS DELETED IN QUEUE, BOOST PERMANENTLY INCREASED BY +0.01X")
	
	if mybutton is MyPassiveButton:
		var replacetext = str((mybutton.stack)/100)
		if replacetext.length() == 1:
			replacetext += "."
		
		while replacetext.length() < 4:
			replacetext += "0"
		
		desc = desc.replace("0.00", replacetext)
		
		
		
	return mainscreen.format_text(desc)
		
	
	
func can_be_spawned_2002(mainscreen:main) -> bool:
	return true
	
func signal_passive_2002(mainscreen:main, mybutton = null):
	mainscreen.connect("first_card_finished_trigger" , mybutton.reserve_passive)

func disconnect_passive_2002(mainscreen:main, mybutton = null):
	mainscreen.disconnect("first_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_2002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2002(mainscreen:main, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 2
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2002(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nFIRST CARD IN QUEUE GETS +2 TRIGGERS")
	
	return mainscreen.format_text(desc)
		
	
	
func can_be_spawned_2003(mainscreen:main) -> bool:
	return true
	
func signal_passive_2003(mainscreen:main, mybutton = null):
	mainscreen.connect("drop_over_10p" , mybutton.reserve_passive)

func disconnect_passive_2003(mainscreen:main, mybutton = null):
	mainscreen.disconnect("drop_over_10p" , mybutton.reserve_passive)


func reserve_passive_2003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2003(mainscreen:main, mybutton = null):
	
	mainscreen.new_stock.base_volatility = 0.07
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	mainscreen.format_new_log(tr("TRIGGERED 'REBOUND'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2003(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("IF PRICE DROPS -10% OR MORE IN A SINGLE TICK, +7% PRICE")
	
	return mainscreen.format_text(desc)
		
		

func can_be_spawned_2004(mainscreen:main) -> bool:
	return true
	
func signal_passive_2004(mainscreen:main, mybutton = null):
	mainscreen.connect("retriggered_3_times" , mybutton.reserve_passive)

func disconnect_passive_2004(mainscreen:main, mybutton = null):
	mainscreen.disconnect("retriggered_3_times" , mybutton.reserve_passive)


func reserve_passive_2004(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2004(mainscreen:main, mybutton = null):
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.05)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 0.05
		
	mainscreen.format_new_log(tr("TRIGGERED 'ON THE ROLL'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2004(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("IF A SINGLE CARD TRIGGERED 3 TIMES IN THE SAME DAY, +5% MARKET VALUE")
	
	return mainscreen.format_text(desc)
		
		



func can_be_spawned_2005(mainscreen:main) -> bool:
	return mainscreen.id_pool.has(3)
	
func signal_passive_2005(mainscreen:main, mybutton = null):
	mainscreen.connect("bird_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2005(mainscreen:main, mybutton = null):
	mainscreen.disconnect("bird_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2005(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false :
		for x in mybutton.perk_count:
			if randi_range(1,3) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2005(mainscreen:main, mybutton = null):
	
	mainscreen.tokens += 1
	mainscreen.format_new_log(tr("TRIGGERED 'CROWLIKE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2005(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("1 IN 3 CHANCE TO GAIN A TOKEN WHEN A BIRD CARD TRIGGERS.")
	
	return mainscreen.format_text(desc)	
	
	
func can_be_spawned_2006(mainscreen:main) -> bool:
	if mainscreen.id_pool.has(0) and mainscreen.id_pool.has(1):
		return true
	else:
		return false
		
func signal_passive_2006(mainscreen:main, mybutton = null):
	mainscreen.connect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.connect("bear_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2006(mainscreen:main, mybutton = null):
	mainscreen.disconnect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("bear_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2006(mainscreen:main, mybutton = null):

	
	if mybutton.temp_disabled == false:# and (mainscreen.full_deck.size() - disabled) >= 10:
		for x in mybutton.perk_count:
			if randi_range(1,5) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2006(mainscreen:main, mybutton = null):
	
	var target = mainscreen.current_queue_skill
	
	if target.remove_queued == false:
		mainscreen.full_deck.erase(str(target.mydictkey))
		target.remove_queued = true
		mainscreen.removed_card.emit()
	
	mainscreen.format_new_log(tr("TRIGGERED 'POACHER'!"))
	mybutton.queued_trigger = false
	
	
func setup_desc_2006(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\n1 IN 5 CHANCE FOR BULL AND BEAR TYPE CARDS TO BE DELETED UPON TRIGGERING.")
	
	return mainscreen.format_text(desc)	
	
	
func can_be_spawned_2007(mainscreen:main) -> bool:
	return true
	
func signal_passive_2007(mainscreen:main, mybutton = null):
	mainscreen.connect("rise_over_5p" , mybutton.reserve_passive)

func disconnect_passive_2007(mainscreen:main, mybutton = null):
	mainscreen.disconnect("rise_over_5p" , mybutton.reserve_passive)


func reserve_passive_2007(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mainscreen.share_stack >= 1:
		for x in mybutton.perk_count:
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
	
	
	mainscreen.format_new_log(tr("TRIGGERED 'FOMO'!"))
	mybutton.queued_trigger = false
	
	
func setup_desc_2007(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nIF PRICE RISES +5% OR MORE IN A SINGLE TICK, BUY +1 SHARE, EVEN IF BALANCE IS INSUFFICIENT\n(ONLY TRIGGERS WHEN HOLDING AT LEAST 1 SHARE)")
	
	return mainscreen.format_text(desc)	
	
			
	
func can_be_spawned_2008(mainscreen:main) -> bool:
	return true
	
func signal_passive_2008(mainscreen:main, mybutton = null):
	mainscreen.negative_buy_limit += 1000

func disconnect_passive_2008(mainscreen:main, mybutton = null):
	mainscreen.negative_buy_limit -= 1000


func reserve_passive_2008(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2008(mainscreen:main, mybutton = null):
	
	mainscreen.format_new_log(tr("TRIGGERED 'RISK TAKER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2008(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nBALANCE CAN GO EXTRA \n-$1000 WHEN BUYING SHARES")
	
	return mainscreen.format_text(desc)
		
	
	
func can_be_spawned_2009(mainscreen:main) -> bool:
	if mainscreen.all_passive_indexes.size() > 0:
		return true
	else:
		return false
		
		
func signal_passive_2009(mainscreen:main, mybutton = null):
	mainscreen.connect("retriggered_5_times" , mybutton.reserve_passive)

func disconnect_passive_2009(mainscreen:main, mybutton = null):
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)


func reserve_passive_2009(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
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
	
	for x in 2:
		mainscreen.add_new_passive_button(target, true)
			

	mainscreen.format_new_log(tr("TRIGGERED 'ONE TRICK PONY'!"))
	mybutton.queued_trigger = false
	
	
	mainscreen.disconnect("retriggered_5_times" , mybutton.reserve_passive)
	
	if mybutton.perk_count > 1:
		mybutton.perk_count -= 1
	else:
		mybutton.to_be_deleted = true
	
func setup_desc_2009(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nIF A CARD TRIGGERS MORE THAN 5 TIMES IN A SINGLE DAY, REMOVE THIS PERK AND ADD TWO STACKS TO ANOTHER RANDOM PERK.")
	
	return mainscreen.format_text(desc)	
		
	
	
	
	
func can_be_spawned_2010(mainscreen:main) -> bool:
	return true
	
	
func signal_passive_2010(mainscreen:main, mybutton = null):
	mainscreen.connect("price_dropped" , mybutton.reserve_passive)

func disconnect_passive_2010(mainscreen:main, mybutton = null):
	mainscreen.disconnect("price_dropped" , mybutton.reserve_passive)


func reserve_passive_2010(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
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
		if mybutton.perk_count > 1:
			mybutton.perk_count -= 1
		else:
			mybutton.to_be_deleted = true
		mainscreen.format_new_log(tr("TRIGGERED 'CONTRARIAN'!"))
		
		
	mybutton.queued_trigger = false
	
	
	
	
func setup_desc_2010(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nGAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)")
	
	if mybutton is MyPassiveButton:
		

		desc = tr("RARE\n\nGAIN A STACK EVERY TIME THE PRICE FALLS.\n\nUPON REACHING 50 STACKS, DOUBLE THE AMOUNT OF OWNED TOKENS AND DELETE THIS PERK.\n(MAX +50)\n\n(CURRENT STACK IS xxx)")
		
		desc = desc.replace("xxx", str(mybutton.stack))
		
	return mainscreen.format_text(desc)	
	



func can_be_spawned_2011(mainscreen:main) -> bool:
	if mainscreen.min_cards_for_combo > 2:
		return true
	else:
		return false
		
func signal_passive_2011(mainscreen:main, mybutton = null):
	mainscreen.min_cards_for_combo -= 1

func disconnect_passive_2011(mainscreen:main, mybutton = null):
	mainscreen.min_cards_for_combo += 1


func reserve_passive_2011(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2011(mainscreen:main, mybutton = null):
	
	mainscreen.format_new_log(tr("TRIGGERED 'EFFICIENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2011(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nREQUIRED CARD COUNT TO TRIGGER COMBOS -1\n(MINIMUM: 2)")
	
	return mainscreen.format_text(desc)
		
	


func can_be_spawned_2012(mainscreen:main) -> bool:
	return true
	
func signal_passive_2012(mainscreen:main, mybutton = null):
	mainscreen.connect("moved_card" , mybutton.trigger_passive)
	mainscreen.connect("skill_play_finished" , mybutton.alt_trigger_passive)
	
func disconnect_passive_2012(mainscreen:main, mybutton = null):
	mainscreen.disconnect("moved_card" , mybutton.trigger_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.alt_trigger_passive)

func reserve_passive_2012(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func alt_trigger_2012(mainscreen:main, mybutton : MyPassiveButton):
	if mainscreen.is_ending_skills == true:
		mainscreen.card_modif_mult -= mybutton.stack/50
		
		mybutton.stack = 0

func passive_item_2012(mainscreen:main, mybutton = null):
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
	
		
		
	mainscreen.format_new_log(tr("TRIGGERED 'STRATEGIST'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2012(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("EVERY TIME YOU MOVE A CARD EACH DAY, ALL CARDS TEMPORARILY GAIN +0.02X BOOST TO THEIR PRICE MODIFYING EFFECTS.")
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			
			desc += tr("\n\nCURRENTLY +XXX")
			var changep = str(mybutton.stack/50)
			if changep.length() == 1:
				changep += "."
				
			while changep.length() < 4:
				changep += "0"
				
			desc = desc.replace("XXX", changep + "X")
		
		
		
	return mainscreen.format_text(desc)
		
	
	

func can_be_spawned_2013(mainscreen:main) -> bool:
	return true
	
func signal_passive_2013(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished_pre_sell" , mybutton.trigger_passive)
	
func disconnect_passive_2013(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished_pre_sell" , mybutton.trigger_passive)
	
		
func passive_item_2013(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	for x in mybutton.perk_count:
		if mainscreen.gain_percent < 0:
			mainscreen.tokens += 20
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2013(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+20 TOKENS IF YOU LOSE MONEY IN TRADE")
	
	if mybutton != null:
		desc = tr("+20 TOKENS IF YOU LOSE MONEY IN TRADE")
	
	return mainscreen.format_text(desc)
		
	

func can_be_spawned_2014(mainscreen:main) -> bool:
	if SaveNum.current_char == 2:
		return false
	else:
		return true
	
func signal_passive_2014(mainscreen:main, mybutton = null):
	mainscreen.skip_reward += 5
	#mainscreen.trade_reward -= 5
	
func disconnect_passive_2014(mainscreen:main, mybutton = null):
	mainscreen.skip_reward -= 5
	#mainscreen.trade_reward += 5


func reserve_passive_2014(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		
	

func passive_item_2014(mainscreen:main, mybutton = null):
	

	#mainscreen.queued_tick += 1

	mainscreen.format_new_log(tr("TRIGGERED 'ANTIWORK'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2014(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("SKIPPING GRANTS YOU EXTRA +5 TOKENS.")
	
	return mainscreen.format_text(desc)
		


func can_be_spawned_2015(mainscreen:main) -> bool:
	if mainscreen.id_pool.has(4):
		return true
	else:
		return false
	
func signal_passive_2015(mainscreen:main, mybutton = null):
	mainscreen.connect("investor_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2015(mainscreen:main, mybutton = null):
	mainscreen.disconnect("investor_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2015(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			if randi_range(1,5) == 1:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
		

func passive_item_2015(mainscreen:main, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#
	
	var pillid = PillsDic.norm_item_pool.pick_random()
	
	mainscreen.add_new_pill(int(pillid))
	
	mainscreen.cash_perk_sfx.play()
	mainscreen.format_new_log(tr("TRIGGERED 'SOCIAL BUTTERFLY'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2015(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nINVESTOR CARDS HAVE 1 IN 5 CHANCE TO GIVE A RANDOM PILL ON TRIGGER.\n\n(MUST HAVE EMPTY PILL SLOT.)")
	
	return mainscreen.format_text(desc)
		
		
func can_be_spawned_2016(mainscreen:main) -> bool:
	return true
	
func signal_passive_2016(mainscreen:main, mybutton = null):
	mainscreen.connect("final_card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2016(mainscreen:main, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)


func reserve_passive_2016(mainscreen:main, mybutton = null):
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
	

func passive_item_2016(mainscreen:main, mybutton = null):
	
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
		
	mainscreen.format_new_log(tr("TRIGGERED 'TOGETHER STRONG'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2016(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nIF ALL QUEUED CARDS ARE MONKEYS WHEN MARKET CLOSES, DELETE 5 RANDOM MONKEYS IN QUEUE AND GAIN +100% MARKET VALUE.")
	
	return mainscreen.format_text(desc)
		
	

func can_be_spawned_2017(mainscreen:main) -> bool:
	return true
	
func signal_passive_2017(mainscreen:main, mybutton = null):
	mainscreen.connect("card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2017(mainscreen:main, mybutton = null):
	mainscreen.disconnect("card_triggered" , mybutton.reserve_passive)


func reserve_passive_2017(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		if mainscreen.current_price < 10:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2017(mainscreen:main, mybutton = null):
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.03)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 0.03
		
	#mainscreen.queued_tick += 1

	mainscreen.format_new_log(tr("TRIGGERED 'BOTTOM FISHER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2017(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nIF PRICE IS UNDER $10, +3% MARKET VALUE EVERYTIME ANY CARD TRIGGERS.")
	
	return mainscreen.format_text(desc)
		
	
func can_be_spawned_2018(mainscreen:main) -> bool:
	if mainscreen.id_pool.has(0) and mainscreen.id_pool.has(1):
		return true
	else:
		return false

func signal_passive_2018(mainscreen:main, mybutton = null):
	mainscreen.connect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.connect("bear_type_triggered" , mybutton.reserve_passive)
	
	mainscreen.connect("skill_play_finished" , mybutton.alt_trigger_passive)
	
func disconnect_passive_2018(mainscreen:main, mybutton = null):
	mainscreen.disconnect("bull_type_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("bear_type_triggered" , mybutton.reserve_passive)
	
	mainscreen.disconnect("skill_play_finished" , mybutton.alt_trigger_passive)

func reserve_passive_2018(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mainscreen.current_queue_skill.remove_queued == false and mainscreen.current_queue_skill.long_deactivate == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
				
			mainscreen.queued_passive_tick += 1
			mybutton.applied_nodes += [mainscreen.current_queue_skill]


func alt_trigger_2018(mainscreen:main, mybutton : MyPassiveButton):
	if mainscreen.is_ending_skills == true:
		mainscreen.card_modif_mult -= mybutton.stack/100
		
		mybutton.stack = 0

func passive_item_2018(mainscreen:main, mybutton = null):
	

	mybutton.stack += 1
	mainscreen.card_modif_mult += 0.01
		
		
	#mainscreen.queued_tick += 1

	mainscreen.format_new_log(tr("TRIGGERED 'FEEDER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2018(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nEVERY TIME A BULL OR A BEAR TYPE CARD TRIGGERS EACH DAY, ALL CARD'S PRICE MODIFYING EFFECTS ARE TEMPORARILY BOOSTED BY +0.01X.")
	
	return mainscreen.format_text(desc)
		
	


func can_be_spawned_2019(mainscreen:main) -> bool:
#	if mainscreen.id_pool.has(8):
#		return true
#	else:
#		return false
#
	return mainscreen.id_pool.has(8)
func signal_passive_2019(mainscreen:main, mybutton = null):
	mainscreen.connect("monkey_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2019(mainscreen:main, mybutton = null):
	mainscreen.disconnect("monkey_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2019(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:

		
		if mybutton.applied_nodes.size() < 1 :
			for x in mybutton.perk_count:
				mybutton.applied_nodes += [mainscreen.current_queue_skill]


				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1


func passive_item_2019(mainscreen:main, mybutton = null):
	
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

	mainscreen.format_new_log(tr("TRIGGERED 'GORILLA MARKETING'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2019(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nDELETE THE FIRST MONKEY CARD TRIGGERED EACH DAY.\n\nALL OTHER MONKEYS IN QUEUE RECEIVE A TEMPORARY 2X BOOST TO THEIR EFFECTS.")
	
	return mainscreen.format_text(desc)
		


func can_be_spawned_2020(mainscreen:main) -> bool:
	if SaveNum.current_char == 2:
		return false
	else:
		return true
	


func signal_passive_2020(mainscreen:main, mybutton = null):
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
		
func disconnect_passive_2020(mainscreen:main, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)
	#mainscreen.disconnect("trade_phase_start" , mybutton.reserve_passive)
	mainscreen.base_skill_repeat_count -= 1
	mainscreen.trade_reward += 10

func reserve_passive_2020(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1


func passive_item_2020(mainscreen:main, mybutton = null):
	
	mainscreen.tokens -= 10
	
	mainscreen.format_new_log(tr("TRIGGERED 'PAY TO WORK'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2020(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nALL CARDS GAIN +1 TRIGGER COUNT.\n\nTRADING COSTS +10 TOKENS. IF HOLDING LESS THEN 10 TOKENS, TRADING WILL NOT BE ALLOWED.")
	
	return mainscreen.format_text(desc)
		
	
func can_be_spawned_2021(mainscreen:main) -> bool:
	return true

func signal_passive_2021(mainscreen:main, mybutton = null):
	mainscreen.connect("final_card_triggered" , mybutton.reserve_passive)

func disconnect_passive_2021(mainscreen:main, mybutton = null):
	mainscreen.disconnect("final_card_triggered" , mybutton.reserve_passive)


func reserve_passive_2021(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_price < 100.0/mybutton.stack:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1


func passive_item_2021(mainscreen:main, mybutton = null):
	
	if mainscreen.share_stack < 0:
		mainscreen.asset_modifier += -(mainscreen.share_stack * 10)
	else:
		mainscreen.asset_modifier += mainscreen.share_stack * 10
		
	mybutton.stack *= 10
	
	if mainscreen.current_price < 0.001:
		mybutton.to_be_deleted = true
		
	mainscreen.format_new_log(tr("TRIGGERED 'OPTIONEER'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2021(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n+1000% MARKET VALUE IF PRICE IS UNDER $10 AT MARKET CLOSE.\n\nTHE THRESHOLD IS DIVIDED BY 10 AFTER THIS PERK TRIGGERS.\nDELETES ITSELF IF PRICE IS UNDER $0.001.")
	
	if mybutton is MyPassiveButton:
		desc = tr("RARE\n\n+1000% MARKET VALUE IF PRICE IS UNDER $xxx AT MARKET CLOSE.\n\nTHE THRESHOLD IS DIVIDED BY 10 AFTER THIS PERK TRIGGERS.\n(DELETES ITSELF IF PRICE IS UNDER $0.001.)")
		desc = desc.replace("xxx", str(100.0/mybutton.stack))
		
	return mainscreen.format_text(desc)
		
func can_be_spawned_2022(mainscreen:main) -> bool:
	return true
	
func signal_passive_2022(mainscreen:main, mybutton = null):
	mainscreen.connect("trap_type_triggered" , mybutton.reserve_passive)

func disconnect_passive_2022(mainscreen:main, mybutton = null):
	mainscreen.disconnect("trap_type_triggered" , mybutton.reserve_passive)


func reserve_passive_2022(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1


func passive_item_2022(mainscreen:main, mybutton = null):
	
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
		
	mainscreen.format_new_log(tr("TRIGGERED 'SCHEMER'!"))
	
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2022(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\n+1% MARKET VALUE EVERYTIME A TRAP CARD TRIGGERS.\nTHIS EFFECT INCREASES BY +1% ON EVERY TRIGGER.\n\n1 IN 3 CHANCE FOR TRAP CARDS TO BE DELETED AFTER TRIGGERING.")
	
	if mybutton is MyPassiveButton:
		desc = tr("RARE\n\n+xxx% TOTAL ASSET EVERYTIME A TRAP CARD TRIGGERS.\nTHIS EFFECT INCREASES BY +1% ON EVERY TRIGGER.\n\n1 IN 3 CHANCE FOR TRAP CARDS TO BE DELETED AFTER TRIGGERING.")
		desc = desc.replace("xxx", str(mybutton.stack))
		
	return mainscreen.format_text(desc)
			

func can_be_spawned_2023(mainscreen:main) -> bool:
	return true
	
func signal_passive_2023(mainscreen:main, mybutton = null):
	mainscreen.connect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.connect("last_card_finished_trigger" , mybutton.reserve_passive)
	
func disconnect_passive_2023(mainscreen:main, mybutton = null):
	mainscreen.disconnect("sec_last_card_finished_trigger" , mybutton.reserve_passive)
	mainscreen.disconnect("last_card_finished_trigger" , mybutton.reserve_passive)


func reserve_passive_2023(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
			

func passive_item_2023(mainscreen:main, mybutton = null):
	
	mainscreen.current_queue_skill.remaining_repeat_count += 1
	mybutton.applied_nodes += [mainscreen.current_queue_skill]
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2023(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("LAST TWO CARDS IN QUEUE GETS +1 TRIGGER COUNT")
	
	return mainscreen.format_text(desc)
		




func can_be_spawned_2024(mainscreen:main) -> bool:
	return true

	
func signal_passive_2024(mainscreen:main, mybutton = null):
	mainscreen.pill_sell_price += 1
	
func disconnect_passive_2024(mainscreen:main, mybutton = null):
	mainscreen.pill_sell_price -= 1


func reserve_passive_2024(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2024(mainscreen:main, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	mainscreen.format_new_log(tr("TRIGGERED 'DEALER'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2024(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("GAIN +1 TOKEN WHEN YOU SELL PILLS.")
	
	return mainscreen.format_text(desc)





func can_be_spawned_2025(mainscreen:main) -> bool:
	return true


func signal_passive_2025(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)

func disconnect_passive_2025(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)

func reserve_passive_2025(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
	

func passive_item_2025(mainscreen:main, mybutton = null):
	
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
			mainscreen.add_new_pill(int(vv))
			target.animation_player.play("Shake")
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2025(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nGAIN A RANDOM PILL AT THE START OF THE DAY, IF THERE IS A REMAINING SLOT.")
	
	return mainscreen.format_text(desc)	
	




func can_be_spawned_2026(mainscreen:main) -> bool:
	return true

	
func signal_passive_2026(mainscreen:main, mybutton = null):
	if mainscreen.on_load == false:
		mainscreen.max_pill += 1
	
func disconnect_passive_2026(mainscreen:main, mybutton = null):
	mainscreen.max_pill -= 1


func reserve_passive_2026(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2026(mainscreen:main, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	mainscreen.format_new_log(tr("TRIGGERED 'PHARMACIST'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2026(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("GAIN +1 MAX PILL SLOT")
	
	return mainscreen.format_text(desc)




func can_be_spawned_2027(mainscreen:main) -> bool:
	return true

func signal_passive_2027(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult += mybutton.stack/100

	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1
	
	mainscreen.connect("pill_used" , mybutton.trigger_passive)
	
	#mainscreen.connect("hand_fully_drawn" , mybutton.trigger_passive)
	
func disconnect_passive_2027(mainscreen:main, mybutton = null):
	#mainscreen.card_modif_mult -= mybutton.stack/100
	
	var n = 0

	for x in mainscreen.queued_skills.get_child_count():
		var target = mainscreen.queued_skills.get_child(n)
		if target is MySkillButton:
			target.setup_button()

		n += 1
	
	
	mainscreen.disconnect("pill_used" , mybutton.trigger_passive)
	#mainscreen.disconnect("hand_fully_drawn" , mybutton.trigger_passive)


func reserve_passive_2027(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		if mainscreen.current_queue_skill != null:
		#mybutton.queued_trigger = true
		
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2027(mainscreen:main, mybutton = null):
	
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
		mybutton.stack += 1
		mainscreen.card_modif_mult += 0.01
		mybutton.queued_visual_trigger += 1
#		mybutton.animation_player.stop()
#		mybutton.animation_player.play("bounce")
#
#		await get_tree().create_timer(1.067/4)
		
#	mainscreen.card_modif_mult += mybutton.stack/100
	
	#mainscreen.queued_tick += 1

	mainscreen.format_new_log(tr("TRIGGERED 'OVERDOSE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2027(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nALL CARD'S PRICE MODIFYING EFFECTS ARE BOOSTED BY +0.00X.\n\nEVERYTIME A PILL IS USED, BOOST PERMANENTLY INCREASED BY +0.01X")
	
	if mybutton is MyPassiveButton:
		var replacetext = str((mybutton.stack)/100)
		if replacetext.length() == 1:
			replacetext += "."
		
		while replacetext.length() < 4:
			replacetext += "0"
		
		desc = desc.replace("0.00", replacetext)
		
		
		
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








func can_be_spawned_2028(mainscreen:main) -> bool:
	return true

	
func signal_passive_2028(mainscreen:main, mybutton = null):
	
	if mainscreen.on_load == false:
		mainscreen.skill_slot += 1
		
		if mainscreen.queued_skills.get_child(0).myindex != null:
			mainscreen.add_new_skill_button("NULL", false)
			mainscreen.queued_tick += 1
	
func disconnect_passive_2028(mainscreen:main, mybutton = null):
	mainscreen.skill_slot -= 1


func reserve_passive_2028(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2028(mainscreen:main, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	mainscreen.format_new_log(tr("TRIGGERED 'INTELLIGENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2028(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\n+1 CARD QUEUE SLOT")
	
	return mainscreen.format_text(desc)






func can_be_spawned_2029(mainscreen:main) -> bool:
	return true
	
func signal_passive_2029(mainscreen:main, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)

func disconnect_passive_2029(mainscreen:main, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)


func reserve_passive_2029(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		#mybutton.queued_trigger = true
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			
			mainscreen.queued_passive_tick += 1
	

func passive_item_2029(mainscreen:main, mybutton = null):
	
	#mainscreen.queued_tick += 1
	mainscreen.tokens += 3
	mainscreen.format_new_log(tr("TRIGGERED 'CONSISTENT'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2029(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("EVERYTIME A COMBO IS TRIGGERED, +3 TOKENS.")
	
	return mainscreen.format_text(desc)
		





func can_be_spawned_2030(mainscreen:main) -> bool:
	if SaveNum.current_char == 2:
		return false
	else:
		return true
	
func signal_passive_2030(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_last_card_trigger" , mybutton.reserve_passive)

func disconnect_passive_2030(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_last_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2030(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		if mainscreen.share_stack == 0:
			for x in mybutton.perk_count:
				mainscreen.queued_passive_list += [mybutton]
				mainscreen.queued_passive_tick += 1
			

func passive_item_2030(mainscreen:main, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -0.05
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	mainscreen.format_new_log(tr("TRIGGERED 'NOT MY BUSINESS'!"))

	mybutton.queued_trigger = false
	
	
func setup_desc_2030(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("IF YOU OWN NO SHARES, -5% PRICE EVERY TIME THE LAST CARD IN QUEUE TRIGGERS.")
	
	return mainscreen.format_text(desc)





func can_be_spawned_2031(mainscreen:main) -> bool:
	return true

	
func signal_passive_2031(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult += 0.05
	
func disconnect_passive_2031(mainscreen:main, mybutton = null):
	mainscreen.card_modif_mult -= 0.05


func reserve_passive_2031(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
		

func passive_item_2031(mainscreen:main, mybutton = null):
	
#	if mainscreen.share_stack < 0:
#		mainscreen.asset_modifier += -(mainscreen.share_stack * 0.02)
#	else:
#		mainscreen.asset_modifier += mainscreen.share_stack * 0.02
#

	
	mainscreen.format_new_log(tr("TRIGGERED 'ACCELERATE'!"))
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2031(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("ALL CARD'S PRICE MODIFYING EFFECTS ARE BOOSTED BY +0.05X")
	
	return mainscreen.format_text(desc)




	
func can_be_spawned_2032(mainscreen:main) -> bool:
	return true
	
func signal_passive_2032(mainscreen:main, mybutton = null):
	mainscreen.connect("pre_first_card_trigger" , mybutton.reserve_passive)

func disconnect_passive_2032(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_first_card_trigger" , mybutton.reserve_passive)


func reserve_passive_2032(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false:
		for x in mybutton.perk_count:
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2032(mainscreen:main, mybutton = null):
	var fintarget = mainscreen.queued_skills.get_child(0)
			
	var random_new_key = str(randi_range(1,100000))

	while mainscreen.full_deck.has(random_new_key) == true:
		random_new_key = str(randi_range(1,100000))


	var start_stack = ItemDic.norm_items[str(fintarget.myindex)]["start_stack"]
	
	mainscreen.full_deck[random_new_key] = {
		"index": int(fintarget.myindex),
		"stack": fintarget.stack,
		"tags": {},
		"level": fintarget.level
		
	}
	
	mainscreen.current_trash_deck[random_new_key] = {
		"index": int(fintarget.myindex),
		"stack": fintarget.stack,
		"tags": {},
		"level": fintarget.level
	}
	
	
	mainscreen.format_new_log(tr("TRIGGERED 'COPYCAT'!"))
	
		
	mybutton.queued_trigger = false
	
	
func setup_desc_2032(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("RARE\n\nEVERY TIME THE FIRST CARD IN QUEUE IS TRIGGERED, ADD A COPY OF IT TO THE DECK.")
	
	return mainscreen.format_text(desc)
		
	


func can_be_spawned_2033(mainscreen:main) -> bool:
	return mainscreen.id_pool.has(4)
	
func signal_passive_2033(mainscreen:main, mybutton = null):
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
	
func disconnect_passive_2033(mainscreen:main, mybutton = null):
	mainscreen.disconnect("pre_card_the_police_trigger" , mybutton.reserve_passive)


func reserve_passive_2033(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		
		for x in mybutton.perk_count:
			
			mainscreen.queued_passive_list += [mybutton]
			mainscreen.queued_passive_tick += 1
		

func passive_item_2033(mainscreen:main, mybutton = null):
	
	mainscreen.new_stock.base_volatility = -mybutton.stack/100
	
	mainscreen.new_stock.check_data(1, 9)
	#mainscreen.queued_tick += 1
	
	mainscreen.new_day()
	
	
	mybutton.stack += 3
	
	mainscreen.format_new_log(tr("TRIGGERED 'CORRUPTED'!"))
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_2033(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNCOMMON\n\nADD 'THE POLICE' CARD TO THE DECK.\n\nWHEN 'THE POLICE' CARD TRIGGERS, -xxx% PRICE, AND PERMANENTLY INCREASE THIS PERK'S EFFECT BY -3%.")
	
	
	
	if mybutton != null:
		if mybutton is MyPassiveButton:
			desc = desc.replace("xxx", str(mybutton.stack))
		else:
			desc = desc.replace("xxx", "3")
	else:
		desc = desc.replace("xxx", "3")
		
	return mainscreen.format_text(desc)
		




func can_spawn_event(mainscreen:main, myindex:int):
	
	var alt_cond = true
	
	if myindex == 10001:
		if SaveNum.current_char == 2:
			alt_cond = false
	
	
	if alt_cond == false:
		return false
	else:
		return true


func signal_passive_10001(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	mainscreen.short_sell_is += 1
	mainscreen.short_reward = 0
	mainscreen.short_sell_lev += 1
	
func disconnect_passive_10001(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.short_sell_is -= 1
	
	mainscreen.short_sell_lev -= 1
		
func passive_item_10001(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10001(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("CANNOT SKIP THIS WEEK.\n\nINSTEAD, YOU GET THE OPTION TO SHORT SELL.\n\n(EFFECT REMOVED IN xxx DAYS)")
		
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)
		
	



	
func signal_passive_10002(mainscreen:main, mybutton = null):
	mainscreen.connect("combo_triggered" , mybutton.reserve_passive)
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10002(mainscreen:main, mybutton = null):
	mainscreen.disconnect("combo_triggered" , mybutton.reserve_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10002(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
		
	else:
		if mainscreen.tokens >= 5:
			mainscreen.tokens -= 5
		else:
			mainscreen.tokens = 0
			
		mainscreen.format_new_log(tr("TRIGGERED 'UNUSUAL ACTIVITY'!"))
		mybutton.applied_nodes += [mainscreen.current_queue_skill]



	mybutton.queued_trigger = false
	
	
func setup_desc_10002(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("-5 TOKENS EVERYTIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("-5 TOKENS EVERYTIME A COMBO IS TRIGGERED\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)	
	




func signal_passive_10003(mainscreen:main, mybutton = null):
	mainscreen.connect("new_day_signal" , mybutton.trigger_passive)
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10003(mainscreen:main, mybutton = null):
	mainscreen.disconnect("new_day_signal" , mybutton.trigger_passive)
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)

func reserve_passive_10003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10003(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	else:
		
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
			
		


	mybutton.queued_trigger = false
	
	
func setup_desc_10003(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("3 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("3 NULL CARDS WILL BE ADDED TO THE DECK ON DAY START.\n\nNULL CARDS HAVE NO EFFECT, AND WILL BE DELETED UPON TRIGGERING\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)	
	




func signal_passive_10004(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.base_token_reward += 5
	
	var debt_days : Dictionary = {
	"0" : 1600,
	"5" : 2600,
	"10" : 4000,
	"15" : 8000,
	"20" : 20000,
	"25" : 60000,
	"30" : 200000,
	"36" : 800000,
	"41" : 5000000,
	"46" : 50000000,
	"51" : 100000000,
	"56" : 8000,
	"61" : 8000,
	"66" : 8000,
	"71" : 8000,
	"76" : 8000,
	"81" : 8000,
	"86" : 8000,
	"91" : 8000,
	"96" : 8000,
	"101" : 999999999,
	"106" : 9999999999,
}
	var targ = mainscreen.today_rework_day
	
	while targ%5 != 0:
		targ -= 1
	
	if debt_days[str(targ)] == mainscreen.week_due_debt * mainscreen.week_debt_mult:
		mainscreen.week_due_debt *= 1.4
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
func disconnect_passive_10004(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.base_token_reward -= 5
	#mainscreen.week_due_debt *= 1.4

func reserve_passive_10004(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10004(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true	
		

	mybutton.queued_trigger = false
	
	
func setup_desc_10004(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("+5 DAILY TOKENS. WEEKLY TARGET INCREASED.\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("+5 DAILY TOKENS. WEEKLY TARGET INCREASED.\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)	
	






func signal_passive_10005(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	

	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	if mainscreen.min_cards_for_combo >= 1:
		mainscreen.min_cards_for_combo -= 1
	
func disconnect_passive_10005(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
	mainscreen.min_cards_for_combo += 1
		
func passive_item_10005(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
func setup_desc_10005(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("CARDS NEEDED FOR COMBO -1\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)
		
	




func signal_passive_10006(mainscreen:main, mybutton = null):
	mainscreen.base_token_reward += 3
	mybutton.alt_stack = mainscreen.max_token_interest
	mainscreen.max_token_interest = 0
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10006(mainscreen:main, mybutton = null):
	mainscreen.base_token_reward -= 3
	mainscreen.max_token_interest = mybutton.alt_stack
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	
func reserve_passive_10006(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10006(mainscreen:main, mybutton = null):
	
	#mainscreen.format_new_log("TRIGGERED 'CONTRARIAN'!")
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	
	
	mybutton.queued_trigger = false
	
	
	
	
func setup_desc_10006(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("GAIN +3 EXTRA TOKENS AT THE END OF THE DAY, BUT RECIEVE NO INTEREST.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("GAIN +3 EXTRA TOKENS AT THE END OF THE DAY, BUT RECIEVE NO INTEREST.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)
		
	
	


func signal_passive_10008(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("current_queue_skill_set" , mybutton.trigger_passive)
	mainscreen.pickers_enabled += 1
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	
func disconnect_passive_10008(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("current_queue_skill_set" , mybutton.trigger_passive)
	mainscreen.pickers_enabled = 0
	
	
	
func reserve_passive_10008(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10008(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	else:
		
		var n = 0
		#n = 0~4
		while n < 5:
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
	
	
	
func setup_desc_10008(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("FIRST FIVE CARDS IN QUEUE WILL HAVE NO EFFECT. THE OTHER FIVE CARDS WILL GET +1 TRIGGER COUNT.\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("FIRST FIVE CARDS IN QUEUE WILL HAVE NO EFFECT. THE OTHER FIVE CARDS WILL GET +1 TRIGGER COUNT.\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
	return mainscreen.format_text(desc)	
	
	



func signal_passive_10009(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.sell_enabled -= 1
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10009(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.sell_enabled += 1
	
func reserve_passive_10009(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10009(mainscreen:main, mybutton = null):
	
		
	if mainscreen.current_queue_skill != null:
		
		pass
		
		
	else:
			
		mybutton.stack -= 1
	
	if mybutton.stack == 0:
		mybutton.to_be_deleted = true

	mybutton.queued_trigger = false
	
	
func setup_desc_10009(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("SHARES WILL ONLY BE SOLD AT THE END OF FRIDAY.\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("SHARES WILL ONLY BE SOLD AT THE END OF FRIDAY.\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	
	









func signal_passive_10011(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.add_count += 1
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10011(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.add_count -= 1
	
func reserve_passive_10011(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10011(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	else:
		
		pass
		


	mybutton.queued_trigger = false
	
	
func setup_desc_10011(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("YOU MUST SELECT EXTRA OPTIONS IN CARD SELECT.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("YOU MUST SELECT EXTRA OPTIONS IN CARD SELECT.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	





func signal_passive_10012(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("retriggered_5_times" , mybutton.trigger_passive)
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
	
func disconnect_passive_10012(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("retriggered_5_times" , mybutton.trigger_passive)

	
func reserve_passive_10012(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10012(mainscreen:main, mybutton = null):
	print("@@10012 CHARGED!", mainscreen.current_queue_skill)
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	
	else:
		print("@@10012 TRIGGERED!", mainscreen.current_queue_skill)
		
		
		if mainscreen.current_queue_skill.remove_queued == false:
			mainscreen.removed_card.emit()
			#mainscreen.play_stop_audio.play()
		mainscreen.current_queue_skill.remove_queued = true
		mainscreen.full_deck.erase(str(mainscreen.current_queue_skill.mydictkey))


	

	mybutton.queued_trigger = false
	
	
func setup_desc_10012(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("IF A SINGLE CARD TRIGGERS FIVE OR MORE TIMES IN A SINGLE DAY, DELETE IT.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("IF A SINGLE CARD TRIGGERS FIVE OR MORE TIMES IN A SINGLE DAY, DELETE IT.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	






func signal_passive_10013(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("combo_triggered" , mybutton.trigger_passive)
	if mybutton.stack == 5:
			mybutton.stack = mainscreen.today_rework_day + 4
		
	
func disconnect_passive_10013(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("combo_triggered" , mybutton.trigger_passive)

	
func reserve_passive_10013(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10013(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	else:
		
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
	
	
func setup_desc_10013(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("DELETE A RANDOM CARD IN QUEUE EVERYTIME A COMBO IS TRIGGERED.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("DELETE A RANDOM CARD IN QUEUE EVERYTIME A COMBO IS TRIGGERED.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	
	





func signal_passive_10014(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("removed_card" , mybutton.trigger_passive)
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10014(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("removed_card" , mybutton.trigger_passive)

	
func reserve_passive_10014(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10014(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	
	elif mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null:
			
			var fintarget : MySkillButton
			var target
			
			var maxloop = 10
			var current_loop = 0
			
			var randid = randi_range(0, mainscreen.skill_slot-1)
			target = mainscreen.queued_skills.get_child(randid)
				
			while target is MySkillButton == false:
				randid = randi_range(0, mainscreen.skill_slot-1)
				target = mainscreen.queued_skills.get_child(randid)
				
				
	#			if target.remove_queued == true and current_loop < maxloop :
	#				target = null
				
				current_loop += 1
				
				print("LOOPING 10014 ", target)
				
			fintarget = target
			
			var random_new_key = str(randi_range(1,100000))
		
			while mainscreen.full_deck.has(random_new_key) == true:
				random_new_key = str(randi_range(1,100000))

			
			

			mainscreen.full_deck[random_new_key] = {
				"index": int(fintarget.myindex),
				"stack": fintarget.stack,
				"tags": {},
				"level": fintarget.level
				
			}
			
			mainscreen.current_remaining_deck[random_new_key] = {
				"index": int(fintarget.myindex),
				"stack": fintarget.stack,
				"tags": {},
				"level": fintarget.level
			}
			
			
			
			fintarget.animation_player.play("inactive_bounce")
			mybutton.show_effect(Color.FIREBRICK, "+" + ItemDic.norm_items[str(fintarget.myindex)]["name"])
			


	mybutton.queued_trigger = false
	
	
func setup_desc_10014(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("EVERYTIME A QUEUED CARD IS DELETED,  ADD A COPY OF A RANDOM QUEUED CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("EVERYTIME A QUEUED CARD IS DELETED,  ADD A COPY OF A RANDOM QUEUED CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	
	





func signal_passive_10015(mainscreen:main, mybutton = null):
	mainscreen.connect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.connect("all_skills_finished_triggering" , mybutton.trigger_passive)
	if mybutton.stack == 5:
		mybutton.stack = mainscreen.today_rework_day + 4
	
	
func disconnect_passive_10015(mainscreen:main, mybutton = null):
	mainscreen.disconnect("skill_play_finished" , mybutton.trigger_passive)
	mainscreen.disconnect("all_skills_finished_triggering" , mybutton.trigger_passive)

	
func reserve_passive_10015(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_10015(mainscreen:main, mybutton = null):
	
	if mainscreen.is_ending_skills == true:
		if mainscreen.today_rework_day == mybutton.stack:
			mybutton.to_be_deleted = true
	else:
		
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
	
	
func setup_desc_10015(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN 5 DAYS)")
	
	if mybutton != null:
		desc = tr("AT THE END OF EVERY DAY, ADD A RANDOM NUMBERED BULL OR A BEAR CARD TO THE DECK.") + tr("\n\n(EFFECT REMOVED IN xxx DAYS)")
		desc = desc.replace("xxx", str((mybutton.stack- mainscreen.today_rework_day) + 1))
		
	return mainscreen.format_text(desc)	
	
















func signal_passive_20001(mainscreen:main, mybutton = null):
	mainscreen.sell_enabled -= 1
	
func disconnect_passive_20001(mainscreen:main, mybutton = null):
	mainscreen.sell_enabled += 1
	
func reserve_passive_20001(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20001(mainscreen:main, mybutton = null):
	
	
	pass
	
	
func setup_desc_20001(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nSHARES WILL ONLY AUTOMATICALLY BE SOLD AT END OF THE WEEK.")
	
	return mainscreen.format_text(desc)	
	




func signal_passive_20002(mainscreen:main, mybutton = null):
	pass
	
func disconnect_passive_20002(mainscreen:main, mybutton = null):
	pass
	
func reserve_passive_20002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20002(mainscreen:main, mybutton = null):
	
	
	pass
	
	
func setup_desc_20002(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nRECESSION EVENT WILL NOT SPAWN.\n\nINSTEAD, YOU CAN ALWAYS CHOOSE TO SHORT SELL BY SPENDING TOKENS.")
	
	return mainscreen.format_text(desc)	
	



func signal_passive_20003(mainscreen:main, mybutton = null):
	mainscreen.skip_reward -= 10
	
	mainscreen.short_reward = -10
	mainscreen.trade_reward = 3
	
func disconnect_passive_20003(mainscreen:main, mybutton = null):
	mainscreen.skip_reward += 10
	
func reserve_passive_20003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20003(mainscreen:main, mybutton = null):

	pass
	
	
func setup_desc_20003(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nSKIPPING DAYS ARE DISALLOWED.\nTRADING WILL GIVE +3 TOKENS INSTEAD.")
	
	return mainscreen.format_text(desc)	





func signal_passive_20004(mainscreen:main, mybutton = null):
	mainscreen.add_count += 1
	
func disconnect_passive_20004(mainscreen:main, mybutton = null):
	mainscreen.add_count -= 1
	
func reserve_passive_20004(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_20004(mainscreen:main, mybutton = null):
	pass
	
	
func setup_desc_20004(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nYOU MUST SELECT EXTRA OPTIONS IN CARD SELECT.")
	
	if mybutton != null:
		desc = tr("UNIQUE\n\nYOU MUST SELECT EXTRA OPTIONS IN CARD SELECT.")

	return mainscreen.format_text(desc)	




func signal_passive_30001(mainscreen:main, mybutton = null):
	mainscreen.base_token_reward = 3
	
func disconnect_passive_30001(mainscreen:main, mybutton = null):
	mainscreen.base_token_reward = 3
	
func reserve_passive_30001(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30001(mainscreen:main, mybutton = null):
	pass
	
	
func setup_desc_30001(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nDAILY TOKENS REDUCED TO 3.")
	
	if mybutton != null:
		desc = tr("UNIQUE\n\nDAILY TOKENS REDUCED TO 3.")

	return mainscreen.format_text(desc)	



func signal_passive_30002(mainscreen:main, mybutton = null):
	mainscreen.week_debt_mult = 1.2
	
func disconnect_passive_30002(mainscreen:main, mybutton = null):
	mainscreen.week_debt_mult = 1.2
	
func reserve_passive_30002(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30002(mainscreen:main, mybutton = null):
	pass
	
	
func setup_desc_30002(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nWEEKLY TARGET INCREASED BY +20%.")
	
	if mybutton != null:
		desc = tr("UNIQUE\n\nWEEKLY TARGET INCREASED BY +20%.")

	return mainscreen.format_text(desc)	



func signal_passive_30003(mainscreen:main, mybutton = null):
	pass
	
func disconnect_passive_30003(mainscreen:main, mybutton = null):
	pass
	
func reserve_passive_30003(mainscreen:main, mybutton = null):
	if mybutton.temp_disabled == false and mybutton.applied_nodes.has(mainscreen.current_queue_skill) == false:
		mainscreen.queued_passive_list += [mybutton]
		mainscreen.queued_passive_tick += 1
	

func passive_item_30003(mainscreen:main, mybutton = null):
	pass
	
	
func setup_desc_30003(mainscreen:main, mybutton = null) -> String:
	
	var desc = tr("UNIQUE\n\nSTART WITH ADDITIONAL CONNECTION.")
	
	if mybutton != null:
		desc = tr("UNIQUE\n\nSTART WITH ADDITIONAL CONNECTION.")

	return mainscreen.format_text(desc)	
