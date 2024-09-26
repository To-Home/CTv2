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
			stock_wl_name.text = "[color=" + str(connected_stock.my_color) + "]" + str(connected_stock.full_name) + " (" + str(connected_stock.symbol) + ")"
			stock_wl_name.visible = true
			stock_wl_price.text = "$" + str((snapped(connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier, 0.01)))
			stock_wl_price.visible = true
			if snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01) > 0:
				stock_wl_change.text = "[color=green](" + str(snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01)) + ")%"
			else:
				stock_wl_change.text = "[color=red](" + str(snapped(((connected_stock.my_data[str(connected_stock.day)]["Close"] - connected_stock.my_data[str(connected_stock.day - 1)]["Close"])/connected_stock.my_data[str(connected_stock.day-1)]["Close"])*100, 0.01)) + ")%"
			stock_wl_change.visible = true
		
		else:
			
			if connected_stock.equity > 0:
			
				stock_wl_name.text = "[color=" + str(connected_stock.my_color) + "]" + str(connected_stock.symbol)
				stock_wl_name.visible = true
				
				my_stock_return.visible = true
				if 0 < snapped(100*((connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier) - connected_stock.avg_cost)/connected_stock.avg_cost,0.1):
					my_stock_return.add_theme_color_override("default_color", Color.GREEN)
					my_stock_return.text = "$" + str(main_screen.format_number_big(snapped(connected_stock.equity - connected_stock.amount_bought, 1)) + "(" + str(snapped(100*((connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier) - connected_stock.avg_cost)/connected_stock.avg_cost,0.1))) + "%)"
				else:
					my_stock_return.add_theme_color_override("default_color", Color.FIREBRICK)
					my_stock_return.text = "$" + str(main_screen.format_number_big(snapped((connected_stock.equity - connected_stock.amount_bought), 1)) + "(" + str(snapped(100*((connected_stock.my_data[str(connected_stock.day)]["Close"]*connected_stock.price_multiplier) - connected_stock.avg_cost)/connected_stock.avg_cost,0.1))) + "%)"
			
				my_stock_price.visible = true
				my_stock_price.text = "$" + str((snapped(connected_stock.avg_cost, 0.01))) + "(" + str(main_screen.format_number_big(connected_stock.shares)) + ")"
#				if my_stock_return.get_total_character_count() > 13:
#					my_stock_return.add_theme_font_size_override("normal_font_size", 16)
#				else:
#					my_stock_return.add_theme_font_size_override("normal_font_size", 20)

				my_stock_equity.visible = true
				my_stock_equity.text = "$" + str(main_screen.format_number_big(snapped(connected_stock.equity,1)))
				
			elif main_screen.on_load == false:
				main_screen.stock_button_array.erase(self)
				connected_stock.my_stocks_connected_button = null
				print("i want to free")
				self.queue_free()
			
			pass
