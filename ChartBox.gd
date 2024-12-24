extends Node2D

class_name stock


@onready var bar = $Bar

@onready var mid_pos_marker = $MidPosMarker

@onready var high_pos_marker = $BarsHolder/HighPosMarker
@onready var low_pos_marker = $BarsHolder/LowPosMarker


@onready var bars_holder = $BarsHolder
@onready var bars = $BarsHolder/Bars



@export var day : int = 1:
	set(value):
		day = value
		if gen_finished == true:
			print("today is day" + str(day) + " rand_id = " + str(rand_id))
#			if day >10 and (day+150)%400 == 0 and main_screen.real_main == true:
#				#add_stock_data()
				

var gen_finished = false

var my_data : Dictionary

var main_screen = null:
	set(value):
		main_screen = value

var chart_screen

var chart_screen_left
var chart_screen_right
var chart_screen_top
var chart_screen_bot

var bar_x_standard = 0
var bar_x = 0

var previous_bar


var all_bars : Array
var new_bar : Bar

var current_bar : Bar


var chart_standard_price = null
var chart_standard_volume = null

var selected_day = 1

var volatility = 999 


func high(a: float, b: float):
	if a >= b:
		return a
	else:
		return b
func low(a: float, b: float):
	if a >= b:
		return b
	else:
		return a


func _ready():
	if next_close == 0:
		next_close = randf_range(1,20)
		standardclose = next_close
		next_volume = randi_range(500000,1000000)
		next_open = next_close * randf_range(0.95,1.05)
		next_high = high(next_close,next_open) * randf_range(1.0,1.05)
		next_low = low(next_close,next_open) * randf_range(0.95,1.0)
	else:
		gen_next_price_data()
		
	choose_stock()
	setup_chartscreen()
	setup_id()

	
	#rng_stock_data()
	
	
	add_bar(1)
	update_bars()
	
	bars_holder.reparent(clipbox)
	

var stock_id  = null
var selected_data

var price_multiplier = 0

func choose_stock():
	var random_numb
	if stock_id == null:
		while random_numb == null:
			random_numb = randi_range(1001, 1002)
			

			stock_id = random_numb	
			
	selected_data = "res://ChartData/data" + str(stock_id) + ".json"

	
	
	

@onready var clipbox = $Clipbox

func setup_chartscreen():
	
	if my_data == null:
		my_data = DataLoader.load_chart_data(selected_data)
	if main_screen == null:
		main_screen = self.get_parent().get_parent().get_parent()
	
	
	
	chart_screen = main_screen.chart_screen
	
	
	
	chart_screen_left = chart_screen.global_position.x
	chart_screen_right = chart_screen_left + chart_screen.size.x
	chart_screen_top = chart_screen.global_position.y
	chart_screen_bot = chart_screen_top + chart_screen.size.y
	
	
	bar_x_standard = chart_screen_right
	
	bars_holder.global_position.x = chart_screen_right - 30
	bars_holder.global_position.y = chart_screen_top + (chart_screen_bot - chart_screen_top)/2
	
	clipbox.size = main_screen.chart_screen.size
	clipbox.global_position = main_screen.chart_screen.global_position
	
	
	if price_multiplier == 0:
		price_multiplier = 1
#		if my_data[str(day)]["Close"] <= 1:
#			price_multiplier = randf_range(1, 20)
#		elif my_data[str(day)]["Close"] <= 10:
#			price_multiplier = randf_range(0.1, 2)
#		elif my_data[str(day)]["Close"] <= 50:
#			price_multiplier = randf_range(0.02, 0.02*20)
#		elif my_data[str(day)]["Close"] <= 100:
#			price_multiplier = randf_range(0.01, 0.2)
#		elif my_data[str(day)]["Close"] <= 500:
#			price_multiplier = randf_range(0.002, 0.04)
#		elif my_data[str(day)]["Close"] > 500:
#			price_multiplier = randf_range(0.001, 0.02)
	
	
	
func _input(event):
#	if event.is_action_pressed("ui_accept"):
#
#		add_bar(1)
#		update_bars()
#
#
#		main_screen.update_ui()
	
	if main_screen.debug == true:
	
		if event.is_action_pressed("ui_copy"):
					
			#bars.global_position.x -= 20
			
			change_bar_zoom(1.05)
			update_bars()
			
		if event.is_action_pressed("ui_cut"):
			

			#bars.global_position.x += 20
			
			change_bar_zoom(0.95)
			update_bars()
			



var main_bar_final_y

var tween_time = 0.6



