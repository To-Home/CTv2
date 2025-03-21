extends Button

class_name SelectStockButton




@onready var main_screen = $"../../../.."



var connected_stock : stock = null



func _on_pressed():
	if main_screen != null and connected_stock != null:
		main_screen.selected_stock = connected_stock
		main_screen.refresh_visible_stocks()
		main_screen.update_ui()
	else:
		print("Select Stock Button not connected")


@onready var stock_wl_logo = $StockWLLogo

@onready var stock_wl_name = $StockWLName
@onready var stock_wl_price = $StockWLPrice
@onready var stock_wl_change = $StockWLChange



@onready var my_stock_return = $MyStockReturn
@onready var my_stock_price = $MyStockPrice

@onready var my_stock_equity = $MyStockEquity

var is_wishlist = true

func update_labels():
	if main_screen != null and connected_stock != null:
		if is_wishlist == true:
			
			if connected_stock.my_sector == "SMALLCAP":
				stock_wl_logo.texture = load("res://Graphics/UI/sector_icon/1.png")
			if connected_stock.my_sector == "LARGECAP":
				stock_wl_logo.texture = load("res://Graphics/UI/sector_icon/2.png")
	
			
			stock_wl_name.text = "[color=" + str(connected_stock.my_color) + "]" + str(connected_stock.full_name) + " (" + str(connected_stock.symbol) + ")"
			
			stock_wl_price.text = "$" + str((snapped(connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier, 0.01)))
			
			if snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01) > 0:
				stock_wl_change.text = "[color=green](" + str(snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01)) + ")%"
			else:
				stock_wl_change.text = "[color=red](" + str(snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01)) + ")%"
			
			if main_screen.current_page == 1:
				stock_wl_price.visible = true
				stock_wl_change.visible = true
			
			stock_wl_logo.visible = true
			stock_wl_name.visible = true
		
		else:
			
			if connected_stock.equity > 0:
				
				if connected_stock.my_sector == "SMALLCAP":
					stock_wl_logo.texture = load("res://Graphics/UI/sector_icon/1.png")
				if connected_stock.my_sector == "LARGECAP":
					stock_wl_logo.texture = load("res://Graphics/UI/sector_icon/2.png")
				
				stock_wl_logo.visible = true
				
				stock_wl_name.text = "[color=" + str(connected_stock.my_color) + "]" + str(connected_stock.symbol)
				stock_wl_name.visible = true
				
				my_stock_return.visible = true
				if 0 < snapped(100*((connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier) - connected_stock.avg_cost)/connected_stock.avg_cost,0.1):
					my_stock_return.add_theme_color_override("default_color", Color.GREEN)
				
				else:
					my_stock_return.add_theme_color_override("default_color", Color.FIREBRICK)
					
				my_stock_return.text = "$" + str(main_screen.format_number_big(snapped((connected_stock.equity - connected_stock.amount_bought)* main_screen.leverage_rate, 1)) + "(" + str(snapped((100*((connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier) - connected_stock.avg_cost)/connected_stock.avg_cost)* main_screen.leverage_rate,0.1))) + "%)"
			
				my_stock_price.visible = true
				my_stock_price.text = "$" + str((snapped(connected_stock.avg_cost, 0.01))) + "(" + str(main_screen.format_number_big(connected_stock.shares)) + ")"
#				if my_stock_return.get_total_character_count() > 13:
#					my_stock_return.add_theme_font_size_override("normal_font_size", 16)
#				else:
#					my_stock_return.add_theme_font_size_override("normal_font_size", 20)

				my_stock_equity.visible = true
				my_stock_equity.text = "$" + str(main_screen.format_number_big(snapped(connected_stock.amount_bought + ((connected_stock.equity - connected_stock.amount_bought)*main_screen.leverage_rate),1)))
				
			elif main_screen.on_load == false:
				main_screen.stock_button_array.erase(self)
				connected_stock.my_stocks_connected_button = null
				#print("i want to free")
				self.queue_free()
			
			pass


var stocktooltip_dic : Dictionary
var can_open_tooltip = false


@onready var stock_button_tooltip = $StockButtonTooltip
@onready var stock_button_tooltip_text = $StockButtonTooltip/StockButtonTooltipText



func update_tooltip(forced = false):
	var index = 0
	
	if forced == false:
		
		for x in stocktooltip_dic.size():
			while stocktooltip_dic.has(index) == false:
				index += 1
				
			stocktooltip_dic[index]["duration"] -= 1
			
			if stocktooltip_dic[index]["duration"] < 1:
				stocktooltip_dic.erase(index)
			
			index += 1
			
	stock_button_tooltip_text.text = "[color=" + str(connected_stock.my_color) + "]" + str(connected_stock.full_name) + "[/color]\n[font_size=15]"
	
	index = 0
	
	if stocktooltip_dic.size() > 0:
		
		for x in stocktooltip_dic.size():
			while stocktooltip_dic.has(index) == false:
				index += 1
			stock_button_tooltip_text.text += "\n" + str(stocktooltip_dic[index]["title"]) + ":\n[color=white]" + str(stocktooltip_dic[index]["desc"]) + "[/color]\n"
			
			index += 1
			
		can_open_tooltip = true
		
		stock_button_tooltip.size.y = stock_button_tooltip_text.get_content_height() + 40
		stock_button_tooltip.global_position.y = self.global_position.y - stock_button_tooltip.size.y - 10
		print("content height = " + str(stock_button_tooltip_text.get_content_height()))
		
#		if stocktooltip_dic.size() == 1:
#			stock_button_tooltip.size.x = 416
#			stock_button_tooltip.size.y = 185
#			stock_button_tooltip.position = Vector2(42,-196)
#
#			stock_button_tooltip_text.size.y = 250
#		elif stocktooltip_dic.size() > 1:
#			stock_button_tooltip.size.x = 416
#			stock_button_tooltip.size.y = 232
#			stock_button_tooltip.position = Vector2(42,-243)
#			stock_button_tooltip_text.size.y = 450
	else:
		can_open_tooltip = false
	
	
	
func add_tooltip_text(title:String, desc:String, duration = 30):
	
	var tempcounter = 0
	var isduplicate = false
	
	for x in stocktooltip_dic.size():
		var temp = stocktooltip_dic.keys()[tempcounter]
		if title == stocktooltip_dic[temp]["title"]:
			isduplicate = true
		
		tempcounter += 1
	
	if isduplicate == false:
		var index = stocktooltip_dic.size()
		while stocktooltip_dic.has(index) == true:
			index += 1
		print(str(index) + title)
		stocktooltip_dic[index] = {
			"title": title,
			"desc": desc,
			"duration": duration,
			}
		
		update_tooltip(true)


func _on_mouse_entered():
	if can_open_tooltip == true:
		stock_button_tooltip.visible = true


func _on_mouse_exited():
	stock_button_tooltip.visible = false


