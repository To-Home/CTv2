extends Control


@export var main_screen : main

@onready var draw_line = $"../../ChartScreenBox/DrawLine"


@onready var chart_screen_box = $"../../ChartScreenBox"


var drawmode = false


func _on_draw_button_pressed():
	if main_screen.selected_stock != null:
		#generic_button_audio.play()
		drawmode = true
		#draw_line.scale.y = main_screen.selected_stock.visible_y_multiplier
		draw_line.global_position = main_screen.selected_stock.bars_holder.global_position


	
var is_drawing = false
var new_line : Line2D

@onready var generic_button_audio = $"../../../SFX/genericButtonAudio"
@onready var generic_button_negativ_audio = $"../../../SFX/genericButtonNegativAudio"
@onready var generic_button_low_audio = $"../../../SFX/genericButtonLowAudio"

func _input(event):
	if main_screen.selected_stock != null:
		if event is InputEventMouseMotion:
			if is_drawing == true:
				print("is drawing")
				if new_line.get_point_count() < 2:
					print("can draw")
					new_line.add_point(get_global_mouse_position() - new_line.global_position)
					new_line.scale.x = 1/main_screen.selected_stock.bars_holder.scale.x
					new_line.scale.y = 1/main_screen.selected_stock.bars_holder.scale.y
				new_line.set_point_position(1, get_global_mouse_position() - new_line.global_position)
				new_line.scale.x = 1/main_screen.selected_stock.bars_holder.scale.x
				new_line.scale.y = 1/main_screen.selected_stock.bars_holder.scale.y
		if event.is_action_pressed("left_click") and drawmode == true:
			

			if main_screen.mouse_in_chart == true:
		
				if is_drawing == false:
				
					new_line = draw_line.duplicate()
					
					main_screen.selected_stock.bars.add_child(new_line)
					
					#new_line.scale.y = main_screen.selected_stock.visible_y_multiplier
					#new_line.global_position = main_screen.selected_stock.bars_holder.global_position

					
					
					new_line.clear_points()
					
					
				
					new_line.scale.x = 1/main_screen.selected_stock.bars_holder.scale.x
					new_line.scale.y = 1/main_screen.selected_stock.bars_holder.scale.y
					main_screen.selected_stock.bars.linked_lines += [new_line]
					
					new_line.global_position = get_global_mouse_position()
					new_line.add_point(Vector2.ZERO)
					#new_line.add_point(get_global_mouse_position() - new_line.global_position)
					
					print("is not drawing")
					is_drawing = true
					
				elif is_drawing == true:
					print("is drawing")
					new_line.set_point_position(1, get_global_mouse_position() - new_line.global_position)
					new_line.scale.x = 1/main_screen.selected_stock.bars_holder.scale.x
					new_line.scale.y = 1/main_screen.selected_stock.bars_holder.scale.y
					is_drawing = false
				
					
				
				pass
				
				
			else:
				if is_drawing == false:
					print("mouse off chart")
					#generic_button_negativ_audio.play()
					drawmode = false

					
				elif is_drawing == true:
					
					main_screen.selected_stock.bars.linked_lines.erase(new_line)
					#generic_button_negativ_audio.play()
					new_line.queue_free()
					is_drawing = false

@onready var clear_audio = $"../../../SFX/ClearAudio"

func new_day_line():
	
	if main_screen.selected_stock.seperator_days.has(main_screen.selected_stock.day) == false:
		main_screen.selected_stock.seperator_days += [main_screen.selected_stock.day]
	
	new_line = draw_line.duplicate()
	
	main_screen.selected_stock.bars.add_child(new_line)
	
	#new_line.scale.y = main_screen.selected_stock.visible_y_multiplier
	#new_line.global_position = main_screen.selected_stock.bars_holder.global_position

	new_line.clear_points()
	
	#new_line.scale.x = 1/main_screen.selected_stock.bars_holder.scale.x
	#new_line.scale.y = 1/main_screen.selected_stock.bars_holder.scale.y
	main_screen.selected_stock.bars.linked_lines += [new_line]
	
	var pos_high = Vector2(main_screen.selected_stock.new_bar.global_position.x + ((main_screen.selected_stock.new_bar.main_bar.width/2)*main_screen.selected_stock.bars_holder.scale.x) + 0.5, -9999999)
	
	new_line.global_position = pos_high
	new_line.add_point(Vector2.ZERO)
	
	new_line.add_point(Vector2(0, 9999999999))
	
	if main_screen.toggle_day_seperator.button_pressed == false:
		new_line.visible = false
	
func clear_lines():
	main_screen.selected_stock.bars.delete_all_lines()
	

func _on_clear_button_pressed():
	#clear_audio.play()
	clear_lines()


func _on_zoomin_button_pressed():
	if main_screen.selected_stock != null:
		if main_screen.selected_stock.bars_holder.scale.x <= 2:
			main_screen.selected_stock.change_bar_zoom(1.1)
			main_screen.selected_stock.update_bars()
			main_screen.update_ui()
			#generic_button_audio.play()

func _on_zoomout_button_pressed():
	if main_screen.selected_stock != null:
		if main_screen.selected_stock.bars_holder.scale.x >= main_screen.zoomout_limit:
			main_screen.selected_stock.change_bar_zoom(0.9)
			main_screen.selected_stock.update_bars()
			main_screen.update_ui()
			#generic_button_low_audio.play()




func _on_toggle_day_seperator_toggled(button_pressed):
	if button_pressed == true:
		main_screen.selected_stock.bars.visble_lines()
	else:
		main_screen.selected_stock.bars.invisble_lines()