func add_bar(reapeat_number):
	for x in reapeat_number:
		
		day += 1
		selected_day += 1
		
		new_bar = bar.duplicate()
		bars.add_child(new_bar)
		
		new_bar.day = day
		
		selected_day = day
		
		bars.global_position.x -= (new_bar.main_bar.width + 1) *bars_holder.scale.x
		bars.x_pos_modifier = (new_bar.main_bar.width + 1) *bars_holder.scale.x
		
		#bars.update_linked_lines()
		
		new_bar.global_position = bars.global_position
		if previous_bar != null:
			new_bar.global_position.x = previous_bar.global_position.x + ((previous_bar.main_bar.width + 1) *bars_holder.scale.x)
		
		
		#new_bar.position.x = bar_x_standard
		#new_bar.global_position.y = chart_screen_bot
		
		if chart_standard_price == null:
			chart_standard_price = my_data[str(day)]["Open"] * price_multiplier
		if chart_standard_volume == null:
			chart_standard_volume = (my_data[str(day)]["Volume"]* price_multiplier)/100
		
		new_bar.open = my_data[str(day)]["Open"]* price_multiplier
		
		new_bar.close = my_data[str(day)]["Close"]* price_multiplier
		
		new_bar.high = my_data[str(day)]["High"]* price_multiplier
		new_bar.low = my_data[str(day)]["Low"]* price_multiplier
		
		new_bar.volume = (my_data[str(day)]["Volume"]* price_multiplier)/100
		
		var open_y_placement = (((my_data[str(day)]["Open"]* price_multiplier) - chart_standard_price) / chart_standard_price) * 1000
		var close_y_placement = (((my_data[str(day)]["Close"]* price_multiplier) - chart_standard_price) / chart_standard_price) * 1000
		
		var high_y_placement = (((my_data[str(day)]["High"]* price_multiplier) - chart_standard_price) / chart_standard_price) * 1000
		var low_y_placement = (((my_data[str(day)]["Low"]* price_multiplier) - chart_standard_price) / chart_standard_price) * 1000
		
		var volume_y_placement = (((my_data[str(day)]["Volume"]* price_multiplier)/100))
		
		new_bar.relative_open_y = open_y_placement
		new_bar.relative_close_y = close_y_placement
		new_bar.relative_high_y = high_y_placement
		new_bar.relative_low_y = low_y_placement
		
		new_bar.relative_volume_y = volume_y_placement
		
		new_bar.main_bar.add_point(Vector2(0, open_y_placement))
		main_bar_final_y = close_y_placement
		var tween = new_bar.main_bar.create_tween()
		#new_bar.main_bar.add_point(Vector2(0, open_y_placement))
		tween.tween_method(new_bar.main_bar.add_point, Vector2(0, open_y_placement), Vector2(0, close_y_placement), tween_time).set_trans(Tween.TRANS_LINEAR)
		
		
		new_bar.tail_bar.add_point(Vector2(0, high_y_placement))
		new_bar.tail_bar.add_point(Vector2(0, low_y_placement))

		new_bar.volume_bar.add_point(Vector2(0,0))
		new_bar.volume_bar.add_point(Vector2(0,new_bar.relative_volume_y))
		
		
		if my_data[str(day)]["Open"] < my_data[str(day)]["Close"]:
			new_bar.positive = true
			new_bar.main_bar.default_color = Color.GREEN
			new_bar.tail_bar.default_color = Color.GREEN
		else:
			new_bar.positive = false
			new_bar.main_bar.default_color = Color.FIREBRICK
			new_bar.tail_bar.default_color = Color.FIREBRICK

		
		
		
		all_bars += [new_bar]
		
		
		bar_x += new_bar.main_bar.width + 1
		
		
		

		previous_bar = new_bar
		
#		day += 1
#		selected_day = day
		
		update_bars()
		
#		main_screen.update_price_data()
#		main_screen.update_balance_data()
		

var buy_sell_list: Array


func draw_indicator_line(indicator_text, indicator_color:Color):
	new_bar.indicator_line.add_point(new_bar.main_bar.get_point_position(1))
	var crossline_x = new_bar.main_bar.get_point_position(1).x
	

	var crossline_y = main_bar_final_y #new_bar.main_bar.get_point_position(1).y 
	
	if my_data[str(day)]["Open"] < my_data[str(day)]["Close"]:
		if indicator_text == "SELL":
			new_bar.indicator_marker.position = Vector2(crossline_x, main_bar_final_y)
		else:
			new_bar.indicator_marker.position = Vector2(crossline_x, new_bar.main_bar.get_point_position(0).y)
	else:
		if indicator_text == "SELL":
			new_bar.indicator_marker.position = Vector2(crossline_x, new_bar.main_bar.get_point_position(0).y)
		else:
			new_bar.indicator_marker.position = Vector2(crossline_x, new_bar.main_bar.get_point_position(0).y)
	
	if indicator_text == "BUY":

		new_bar.indicator_marker.rotation_degrees = 180
	else:
		new_bar.indicator_marker.rotation_degrees = 0
		
				

#	if my_data[str(day)]["Open"] > my_data[str(day)]["Close"]:
#		crossline_y = new_bar.main_bar.get_point_position(0).y
#		new_bar.indicator_marker.position = Vector2(crossline_x, crossline_y-200)
#		new_bar.indicator_marker.rotation_degrees = 180
#		print("umbong")
#	else:
#		new_bar.indicator_marker.position = Vector2(crossline_x, crossline_y+200)
#
	new_bar.indicator_marker.visible = true
	
	new_bar.indicator_line.add_point(Vector2(crossline_x, crossline_y))
	new_bar.indicator_line.add_point(Vector2(crossline_x-50, crossline_y))
	new_bar.indicator_line.default_color = indicator_color
	
	if buy_sell_list.has(new_bar.buy_sell) == false:
		buy_sell_list += [new_bar.buy_sell]
		buy_sell_list += [new_bar.indicator_marker]
	
	#new_bar.buy_sell.visible = true
	new_bar.buy_sell.position = new_bar.indicator_line.get_point_position(1)
	new_bar.buy_sell.position.y += 10
	new_bar.buy_sell.rotation_degrees = 180
	#new_bar.buy_sell.text = indicator_text + str(my_data[str(day)]["Close"])
	
	new_bar.buy_sell.scale = buy_sell_list[0].scale
	
	new_bar.indicator_marker.scale = buy_sell_list[0].scale
	new_bar.indicator_marker.modulate = indicator_color
	
