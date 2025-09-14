extends Node

class_name stocktraitdic



var traits : Dictionary = {
	"NONE" : {
		"name" : "NONE",
		"color" : "darkgray",
		"desc" : "THIS STOCK HAS NO SPECIAL TRAITS",
	},
	"GROWTH" : {
		"name" : "NONE",
		"color" : "green",
		"desc" : "GAIN +0.5% DIVIDEND RATE AT EVERY DAY START",
	},
	"JETLAG" : {
		"name" : "NONE",
		"color" : "orange",
		"desc" : "MARKET TIME EXTENDED BY ONE HOUR WHILE THIS STOCK IS ACTIVE",
	},
	"LIGHTWEIGHT" : {
		"name" : "NONE",
		"color" : "lightyellow",
		"desc" : "GAIN EXTRA STOCK PRICE AT THE FIRST TICK OF THE DAY",
	},
}



var rand_name_1 : Array = ["NEXUS", "QUANT", "VYRON", "BLITZ", "ZEPHYR", "CIRCA", "VORTEX", "PLUTO", "RADAR", "ZONIC", "LYRIC", "BLAZE", "MORPH", "CRISP", "OPTIX", "NYXON", "STRAT", "TITAN", "AXION", "PIXEL", "FLEXO", "QUARK", "NOVUS", "ORBIT", "SYNC", "CUBIX", "INOVA", "FLARE", "PIVOT", "IONIC", "LUMEN", "GRAVY", "ASTRO", "PRISM", "RHYTH", "SOLID", "KORUS", "ECLIP", "TERRA", "LOKUS", "MAVEN", "NEXON", "HELIX", "RAPID", "WAVIX", "PROXY", "CLYDE", "FINIX", "STRIX", "VISTA", "LEVOX", "DELTA", "QUARK", "VIRAL", "CRUX", "GLOBE", "NIMIX", "STELL", "MAGNA", "ULTRA", "PULSE", "APEX", "VORTX", "ENVOY", "FIERO", "BYTE", "TORRE", "NOMAD", "VERTX", "NEXUS", "LYNX", "VIGOR", "BLEND", "TEMPO", "PIVOT", "SOLAR", "RIVET", "FORTE", "QUOTA", "HYPER", "TYPHO", "FOCUS", "ZENIX", "MORPH", "VIGIL", "NYTRO", "TRIAD", "RADIX", "FEROX", "IONIX", "ZYLON", "SOLIX", "VORTA", "AMPEX", "DYNAM", "SYNTH", "PAXON"]

var rand_name_2 : Array = ["SYSTEM", "INC", "SYS", "CO", "LABS", "WORKS", "GROUP", "MEDIA", "PRO", "NET", "CORE", "DATA", "SOFT", "WORLD", "ZONE", "PLUS", "GLOBAL", "EDGE", "STAR", "ONE", "WEB", "SYNC", "WARE", "LTD", "MAX", "DIGI", "FIRM", "BIZ", "COM", "MART", "LINK", "NETS", "DESK", "PORT", "FLOW", "BYTE", "NODE", "LITE", "GRID", "GATE", "WAY", "SERV", "POINT", "FORCE", "SYSTEMS", "PLAN", "CUBE", "MAP", "BITS", "MIND", "MET", "CONS", "TRADE", "VENT", "PARTS", "CHEM", "LIFT", "TOOL", "CELL", "BIO", "FLEX", "FIX", "WISE", "FIT", "SCOPE", "MOVE", "KEY", "RUSH", "TONE", "HUB", "BASE", "FIN", "GEN", "KIT", "SOURCE", "ECO", "PACT", "CART", "FUND", "MIX", "TASK", "GEAR", "CREW", "EASY", "RIDE", "FORM", "LIFT", "TRACK", "SIGHT", "SCAN", "GROW", "PEAK", "HUNT", "FUSE", "CODE", "FOCUS", "JUMP", "FLOW", "BLAST", "SPARK"]
var smallcap_color : Array = ["Cornflowerblue", "Lightcyan", "Lightblue", "cyan"]
var largecap_color : Array = ["gold", "Palegoldenrod", "khaki", "yellow"]


func signal_trait_GROWTH(mainscreen:main, mystock : stock):
	mainscreen.connect("new_day_signal" , mystock.mytrait_func)

func disconnect_trait_GROWTH(mainscreen:main, mystock : stock):
	mainscreen.disconnect("new_day_signal" , mystock.mytrait_func)

func stock_trait_GROWTH(mainscreen:main, mystock : stock):
	mystock.dividend += 0.5



func signal_trait_JETLAG(mainscreen:main, mystock : stock):
	mainscreen.day_end_hour += 1

func disconnect_trait_JETLAG(mainscreen:main, mystock : stock):
	mainscreen.day_end_hour -= 1
	
func stock_trait_JETLAG(mainscreen:main, mystock : stock):
	pass
	
	
	
	
func signal_trait_LIGHTWEIGHT(mainscreen:main, mystock : stock):
	mainscreen.connect("new_day_signal" , mystock.mytrait_func)

func disconnect_trait_LIGHTWEIGHT(mainscreen:main, mystock : stock):
	mainscreen.disconnect("new_day_signal" , mystock.mytrait_func)

	
func stock_trait_LIGHTWEIGHT(mainscreen:main, mystock : stock):
	mainscreen.modify_stock_price(mystock, randf_range(1.1,1.2), 1)