func change_bar_zoom(width_diff):
	
	
	bars_holder.scale *= width_diff
	
	
	var index_no = 0
	var current_indi
	
	for x in buy_sell_list.size():
		
		current_indi = buy_sell_list[index_no]

		
		current_indi.scale /= width_diff
		index_no += 1
	
	main_screen.zoom_level = bars_holder.scale
	#bars.update_lines_scale(width_diff)
	
#	for x in all_bars.size():
#		#SCROLL THROUGH ALL BARS
#		current_bar = all_bars[current_bar_num]
#
#		if prev_x_pos == null:
#			prev_x_pos = current_bar.global_position.x
#
#		current_bar.main_bar.width += width_diff
#
#		current_bar_num += 1


#FOR FUNC2
var visible_lowest
var visible_highest
var visible_average

var visible_highest_volume
var visible_lowest_volume

var chart_pos_modi
var high_bar
var low_bar


var lowest_price = 99999
var highest_price = 99999
var highest_volume = 99999
var lowest_volume = 99999

var visible_y_multiplier = 1
var visible_y_multiplier_volume = 1

func update_bars():
	var current_bar_num = 0
	
	
	#FOR FUNC2
	#RESET VALUES
	visible_highest = -9999999
	visible_lowest = 99999999
	visible_highest_volume = -99999999
	visible_lowest_volume = 99999999
	visible_average = 0
	
	#FIRST LOOP TO SETUP VARIABLES
	for x in all_bars.size():
		#SCROLL THROUGH ALL BARS
		current_bar = all_bars[current_bar_num]
		
		
		
		#FUNC1
		#SET VISIBILITY IF OUTSIDE CHART SCREEN
		if current_bar.global_position.x - current_bar.main_bar.width*2 < chart_screen_left or current_bar.global_position.x + current_bar.main_bar.width*2 > chart_screen_right:
			current_bar.visible = false
		else:
			current_bar.visible = true
			
		
		
		#FUNC2
		#FIND THE HIGHEST/LOWEST PRICE IN BETWEEN CURRENTLY VISIBLE BARS
		
		if current_bar.is_visible() == true:
			if current_bar.relative_high_y > visible_highest:
				visible_highest = current_bar.relative_high_y
				
				high_bar = current_bar
				
				highest_price = my_data[str(high_bar.day)]["High"]* price_multiplier
				
				
			if current_bar.relative_low_y < visible_lowest:
				visible_lowest = current_bar.relative_low_y
				low_bar = current_bar
				
				lowest_price = my_data[str(low_bar.day)]["Low"]* price_multiplier
				
			if current_bar.relative_volume_y > visible_highest_volume:
				visible_highest_volume = current_bar.relative_volume_y
				highest_volume = (my_data[str(current_bar.day)]["Volume"]* price_multiplier)/100

			
			if current_bar.relative_volume_y < visible_lowest_volume:
				visible_lowest_volume = current_bar.relative_volume_y
				lowest_volume = (my_data[str(current_bar.day)]["Volume"]* price_multiplier)/100

			
		visible_average = (visible_highest + visible_lowest)/2
		
		
		
		#current_bar = null
		current_bar_num += 1
		
		
		
	
	#SECOND LOOP TO APPLY VARIABLES
	current_bar_num = 0
	var visible_diff = visible_highest - visible_lowest
	visible_y_multiplier = chart_screen.size.y / (visible_diff*1)
	

	bars_holder.scale.y = visible_y_multiplier
	#bars.update_lines_scale_y(visible_y_multiplier)
	
	var index_no = 0
	
	for x in buy_sell_list.size():
		buy_sell_list[index_no].scale.y = 1/visible_y_multiplier
		index_no += 1
	
	

	

	high_pos_marker.global_position = high_bar.global_position
	high_pos_marker.global_position.y -= high_bar.tail_bar.get_point_position(0).y * visible_y_multiplier
	
	low_pos_marker.global_position = low_bar.global_position
	low_pos_marker.global_position.y -= low_bar.tail_bar.get_point_position(1).y * visible_y_multiplier
	
	mid_pos_marker.global_position = (high_pos_marker.global_position + low_pos_marker.global_position)/2
	
	chart_pos_modi =  chart_screen_top + (chart_screen_bot - chart_screen_top)/2 - mid_pos_marker.global_position.y
	
	bars_holder.global_position.y += chart_pos_modi
	#bars.update_linked_lines_y(chart_pos_modi)
	
	for x in all_bars.size():
		#SCROLL THROUGH ALL BARS
		current_bar = all_bars[current_bar_num]
		
		var visible_diff_volume = visible_highest_volume #- visible_lowest_volume
		visible_y_multiplier_volume = (chart_screen.size.y/2) / (((visible_diff_volume)*bars_holder.scale.y)+(chart_screen.size.y/2))
	
	
#		print("visible_y_multiplier_volume" + str(visible_y_multiplier_volume))
#		print("visible_highest_volume" + str(visible_highest_volume))
#		print("visible_lowest_volume" + str(visible_lowest_volume))
		
		current_bar.volume_bar.scale.y = visible_y_multiplier_volume
		current_bar.volume_bar.global_position.y = low_pos_marker.global_position.y
		
		
		current_bar_num += 1

##################################


var sector_list : Array = ["UTILITY", "FINANCE", "GAMES", "ENERGY", "BIOTECH"]
var my_sector : String

#EVENT FOR FORUM POSTS
var current_event : String
var current_event_positive : bool
#MAJOR BRAND OR A RESOURCE THAT THE COMPANY IS TIED WITH
#UTILITY > WATER, OIL. GAMES > 'AGE OF WAR' FRANCHISE. ETC.
var major_product : String

var full_name = null
var my_color = null


var smallcap_color : Array = ["Cornflowerblue", "Lightcyan", "Lightblue"]
var largecap_color : Array = ["gold", "Palegoldenrod", "khaki"]


var rand_name_1 : Array = ["NEXUS", "QUANT", "VYRON", "BLITZ", "ZEPHYR", "CIRCA", "VORTEX", "PLUTO", "RADAR", "ZONIC", "LYRIC", "BLAZE", "MORPH", "CRISP", "OPTIX", "NYXON", "STRAT", "TITAN", "AXION", "PIXEL", "FLEXO", "QUARK", "NOVUS", "ORBIT", "SYNC", "CUBIX", "INOVA", "FLARE", "PIVOT", "IONIC", "LUMEN", "GRAVY", "ASTRO", "PRISM", "RHYTH", "SOLID", "KORUS", "ECLIP", "TERRA", "LOKUS", "MAVEN", "NEXON", "HELIX", "RAPID", "WAVIX", "PROXY", "CLYDE", "FINIX", "STRIX", "VISTA", "LEVOX", "DELTA", "QUARK", "VIRAL", "CRUX", "GLOBE", "NIMIX", "STELL", "MAGNA", "ULTRA", "PULSE", "APEX", "VORTX", "ENVOY", "FIERO", "BYTE", "TORRE", "NOMAD", "VERTX", "NEXUS", "LYNX", "VIGOR", "BLEND", "TEMPO", "PIVOT", "SOLAR", "RIVET", "FORTE", "QUOTA", "HYPER", "TYPHO", "FOCUS", "ZENIX", "MORPH", "VIGIL", "NYTRO", "TRIAD", "RADIX", "FEROX", "IONIX", "ZYLON", "SOLIX", "VORTA", "AMPEX", "DYNAM", "SYNTH", "PAXON"]

var rand_name_2 : Array = ["TECH", "INC", "SYS", "CO", "LABS", "WORKS", "GROUP", "MEDIA", "PRO", "NET", "CORE", "DATA", "SOFT", "WORLD", "ZONE", "PLUS", "GLOBAL", "EDGE", "STAR", "ONE", "WEB", "SYNC", "WARE", "LTD", "MAX", "DIGI", "FIRM", "BIZ", "COM", "MART", "LINK", "NETS", "DESK", "PORT", "FLOW", "BYTE", "NODE", "LITE", "GRID", "GATE", "WAY", "SERV", "POINT", "FORCE", "TECHS", "PLAN", "CUBE", "MAP", "BITS", "MIND", "MET", "CONS", "TRADE", "VENT", "PARTS", "CHEM", "LIFT", "TOOL", "CELL", "BIO", "FLEX", "FIX", "WISE", "FIT", "SCOPE", "MOVE", "KEY", "RUSH", "TONE", "HUB", "BASE", "FIN", "GEN", "KIT", "SOURCE", "ECO", "PACT", "CART", "FUND", "MIX", "TASK", "GEAR", "CREW", "EASY", "RIDE", "FORM", "LIFT", "TRACK", "SIGHT", "SCAN", "GROW", "PEAK", "HUNT", "FUSE", "CODE", "FOCUS", "JUMP", "FLOW", "BLAST", "SPARK"]

var symbol: String

var rand_id : int = 0

var next_close = 0
var next_volume = 0
var next_open = 0
var next_high = 0
var next_low = 0
			

func setup_id():
	if full_name == null:
		
		var current_stock : stock
		var current_stock_numb = 0
		
		var all_names: Array[String]
		var all_symbols: Array[String]
		var all_colors: Array[String]
		

		
		if main_screen.real_main == true:
			for x in main_screen.all_stocks.size():
				current_stock = main_screen.all_stocks[current_stock_numb]
				
				all_names += [current_stock.full_name]
				all_symbols += [current_stock.symbol]
				all_colors += [current_stock.my_color]
				
				current_stock_numb += 1
				
				print("MAIN")
		
		
		
		#SETUP SECTOR
		if main_screen.real_main == true:
			my_sector = main_screen.possible_sectors.pick_random()
			
		
		#SETUP UNIQUENESS > NAME, COLOR ETC.
		var roll_til_solo_name = true
		while roll_til_solo_name == true:
			
			var name_front = StockData.rand_name_1.pick_random()
			var name_back = StockData.rand_name_2.pick_random()
			
			full_name = str(name_front) + " " + str(name_back)

			symbol = full_name.left(2) + name_back.left(2)
			
			#my_color = 	rand_color.pick_random()
			
			if my_sector == "SMALLCAP":
				my_color = smallcap_color.pick_random()
			elif my_sector == "LARGECAP":
				my_color = largecap_color.pick_random()
			
			if all_names.has(full_name) == false and all_symbols.has(symbol) == false and all_colors.has(my_color) == false:
				roll_til_solo_name = false
			
		
		
		
		
	if rand_id == 0:
		rand_id = randi_range(10000,99999)
		while FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".tres") == true:
			rand_id = randi_range(10000,99999)
			
		print("gen done")
		
		var new_stock_save : SaveStockData = SaveStockData.new()
			
			
			
		#MATCH OPEN AND PREVIOUS CLOSE		
			
		var save_day_index = 1
		var stock_data_dic_index = 1
		var total_gain : float = 0
		
		
#		for x in 400:
#			if save_day_index > 1:
#
#				var prev = save_day_index - 1
#				var prev_mult = chart_gen_rand_mult
#
#				var next_close = my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult
#				var gainlimiter = 15
#
#				while gainlimiter < ((next_close - prev_close)/prev_close)*100 or -gainlimiter > ((next_close - prev_close)/prev_close)*100:
#					if gainlimiter < ((next_close - prev_close)/prev_close)*100 :
#						chart_gen_rand_mult -= 0.01
#					else:
#						chart_gen_rand_mult += 0.01
#					gainlimiter = randi_range(1,15)
#					next_close = my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult
#
#
#		#			if 15 < snapped((((my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult) - (my_data[str(last_save_day_index)]["Close"]) * prev_mult)/(my_data[str(last_save_day_index)]["Close"]) * prev_mult) * 100, 1):
#		#				chart_gen_rand_mult -= 0.01
#		#			else:
#		#				chart_gen_rand_mult += 0.01
#
#
#
#				new_stock_save.stock_data_dic[str(stock_data_dic_index)] = {
#					 "Close": my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult,
#					 "Volume": my_data[str(save_day_index)]["Volume"] * chart_gen_rand_mult,
#					 "Open": prev_close,
#					 "High": my_data[str(save_day_index)]["High"] * chart_gen_rand_mult,
#					 "Low": my_data[str(save_day_index)]["Low"] * chart_gen_rand_mult
#				}
#
#
#
#			else:
#				new_stock_save.stock_data_dic[str(stock_data_dic_index)] = {
#					 "Close": my_data[str(save_day_index)]["Close"],
#					 "Volume": my_data[str(save_day_index)]["Volume"],
#					 "Open": my_data[str(save_day_index)]["Open"],
#					 "High": my_data[str(save_day_index)]["High"],
#					 "Low": my_data[str(save_day_index)]["Low"]
#				}
#
#			prev_close = new_stock_save.stock_data_dic[str(stock_data_dic_index)]["Close"]
#
#
#			if stock_data_dic_index > 1:
#				var gain = snapped(((new_stock_save.stock_data_dic[str(stock_data_dic_index)]["Close"] - new_stock_save.stock_data_dic[str(stock_data_dic_index - 1)]["Close"])/new_stock_save.stock_data_dic[str(stock_data_dic_index - 1)]["Close"]) * 100, 1)
#				if gain < 0:
#					gain *= -1
#
#				total_gain += gain
#
#
#
#
#			stock_data_dic_index += 1
#
#			var prev_num
#			if save_day_index >= my_data.size() - 300 or (randi()%100 == 0 and stock_data_dic_index >= 100):
#				var randarray = [-80,-55,-39,-29,-21,-12]
#				#save_day_index += randi_range(-modi+5, modi)
#				save_day_index += randarray.pick_random()
#				print("ROLLBACK AT DAY " + str(stock_data_dic_index))
#			elif randi()%3 == 0 and save_day_index >= 30:
#				var modi = 20
#				if my_data.size() - save_day_index < 20:
#					modi = my_data.size() - save_day_index
#
#				var randarray = [1,2,3,5,7,10]
#				#save_day_index += randi_range(-modi+5, modi)
#				var d = randarray.pick_random()
#				if prev_num != d:
#					prev_num = d
#				save_day_index += prev_num
#
#
#
#
#			else:
#				save_day_index += 1
		
		var bars_until_day_end
		if main_screen.real_main == false:
			bars_until_day_end = 400
		else:
			bars_until_day_end = ((main_screen.day_end_hour*60) - ((main_screen.today_hour * 60) + main_screen.today_minute))/5
		
		for x in 80 + bars_until_day_end:
			
			new_stock_save.stock_data_dic[str(stock_data_dic_index)] = {
					 "Close": next_close,
					 "Volume": next_volume,
					 "Open": next_open,
					 "High": next_high,
					 "Low": next_low
				}
			
			
			if next_close < standardclose * 0.9:
				too_bearish = true
				too_bullish = false
				print("too bearish on day ", stock_data_dic_index)
			elif next_close > standardclose * 1.1:
				too_bullish = true
				too_bearish = false
				print("too bullish on day ", stock_data_dic_index)
			else:
				too_bullish = false
				too_bearish = false
			
			lcounter += 1
			
			if lcounter%79 == 0:
				standardclose = next_close
				print("new standarclose on day ", stock_data_dic_index)
				
#
#			if paststandardclose == 0:
#				paststandardclose = next_close
#
#			elif lcounter%10 == 0:
#				if paststandardclose > next_close * 1.05:
#					too_bullish = false
#					too_bearish = true
#					print("toobullish on day ", stock_data_dic_index)
#				elif paststandardclose < next_close * 0.95:
#					too_bearish = false
#					too_bullish = true
#					print("too bearish on day ", stock_data_dic_index)
#				else:
#					too_bearish = false
#					too_bullish = false
#
#				paststandardclose = next_close
				
				
			gen_next_price_data()
			
			stock_data_dic_index += 1
			
				
		
		
		print("AVG VOLATILITY " + str(total_gain / save_day_index) + " MY ID IS " + str(stock_id))
		volatility = total_gain / save_day_index
		
		last_save_day_index = save_day_index
		last_stock_data_dic_index = stock_data_dic_index
		
		if main_screen.real_main == true:
			ResourceSaver.save(new_stock_save, "user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".tres")	
					
		my_data = new_stock_save.stock_data_dic

var prev_close: float = 0.0
var last_save_day_index
var last_stock_data_dic_index
#var chart_gen_rand_mult = 1.0

var paststandardclose = 0
var standardclose = 0

var too_bullish = false
var too_bearish = false

var base_volatility = 0.01

func gen_next_price_data():
	if main_screen.real_main == true:
		if main_screen.today_rework_day < 3:
			var change_amount = randf_range(1-base_volatility,1+base_volatility)
			next_volume = randi_range(5000,100000)
			
			if too_bullish == false and too_bearish == false:
				change_amount = randf_range(1-base_volatility,1+base_volatility)
				
				next_volume = randi_range(5000,100000)
				
				if randi()%3 == 0:
					change_amount = randf_range(1-(1*base_volatility),1+(2*base_volatility))
					next_volume = randi_range(5000,200000)
				if randi()%6 == 0:
					change_amount = randf_range(1-(2*base_volatility),1+(3*base_volatility))
					next_volume = randi_range(5000,300000)
				if randi()%9 == 0:
					change_amount = randf_range(1-(4*base_volatility),1+(4*base_volatility))
					next_volume = randi_range(5000,600000)
			
			elif too_bullish == true:
				if randi_range(1,100) < 100:
					change_amount = randf_range(1-base_volatility,1+base_volatility)
					
					next_volume = randi_range(5000,10000)
					
					if randi()%3 == 0:
						change_amount = randf_range(1-(2*base_volatility),1.00)
						next_volume = randi_range(5000,20000)
					if randi()%6 == 0:
						change_amount = randf_range(1-(3*base_volatility),1.0)
						next_volume = randi_range(5000,30000)
					if randi()%9 == 0:
						change_amount = randf_range(1-(7*base_volatility),1.0)
						next_volume = randi_range(5000,60000)
						
			elif too_bearish == true:
				if randi_range(1,100) < 100:
					change_amount = randf_range(1,1+base_volatility)
					
					next_volume = randi_range(5000,10000)
					
					if randi()%3 == 0:
						change_amount = randf_range(1,1+(base_volatility*2))
						next_volume = randi_range(5000,200000)
					if randi()%6 == 0:
						change_amount = randf_range(1,1+(base_volatility*3))
						next_volume = randi_range(5000,300000)
					if randi()%9 == 0:
						change_amount = randf_range(1,1+(base_volatility*7))
						next_volume = randi_range(5000,600000)
			
			
			next_open = next_close
			next_close *= change_amount
			
			
			if randi()%20 == 0:
				next_high = high(next_close,next_open) * randf_range(1.0,1.03)
			else:
				next_high = high(next_close,next_open) * randf_range(1.0,1.01)
				
			if randi()%20 == 0:
				next_low = low(next_close,next_open) * randf_range(0.97,1.0)
			else:
				next_low = low(next_close,next_open) * randf_range(0.99,1.0)
				
			#print("next close is", next_close)
	
		else:
			var change_amount = randf_range(1-base_volatility,1+base_volatility)
			next_volume = randi_range(5000,100000)
			
			if too_bullish == false and too_bearish == false:
				change_amount = randf_range(1-base_volatility,1+base_volatility)
				
				next_volume = randi_range(5000,100000)
				
				if randi()%3 == 0:
					change_amount = randf_range(1-(1*base_volatility),1+(1*base_volatility))
					next_volume = randi_range(5000,200000)
				if randi()%6 == 0:
					change_amount = randf_range(1-(2*base_volatility),1+(2*base_volatility))
					next_volume = randi_range(5000,300000)
				if randi()%9 == 0:
					change_amount = randf_range(1-(4*base_volatility),1+(4*base_volatility))
					next_volume = randi_range(5000,600000)
			
			elif too_bullish == true:
				if randi_range(1,100) < 100:
					change_amount = randf_range(1-base_volatility,1+base_volatility)
					
					next_volume = randi_range(5000,10000)
					
					if randi()%3 == 0:
						change_amount = randf_range(1-(2*base_volatility),1.00)
						next_volume = randi_range(5000,20000)
					if randi()%6 == 0:
						change_amount = randf_range(1-(3*base_volatility),1.0)
						next_volume = randi_range(5000,30000)
					if randi()%9 == 0:
						change_amount = randf_range(1-(7*base_volatility),1.0)
						next_volume = randi_range(5000,60000)
						
			elif too_bearish == true:
				if randi_range(1,100) < 100:
					change_amount = randf_range(1,1+base_volatility)
					
					next_volume = randi_range(5000,10000)
					
					if randi()%3 == 0:
						change_amount = randf_range(1,1+(base_volatility*2))
						next_volume = randi_range(5000,200000)
					if randi()%6 == 0:
						change_amount = randf_range(1,1+(base_volatility*3))
						next_volume = randi_range(5000,300000)
					if randi()%9 == 0:
						change_amount = randf_range(1,1+(base_volatility*7))
						next_volume = randi_range(5000,600000)
			
			
			next_open = next_close
			next_close *= change_amount
			
			
			if randi()%20 == 0:
				next_high = high(next_close,next_open) * randf_range(1.0,1.03)
			else:
				next_high = high(next_close,next_open) * randf_range(1.0,1.01)
				
			if randi()%20 == 0:
				next_low = low(next_close,next_open) * randf_range(0.97,1.0)
			else:
				next_low = low(next_close,next_open) * randf_range(0.99,1.0)
				
			#print("next close is", next_close)
	else:
		var change_amount = randf_range(1-base_volatility,1+base_volatility)
		next_volume = randi_range(5000,100000)
		
		if too_bullish == false and too_bearish == false:
			change_amount = randf_range(1-base_volatility,1+base_volatility)
			
			next_volume = randi_range(5000,100000)
			
			if randi()%3 == 0:
				change_amount = randf_range(1-(1*base_volatility),1+(1*base_volatility))
				next_volume = randi_range(5000,200000)
			if randi()%6 == 0:
				change_amount = randf_range(1-(2*base_volatility),1+(2*base_volatility))
				next_volume = randi_range(5000,300000)
			if randi()%9 == 0:
				change_amount = randf_range(1-(4*base_volatility),1+(4*base_volatility))
				next_volume = randi_range(5000,600000)
		
		elif too_bullish == true:
			if randi_range(1,100) < 100:
				change_amount = randf_range(1-base_volatility,1+base_volatility)
				
				next_volume = randi_range(5000,10000)
				
				if randi()%3 == 0:
					change_amount = randf_range(1-(2*base_volatility),1.00)
					next_volume = randi_range(5000,20000)
				if randi()%6 == 0:
					change_amount = randf_range(1-(3*base_volatility),1.0)
					next_volume = randi_range(5000,30000)
				if randi()%9 == 0:
					change_amount = randf_range(1-(7*base_volatility),1.0)
					next_volume = randi_range(5000,60000)
					
		elif too_bearish == true:
			if randi_range(1,100) < 100:
				change_amount = randf_range(1,1+base_volatility)
				
				next_volume = randi_range(5000,10000)
				
				if randi()%3 == 0:
					change_amount = randf_range(1,1+(base_volatility*2))
					next_volume = randi_range(5000,200000)
				if randi()%6 == 0:
					change_amount = randf_range(1,1+(base_volatility*3))
					next_volume = randi_range(5000,300000)
				if randi()%9 == 0:
					change_amount = randf_range(1,1+(base_volatility*7))
					next_volume = randi_range(5000,600000)
		
		
		next_open = next_close
		next_close *= change_amount
		
		
		if randi()%20 == 0:
			next_high = high(next_close,next_open) * randf_range(1.0,1.03)
		else:
			next_high = high(next_close,next_open) * randf_range(1.0,1.01)
			
		if randi()%20 == 0:
			next_low = low(next_close,next_open) * randf_range(0.97,1.0)
		else:
			next_low = low(next_close,next_open) * randf_range(0.99,1.0)
			
		#print("next close is", next_close)

func check_data(checkdate : int):
	#var new_stock_save : SaveStockData = load("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".tres")
	#my_data = DataLoader.load_chart_data(selected_data)
	
	if my_data.keys().has(day + checkdate) == false:
		var addfor = day + checkdate - my_data.keys().size()
		print("mydata size ", my_data.keys().size(), "day ", day, "checkdate ", checkdate)
		print("ADDED DATA FOR ", addfor)
		add_stock_data(addfor)
		
var lcounter = 1

func add_stock_data(howmuch : int):
	var new_stock_save : SaveStockData = load("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".tres")
	my_data = DataLoader.load_chart_data(selected_data)
	
	#MATCH OPEN AND PREVIOUS CLOSE		
			
	var save_day_index = last_save_day_index
	var stock_data_dic_index = last_stock_data_dic_index
	var total_gain : float = 0
	#chart_gen_rand_mult *= randf_range(0.8,1.2)
	#var daydiff = 999
	
#	for x in 400:
#
#		#CHART CHANGE SUPPRESSOR "GAIN LIMITER" BEING THE MAX CHANGE
#		var prev = save_day_index - 1
#		var prev_mult = chart_gen_rand_mult
#
#		var next_close = my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult
#		var gainlimiter = 15
#
#		while gainlimiter < ((next_close - prev_close)/prev_close)*100 or -gainlimiter > ((next_close - prev_close)/prev_close)*100:
#			if gainlimiter < ((next_close - prev_close)/prev_close)*100 :
#				chart_gen_rand_mult -= 0.05
#			else:
#				chart_gen_rand_mult += 0.05
#			gainlimiter = randi_range(1,15)
#			next_close = my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult
#
#			#print("DAY " + str(stock_data_dic_index) + " CURRENT GAIN = " + str(((next_close - prev_close)/prev_close)*100))
##			if 15 < snapped((((my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult) - (my_data[str(last_save_day_index)]["Close"]) * prev_mult)/(my_data[str(last_save_day_index)]["Close"]) * prev_mult) * 100, 1):
##				chart_gen_rand_mult -= 0.01
##			else:
##				chart_gen_rand_mult += 0.01
#
#		#CHART CHANGE BOOSTER
#
#		new_stock_save.stock_data_dic[str(stock_data_dic_index)] = {
#			 "Close": my_data[str(save_day_index)]["Close"] * chart_gen_rand_mult,
#			 "Volume": my_data[str(save_day_index)]["Volume"] * chart_gen_rand_mult,
#			 "Open": prev_close,
#			 "High": my_data[str(save_day_index)]["High"] * chart_gen_rand_mult,
#			 "Low": my_data[str(save_day_index)]["Low"] * chart_gen_rand_mult
#		}
#
#		prev_close = new_stock_save.stock_data_dic[str(stock_data_dic_index)]["Close"]
#
#
#		if stock_data_dic_index > 1:
#			var gain = snapped(((new_stock_save.stock_data_dic[str(stock_data_dic_index)]["Close"] - new_stock_save.stock_data_dic[str(stock_data_dic_index - 1)]["Close"])/new_stock_save.stock_data_dic[str(stock_data_dic_index - 1)]["Close"]) * 100, 1)
#			if gain < 0:
#				gain *= -1
#
#			total_gain += gain
#
#		stock_data_dic_index += 1
#
#		last_save_day_index = save_day_index
#
#		var prev_num
#		if save_day_index >= my_data.size() - randi_range(400,400) or (randi()%100 == 0 and save_day_index > 500):
#			#var randarray = [-80,-55,-39,-29,-21,-12]
#			#save_day_index += randi_range(-modi+5, modi)
#
#			save_day_index -= randi_range(200,500)
#			print("ROLLBACK AT DAY " + str(stock_data_dic_index))
#
#
#
#
#		elif randi()%3 == 0 and save_day_index >= 30:
#			var modi = 20
#			if my_data.size() - save_day_index < 20:
#				modi = my_data.size() - save_day_index
#
#			var randarray = [1,2,3,5,7,10]
#			#save_day_index += randi_range(-modi+5, modi)
#			var d = randi_range(0,10)
#			if prev_num != d:
#				prev_num = d
#			save_day_index += prev_num
#
#
#		else:
#			save_day_index += 1
	
	
	
	
	for x in howmuch:
			
		new_stock_save.stock_data_dic[str(stock_data_dic_index)] = {
			 "Close": next_close,
			 "Volume": next_volume,
			 "Open": next_open,
			 "High": next_high,
			 "Low": next_low
		}
			
			
		if next_close < standardclose * 0.9:
			too_bearish = true
			too_bullish = false
			print("too bearish on day ", stock_data_dic_index)
		elif next_close > standardclose * 1.1:
			too_bullish = true
			too_bearish = false
			print("too bullish on day ", stock_data_dic_index)
		else:
			too_bullish = false
			too_bearish = false
		
		lcounter += 1
		
		if lcounter%79 == 0:
			standardclose = next_close
		
		gen_next_price_data()
			
		stock_data_dic_index += 1
		
	
	print("AVG VOLATILITY" + str(total_gain / save_day_index))
	
	last_save_day_index = save_day_index
	last_stock_data_dic_index = stock_data_dic_index
	
	if main_screen.real_main == true:
		ResourceSaver.save(new_stock_save, "user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".tres")	
		
	my_data = new_stock_save.stock_data_dic


#BOOST RELATED VARIABLES

#HOW OFTEN STOCK PRICE WILL BE BOOSTED
var boostchance = 0
#WHAT PRICE RANGE TICK WILL BE BOOSTED
#EX) UNDER =3, THEN BARS BETWEEN -3 TO 3 WILL BE EDITED
var dynamicunder = 3
#HOW LOW THE EDITING RANGE IS.
var dynamboost_ratio_min = 0.7
#HOW HIGH THE EDITING RANGE IS.
var dyanmboost_ration_max = 1.3
		

#############################

var shares = 0
var equity = 0

var amount_bought = 0

var avg_cost = 0
var total_return = 0
var return_percentage = 0


var owned_dur : float = 0


######################


var my_connected_button : SelectStockButton
var my_stocks_connected_button : SelectStockButton = null

func death():
	
	mytrait = "NONE"
	
	my_connected_button.queue_free()
	self.queue_free()



############################
### NOTIFICATION RELATED ###
############################

var delist_warning = false
#var bullet_dodge_1_warning = false



#######################
### STOCK CHARACTER ###
#######################

var dividend : float = 0:
	set(value):
		dividend = value
		main_screen.stock_wl_dividend.text = str(dividend) + "%"
var mytrait = "NONE":
	set(value):
		if mytrait != "NONE" and value == "NONE":
			disconnect_signal()
		mytrait = value
		if mytrait != "NONE":
			connect_signal()
		

#TRAIT CONNECT
func connect_signal():
	var c = Callable(StockTraits, "signal_trait_" + str(mytrait))
	c.call(main_screen, self)
	print("CONNECTED SIGNAL STOCK TRAIT")

#TRAIT EFFECT
func mytrait_func():
	var c = Callable(StockTraits, "stock_trait_" + str(mytrait))
	c.call(main_screen, self)

#TRAIT DISCONNECT
func disconnect_signal():
	print("DISCONNECTED TRAIT!")
	var c = Callable(StockTraits, "disconnect_trait_" + str(mytrait))
	c.call(main_screen, self)
